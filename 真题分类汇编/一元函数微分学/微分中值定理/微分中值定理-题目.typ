#import "../../template.typ": collection
#show: collection.with(title: "微分中值定理分类汇编", subject: "微分中值定理")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：微分中值定理

#ezexam.question(label: n => [1987 数二 1（5）])[
积分中值定理的条件是 #fillin(len: 4em)[]，结论是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1990 数三 5])[
设 $f(x)$ 在闭区间 $[0,c]$ 上连续，其导数 $f'(x)$ 在开区间 $(0,c)$ 内存在且单调减少；$f(0)=0$. 试应用拉格朗日中值定理证明不等式：$f(a+b)<=f(a)+f(b)$，其中常数 $a,b$ 满足条件 $0<=a<=b<=a+b<=c$.
]

#ezexam.question(label: n => [2009 数一 18、数二 21、数三 18])[
（Ⅰ）证明拉格朗日中值定理：若函数 $f(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内可导，则存在 $xi in(a,b)$，使得 $f(b)-f(a)=f'(xi)(b-a)$.

（Ⅱ）证明：若函数 $f(x)$ 在 $x=0$ 处连续，在 $(0,delta)(delta>0)$ 内可导，且 $lim_(x->0^+)f'(x)=A$，则 $f'_+(0)$ 存在，且 $f'_+(0)=A$.
]

#ezexam.question(label: n => [2021 数一 3])[
设函数 $f(x)=(sin x)/(1+x^2)$ 在 $x=0$ 处的3次泰勒多项式为 $a x+b x^2+c x^3$，则（　）.
#choices([$a=1,b=0,c=-7/6$.],[$a=1,b=0,c=7/6$.],[$a=-1,b=-1,c=-7/6$.],[$a=-1,b=-1,c=7/6$.])
]

#ezexam.question(label: n => [2021 数二 5])[
设函数 $f(x)=sec x$ 在 $x=0$ 处的2次泰勒多项式为 $1+a x+b x^2$，则（　）.
#choices([$a=1,b=-1/2$.],[$a=1,b=1/2$.],[$a=0,b=-1/2$.],[$a=0,b=1/2$.])
]
