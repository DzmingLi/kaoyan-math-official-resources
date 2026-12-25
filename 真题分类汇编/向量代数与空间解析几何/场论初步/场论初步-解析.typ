#import "../../template.typ": collection
#show: collection.with(title: "场论初步分类汇编", subject: "场论初步")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：场论初步

#ezexam.question(label: n => [1993 数一 1（4）、数二 1（4）])[
设数量场 $u=ln sqrt(x^2+y^2+z^2)$，则 $op("div")(op("grad")u)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
记 $r^2=x^2+y^2+z^2$，则 $u_(x x)=1/r^2-2x^2/r^4$，其余类似. 三项相加得 $op("div")(op("grad")u)=1/(x^2+y^2+z^2)$.
]
]

#ezexam.question(label: n => [2001 数一 1（2）])[
设 $r=sqrt(x^2+y^2+z^2)$，则 $op("div")(op("grad") r)|_((1,-2,2))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$frac(2,3)$.
]
]

#ezexam.question(label: n => [2016 数一 10])[
向量场 $bold(A)(x,y,z)=(x+y+z)bold(i)+x y bold(j)+z bold(k)$ 的旋度 $upright("rot")bold(A)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$bold(j)+(y-1)bold(k)$.
]
]

#ezexam.question(label: n => [2018 数一 11])[
设 $F(x,y,z)=x y bold(i)-y z bold(j)+z x bold(k)$，则 $op("rot") F(1,1,0)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$bold(i)-bold(k)$.
]
]

#ezexam.question(label: n => [2026 数一 11])[
设向量 $bold(v)_1=(0,x,z)$，$bold(v)_2=(y,0,1)$. 令 $bold(F)(x,y,z)=bold(v)_1 times bold(v)_2$，则 $"div" bold(F)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1+z$.
]
]
