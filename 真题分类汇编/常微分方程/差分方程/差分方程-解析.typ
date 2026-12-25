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

*补充题目*

#ezexam.question(label: n => [1998 数一 2（3）])[
已知函数 $y=y(x)$ 在任意点 $x$ 处的增量 $Delta y=frac(y Delta x,1+x^2)+alpha$，且当 $Delta x->0$ 时，$alpha$ 是 $Delta x$ 的高阶无穷小，$y(0)=pi$，则 $y(1)$ 等于（　）.
#choices[$2pi$.][$pi$.][$e^(pi/4)$.][$pi e^(pi/4)$.]
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [1998 数二 2（3）])[
已知函数 $y=y(x)$ 在任意点 $x$ 处的增量 $Delta y=frac(y Delta x,1+x^2)+alpha$，其中 $alpha$ 是比 $Delta x$（$Delta x -> 0$）高阶的无穷小，且 $y(0)=pi$，则 $y(1)=$（　）.
#choices[$pi e^(frac(pi,4))$.][$2pi$.][$pi$.][$e^(frac(pi,4))$.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2002 数二 2（1）])[
设函数 $f(u)$ 可导，$y=f(x^2)$ 在 $x=-1$ 处取得增量 $Delta x=-0.1$ 时，对应的函数增量 $Delta y$ 的线性主部为 $0.1$，则 $f'(1)=$（　）.
#choices[$-1$.][$0.1$.][1.][$0.5$.]
#ezexam.solution(show-number: false)[
D.
]
]
