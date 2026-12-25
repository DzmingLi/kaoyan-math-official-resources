#import "../../template.typ": collection
#show: collection.with(title: "微分中值定理分类汇编", subject: "微分中值定理")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：微分中值定理

#ezexam.question(label: n => [1987 数二 1（5）])[
积分中值定理的条件是 #fillin(len: 4em)[]，结论是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
积分中值定理的条件是“$f(x)$ 在 $[a,b]$ 上连续”，结论是“$exists xi in (a,b)$，使
$ integral_a^b f(x)dif x=f(xi)(b-a). $”
]
]

#ezexam.question(label: n => [1990 数三 5])[
设 $f(x)$ 在闭区间 $[0,c]$ 上连续，其导数 $f'(x)$ 在开区间 $(0,c)$ 内存在且单调减少；$f(0)=0$. 试应用拉格朗日中值定理证明不等式：$f(a+b)<=f(a)+f(b)$，其中常数 $a,b$ 满足条件 $0<=a<=b<=a+b<=c$.
#ezexam.solution(show-number: false)[
分析：将不等式改写为 $f(a+b)-f(b)<=f(a)-f(0)$，想到在 $[0,a]$ 和 $[b,a+b]$ 上使用中值定理. 证法一：$a=0$ 时等号成立. $a>0$ 时，由拉格朗日中值定理，
$ f'(xi_1)=frac(f(a)-f(0),a)=frac(f(a),a), quad 0<xi_1<a, $
$ f'(xi_2)=frac(f(a+b)-f(b),a), quad b<xi_2<a+b. $
因为 $xi_1<a<=b<xi_2$，且导数单调减少，所以 $f'(xi_2)<=f'(xi_1)$，即
$ frac(f(a+b)-f(b),a)<=frac(f(a),a). $
乘以 $a>0$，得 $f(a+b)<=f(a)+f(b)$. 证法二：作 $F(x)=f(x)-f(a+x),x in [0,b]$. 则 $F(0)=-f(a)$，
$ F'(x)=f'(x)-f'(a+x)>=0. $
所以 $F(b)>=F(0)$，即 $f(b)-f(a+b)>=-f(a)$，仍得所求不等式.
]
]

#ezexam.question(label: n => [2009 数一 18、数二 21、数三 18])[
（Ⅰ）证明拉格朗日中值定理：若函数 $f(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内可导，则存在 $xi in(a,b)$，使得 $f(b)-f(a)=f'(xi)(b-a)$.

（Ⅱ）证明：若函数 $f(x)$ 在 $x=0$ 处连续，在 $(0,delta)(delta>0)$ 内可导，且 $lim_(x->0^+)f'(x)=A$，则 $f'_+(0)$ 存在，且 $f'_+(0)=A$.
#ezexam.solution(show-number: false)[
证　（Ⅰ）取 $F(x)=f(x)-(f(b)-f(a))/(b-a)(x-a)$，由题意知 $F(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内可导，且
$ F(a)=f(a)-(f(b)-f(a))/(b-a)(a-a)=f(a), $
$ F(b)=f(b)-(f(b)-f(a))/(b-a)(b-a)=f(a). $
根据罗尔定理，存在 $xi in(a,b)$，使得
$ F'(xi)=f'(xi)-(f(b)-f(a))/(b-a)=0, $
即 $f(b)-f(a)=f'(xi)(b-a)$.

（Ⅱ）对于任意的 $t in(0,delta)$，函数 $f(x)$ 在 $[0,t]$ 上连续，在 $(0,t)$ 内可导，由右导数定义及拉格朗日中值定理可得
$ f'_+(0)=lim_(t->0^+)(f(t)-f(0))/(t-0) \
=lim_(t->0^+)(f'(xi)t)/t=lim_(t->0^+)f'(xi), $
其中 $xi in(0,t)$. 由于 $lim_(t->0^+)f'(t)=A$，且当 $t->0^+$ 时，$xi->0^+$，所以 $lim_(t->0^+)f'(xi)=A$，故 $f'_+(0)$ 存在，且 $f'_+(0)=A$.
]
]

#ezexam.question(label: n => [2021 数一 3])[
设函数 $f(x)=(sin x)/(1+x^2)$ 在 $x=0$ 处的3次泰勒多项式为 $a x+b x^2+c x^3$，则（　）.
#choices([$a=1,b=0,c=-7/6$.],[$a=1,b=0,c=7/6$.],[$a=-1,b=-1,c=-7/6$.],[$a=-1,b=-1,c=7/6$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2021 数二 5])[
设函数 $f(x)=sec x$ 在 $x=0$ 处的2次泰勒多项式为 $1+a x+b x^2$，则（　）.
#choices([$a=1,b=-1/2$.],[$a=1,b=1/2$.],[$a=0,b=-1/2$.],[$a=0,b=1/2$.])
#ezexam.solution(show-number: false)[
D.
]
]
