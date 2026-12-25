"""Extract classified content into a disposable source tree, without compiling PDFs."""
import argparse
import json
import os
import re
from pathlib import Path

MIN_YEAR = 1987
MAX_YEAR = 2026
CN = {'一': '1', '二': '2', '三': '3', '四': '4', '五': '5', '六': '6',
      '七': '7', '八': '8', '九': '9', '十': '10', '十一': '11', '十二': '12'}


def balanced(text, start):
    depth = 0
    math = False
    quoted = False
    escape = False
    for i in range(start, len(text)):
        char = text[i]
        if escape:
            escape = False
            continue
        if char == '\\':
            escape = True
            continue
        if char == '$' and not quoted:
            math = not math
            continue
        if math:
            continue
        if char == '"':
            quoted = not quoted
            continue
        if quoted:
            continue
        if char == '[':
            depth += 1
        elif char == ']':
            depth -= 1
            if depth == 0:
                return i
    raise ValueError('Unclosed block')


def clean(text):
    text = text.strip().replace('。', '.').replace('@preview/cetz:0.3.4', '@preview/cetz:0.5.2')
    text = re.sub(r'^（(?:本题满分[^）]*|本题共[^）]*|\d+分[^）]*)）\s*', '', text)
    text = re.sub(r'(?:\\_){2,}|＿{2,}|#h\([^\n)]*\)|#fillin\(len: [^)]*\)\[\]',
                  r'#fillin(len: 4em)[]', text)
    return re.sub(r'(?<=\.)\s*(?=[\u4e00-\u9fff])', ' ', text).strip()


def section_before(raw, start):
    headings = list(re.finditer(r'^=\s*([一二三四五六七八九十]+)[、．.]', raw[:start], re.M))
    return CN.get(headings[-1][1], '') if headings else ''


def split_subparts(body):
    markers = list(re.finditer(r'^（([0-9]+|[ⅠⅡⅢⅣⅤ]+)）', body, re.M))
    if len(markers) < 2:
        return None
    result = []
    for i, match in enumerate(markers):
        stop = markers[i + 1].start() if i + 1 < len(markers) else len(body)
        result.append((match.group(1), body[match.end():stop]))
    return result


def scan_questions(raw):
    blocks = []
    offset = 0
    pattern = re.compile(r'#ezexam\.question(?:\(label: n => \[([^\]]+)\]\))?\[')
    while True:
        match = pattern.search(raw, offset)
        if not match:
            break
        opening = match.end() - 1
        end = balanced(raw, opening)
        label = match.group(1)
        number = CN.get(label.rstrip('、'), label.rstrip('、')) if label else str(len(blocks) + 1)
        blocks.append(dict(start=match.start(), number=number, text=raw[opening + 1:end]))
        offset = end + 1
    result = []
    prefix = raw[:blocks[0]['start']] if blocks else raw
    marks = list(re.finditer(r'^（(\d+)）', prefix, re.M))
    for i, match in enumerate(marks):
        stop = marks[i + 1].start() if i + 1 < len(marks) else len(prefix)
        next_heading = re.search(r'^=', prefix[match.end():stop], re.M)
        if next_heading:
            stop = match.end() + next_heading.start()
        result.append(dict(number=section_before(raw, match.start()) + '（' + match.group(1) + '）',
                           text=prefix[match.end():stop]))
    for block in blocks:
        label = block['number']
        body = block['text']
        if re.fullmatch(r'（\d+）', label):
            label = section_before(raw, block['start']) + label
        result.append(dict(number=label, text=body))
        parts = split_subparts(body)
        if parts:
            for marker, text in parts:
                result.append(dict(number=label + '（' + marker + '）', text=text))
    return result


def answer_blocks(raw):
    keyed = {}
    ordered = []
    current_section = ''
    pattern = re.compile(r'(?m)^=\s*([^\n]+)\n|#answer-key\(|#answer\("([^"]+)"\)\[')
    offset = 0
    while True:
        match = pattern.search(raw, offset)
        if not match:
            break
        if match.group(0).startswith('='):
            heading = match.group(1).strip()
            heading_match = re.match(r'^([一二三四五六七八九十]+)[、．.]?', heading)
            if heading_match:
                current_section = CN.get(heading_match.group(1), '')
            elif '解答题' in heading and current_section.isdigit():
                current_section = str(int(current_section) + 1)
            offset = match.end()
            continue
        if match.group(0).startswith('#answer-key'):
            depth = 0
            i = match.end() - 1
            while i < len(raw):
                if raw[i] == '(':
                    depth += 1
                elif raw[i] == ')':
                    depth -= 1
                    if depth == 0:
                        break
                i += 1
            block = raw[match.end():i]
            for number, letter in re.findall(r'\[\s*(\d+)\.\s*([^\]]+?)\s*\]', block):
                body = letter.strip()
                keyed[str(int(number))] = body
                ordered.append(body)
            offset = i + 1
            continue
        key = match.group(2)
        opening = match.end() - 1
        end = balanced(raw, opening)
        body = raw[opening + 1:end].strip()
        key = key.strip()
        if key.startswith('（'):
            number = key.strip('（）.')
            key = (current_section + '（' + number + '）') if current_section else '（' + number + '）'
        else:
            key = key.rstrip('.．、')
            section_match = re.match(r'^([一二三四五六七八九十]+)(（\d+）)?$', key)
            if section_match:
                number = CN.get(section_match.group(1), section_match.group(1))
                key = number + (section_match.group(2) or '')
        keyed.setdefault(key, body)
        ordered.append(body)
        offset = end + 1
    return keyed, ordered


def subpart_solution(body, marker):
    markers = list(re.finditer(r'^（([0-9]+|[ⅠⅡⅢⅣⅤ]+)）', body, re.M))
    for i, match in enumerate(markers):
        if match.group(1) == marker:
            stop = markers[i + 1].start() if i + 1 < len(markers) else len(body)
            return body[match.end():stop].strip()
    return None


def extract_entries(root, needed=None):
    entries = {}
    unmatched = []
    for path in sorted((root / '历年真题+参考解答').rglob('*试卷.typ')):
        subject_match = re.match(r'数学(一|二|三|四|五|MBA)试卷\.typ', path.name)
        if not subject_match:
            continue
        subject = subject_match.group(1)
        year = path.parent.name
        answer_path = path.with_name(path.stem + '参考解答.typ')
        keyed, _ = answer_blocks(answer_path.read_text()) if answer_path.exists() else ({}, [])
        for question in scan_questions(path.read_text()):
            number = re.sub(r'^（(\d+)）$', r'\1', question['number'])
            solution = keyed.get(number, '')
            if not solution:
                base = re.sub(r'（(?:[0-9]+|[ⅠⅡⅢⅣⅤ]+)）$', '', number)
                marker = re.search(r'（([0-9]+|[ⅠⅡⅢⅣⅤ]+)）$', number)
                if marker and base in keyed:
                    solution = subpart_solution(keyed[base], marker.group(1)) or ''
            label = f'{year} 数{subject} {number}'
            if needed is not None and label not in needed:
                continue
            if not solution:
                unmatched.append(label)
            entries[label] = dict(
                year=year, subject=subject, number=number,
                text=clean(question['text']), solution=clean(solution),
                path=str(path), answer_path=str(answer_path),
            )
    return entries, unmatched


def parse_member(member):
    match = re.match(r'(\d{4}) (数(?:MBA|[一二三四五])) (.+)$', member)
    if not match:
        raise ValueError(f'Invalid plan member: {member!r}')
    return match.group(1), match.group(2), match.group(3)


def format_members(members):
    out = []
    last_year = None
    for member in members:
        year, subject, number = parse_member(member)
        out.append((f'{year} ' if year != last_year else '') + f'{subject} {number}')
        last_year = year
    return '、'.join(out)


def rewrite_images(text, source_path, target):
    def replace(match):
        name = match.group(1)
        if name.startswith(('/', 'http:', 'https:')):
            raise ValueError(f'Unexpected image path: {name}')
        source = Path(source_path).parent / name
        if not source.exists():
            raise FileNotFoundError(source)
        relative = os.path.relpath(source.resolve(), target.parent.resolve()).replace(os.sep, '/')
        return f'image("{relative}"'
    return re.sub(r'image\("([^"\n]+)"', replace, text)


def load_plan(root):
    return json.loads((root / 'scripts/collections-plan.json').read_text())


def render_collections(root, plan, output_root, from_year, through_year):
    needed = {member for topic in plan['topics'] for block in topic['blocks']
              for member in block['members']}
    entries, unmatched = extract_entries(root, needed)
    if unmatched:
        raise ValueError('Missing answers: ' + ', '.join(unmatched[:20]))
    missing = sorted(needed - set(entries))
    if missing:
        raise ValueError('Missing questions: ' + ', '.join(missing[:20]))
    template_source = root / '真题分类汇编/template.typ'
    generated = []
    for topic in plan['topics']:
        selected_blocks = []
        for block in topic['blocks']:
            members = [m for m in block['members'] if from_year <= int(parse_member(m)[0]) <= through_year]
            if not members:
                continue
            entry = next((entries[m] for m in members if m in entries), None)
            if entry is None:
                continue
            selected_blocks.append((block, members, entry))
        if not selected_blocks:
            continue
        folder = output_root / '真题分类汇编' / topic['directory']
        folder.mkdir(parents=True, exist_ok=True)
        title = topic['title'].replace('"', '\\"')
        subject = topic['subject'].replace('"', '\\"')
        for kind in ('题目', '解析'):
            target = folder / f"{topic['name']}-{kind}.typ"
            template = os.path.relpath(template_source.resolve(), folder.resolve()).replace(os.sep, '/')
            lines = [
                f'#import "{template}": collection',
                f'#show: collection.with(title: "{title}", subject: "{subject}")',
                '#import "@preview/ezexam:0.3.1" as ezexam',
                '#import "@preview/cetz:0.5.2"',
                '#let choices = ezexam.choices.with(r-gap: 1.3em)',
                '#let fillin = ezexam.fillin.with(placeholder: [])',
                f'#ezexam.answer-state.update({"true" if kind == "解析" else "false"})',
                '', f'= 历年真题：{topic["name"]}', '',
            ]
            last_section = None
            for block, members, entry in selected_blocks:
                section = block.get('section')
                if section and section != last_section:
                    lines += [f'*{section}*', '']
                    if section:
                        last_section = section
                label = format_members(members)
                text = rewrite_images(entry['text'], entry['path'], target)
                lines += [f'#ezexam.question(label: n => [{label}])[', text]
                if kind == '解析':
                    solution = rewrite_images(entry['solution'], entry['answer_path'], target)
                    lines += ['#ezexam.solution(show-number: false)[', solution, ']']
                lines += [']', '']
            target.write_text('\n'.join(lines).rstrip() + '\n')
            generated.append((target, topic['top'], topic['name'], kind))
    return generated


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parent.parent)
    parser.add_argument('--output', type=Path)
    parser.add_argument('--from-year', type=int, default=MIN_YEAR)
    parser.add_argument('--through-year', type=int, default=MAX_YEAR)
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    if not MIN_YEAR <= args.from_year <= args.through_year <= MAX_YEAR:
        parser.error(f'years must satisfy {MIN_YEAR} <= from-year <= through-year <= {MAX_YEAR}')
    root = args.root.resolve()
    plan = load_plan(root)
    if args.check:
        needed = {m for t in plan['topics'] for b in t['blocks'] for m in b['members']}
        entries, unmatched = extract_entries(root, needed)
        missing = sorted(needed - set(entries))
        if missing or unmatched:
            raise SystemExit(f'Plan does not match sources: missing {len(missing)}, unmatched answers {len(unmatched)}')
        print(f'Classification plan matches {len(entries)} questions in {len(plan["topics"])} collections.')
        return
    if not args.output:
        parser.error('--output is required unless --check is used')
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    render_collections(root, plan, output, args.from_year, args.through_year)


if __name__ == '__main__':
    main()
