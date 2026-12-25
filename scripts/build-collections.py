"""Compile self-contained A4 topic collections from tracked exam sources."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import importlib.util
import subprocess
import sys
import tempfile

MIN_YEAR = 1987
MAX_YEAR = 2026


def load_extractor(root):
    path = root / 'scripts/extract-collections.py'
    spec = importlib.util.spec_from_file_location('extract_collections', path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--from-year', type=int, default=MIN_YEAR)
    parser.add_argument('--through-year', type=int, default=MAX_YEAR)
    args = parser.parse_args()
    if not MIN_YEAR <= args.from_year <= args.through_year <= MAX_YEAR:
        parser.error(f'years must satisfy {MIN_YEAR} <= from-year <= through-year <= {MAX_YEAR}')
    root = Path.cwd()
    extractor = load_extractor(root)
    plan = extractor.load_plan(root)
    with tempfile.TemporaryDirectory(dir=root, prefix='.collections-build-') as temp:
        generated = extractor.render_collections(
            root, plan, Path(temp), args.from_year, args.through_year)
        def build(item):
            source, top, name, kind = item
            target = args.output / top / f'{name}-{kind}.pdf'
            target.parent.mkdir(parents=True, exist_ok=True)
            subprocess.run(['typst', 'compile', '--ignore-system-fonts', '--root', str(root),
                            str(source), str(target)], check=True, capture_output=True)
            return str(target.relative_to(args.output))
        with ThreadPoolExecutor(max_workers=4) as pool:
            results = list(pool.map(build, generated))
    for target in results:
        print(target, flush=True)
    print(f'Compiled {len(results)} collection PDFs', flush=True)


if __name__ == '__main__':
    main()
