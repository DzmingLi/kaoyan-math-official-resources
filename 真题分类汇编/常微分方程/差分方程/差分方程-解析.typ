#import "../../template.typ": collection
#show: collection.with(title: "差分方程分类汇编", subject: "差分方程")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：差分方程

*一阶常系数线性差分方程*

#ezexam.question(label: n => [1997 数三 1（3）])[
差分方程 $y_(t+1)-y_t=t 2^t$ 的通解为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
齐次解为常数 $C$. 设特解 $(a t+b)2^t$，代入得 $a=1,b=-2$，故 $y_t=C+(t-2)2^t$.
]
]

#ezexam.question(label: n => [1998 数三 1（3）])[
差分方程 $2y_(t+1)+10y_t-5t=0$ 的通解为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y_t=C(-5)^t+frac(5,12)(t-frac(1,6))$.
]
]

#ezexam.question(label: n => [2001 数三 1（2）])[
某公司每年的工资总额在比上一年增加20%的基础上再追加2百万元. 若以 $W_t$ 表示第 $t$ 年的工资总额（单位：百万元），则 $W_t$ 满足的差分方程是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$W_t=1.2W_(t-1)+2$.
]
]

#ezexam.question(label: n => [2017 数三 10])[
差分方程 $y_(t+1)-2y_t=2^t$ 的通解为 $y_t=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$C 2^t+t 2^(t-1)$.
]
]

#ezexam.question(label: n => [2018 数三 11])[
差分方程 $Delta^2 y_x-y_x=5$ 的通解为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$C 2^x-5$.
]
]

#ezexam.question(label: n => [2021 数三 14])[
差分方程 $Delta y_t=t$ 的通解为 $y_t=$#fillin[].
#ezexam.solution(show-number: false)[
$t(t-1)/2+C$.
]
]
