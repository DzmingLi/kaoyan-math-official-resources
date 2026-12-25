#import "../../template.typ": collection
#show: collection.with(title: "参数方程求导分类汇编", subject: "参数方程求导")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：参数方程求导

*一阶导数与微分*

#ezexam.question(label: n => [1992 数二 1（1）])[
设 $cases(x=f(t)-pi,y=f(e^(3t)-1))$，其中 $f$ 可导，且 $f'(0)!=0$，则 $(dif y)/(dif x)|_(t=0)=$ #fillin(len: 4em)[].
]

*高阶导数*

#ezexam.question(label: n => [1987 数二 3])[
设 $cases(x=5(t-sin t),y=5(1-cos t))$，求 $(dif y)/(dif x),(dif^2 y)/(dif x^2)$.
]

#ezexam.question(label: n => [1989 数二 3（4）])[
已知 $cases(x=ln(1+t^2),y=arctan t)$，求 $(dif y)/(dif x)$ 及 $(dif^2 y)/(dif x^2)$.
]

#ezexam.question(label: n => [1991 数三 3（1）])[
设 $cases(x=t cos t,y=t sin t)$，求 $(dif^2 y)/(dif x^2)$.
]

#ezexam.question(label: n => [2010 数二 17])[
设函数 $y=f(x)$ 由参数方程 $cases(x=2t+t^2,y=psi(t))(t>-1)$ 所确定，其中 $psi(t)$ 具有2阶导数，且 $psi(1)=5/2,psi'(1)=6$. 已知 $(dif^2 y)/(dif x^2)=3/(4(1+t))$，求函数 $psi(t)$.
]

*变限积分与求导综合*

#ezexam.question(label: n => [1994 数一 3（1）、数二 3（1）])[
设 $cases(x=cos(t^2),y=t cos(t^2)-integral_1^(t^2)(cos u)/(2sqrt(u))dif u)$，求 $(dif y)/(dif x)$、$(dif^2 y)/(dif x^2)$ 在 $t=sqrt(pi/2)$ 时的值.
]

*补充题目*

#ezexam.question(label: n => [1991 数一 1（1）、数二 1（1）])[
设 $cases(x=1+t^2,y=cos t)$，则 $(dif^2 y)/(dif x^2)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数二 3（2）])[
设函数 $y=y(x)$ 由方程 $y-x e^y=1$ 所确定，求 $(dif^2 y)/(dif x^2)|_(x=0)$ 的值.
]

#ezexam.question(label: n => [1993 数三 3（1）])[
设 $y=sin[f(x^2)]$，其中 $f$ 具有二阶导数，求 $(dif^2 y)/(dif x^2)$.
]

#ezexam.question(label: n => [1994 数三 1（2）])[
设函数 $y=y(x)$ 由参数方程 $cases(x=t-ln(1+t),y=t^3+t^2)$ 所确定，则 $(dif^2 y)/(dif x^2)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1997 数二 3（2）])[
设 $y=y(x)$ 由 $cases(x=arctan t,2y-t y^2+e^t=5)$ 所确定，求 $(dif y)/(dif x)$.
]

#ezexam.question(label: n => [2004 数二 2])[
设函数 $y(x)$ 由参数方程 $cases(x=t^3+3t+1,y=t^3-3t+1)$ 确定，则曲线 $y=y(x)$ 向上凸的 $x$ 的取值范围为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2009 数二 12])[
设 $y=y(x)$ 是由方程 $x y+e^y=x+1$ 确定的隐函数，则 $(dif^2 y)/(dif x^2)|_(x=0)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2012 数二 9])[
设 $y=y(x)$ 是由方程 $x^2-y+1=e^y$ 所确定的隐函数，则 $lr((dif^2 y)/(dif x^2))|_(x=0)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2013 数一 11])[
设曲线的参数方程为 $cases(x=sin t,y=t sin t+cos t)$，则 $((dif^2 y)/(dif x^2))|_(t=pi/4)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2015 数二 9])[
设 $cases(x=arctan t,y=3t+t^3)$，则 $(dif^2 y)/(dif x^2)|_(t=1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2017 数二 10])[
设函数 $y=y(x)$ 由参数方程 $cases(x=t+e^t,y=sin t)$ 确定，则 $(dif^2 y)/(dif x^2)|_(t=0)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2020 数一 10、数二 9])[
设 $cases(x=sqrt(t^2+1),y=ln(t+sqrt(t^2+1)))$，则 $(dif^2 y)/(dif x^2)|_(t=1)=$#fillin[].
]

#ezexam.question(label: n => [2021 数一 12、数二 12])[
设函数 $y=y(x)$ 由参数方程 $cases(x=2e^t+t+1,y=4(t-1)e^t+t^2)$ 确定，则 $(dif^2 y)/(dif x^2)|_(t=0)=$#fillin[].
]

#ezexam.question(label: n => [2021 数三 11])[
若 $y=cos(e^(-sqrt(x)))$，则 $(dif y)/(dif x)|_(x=1)=$#fillin[].
]

#ezexam.question(label: n => [2023 数一 3、数二 5])[
设函数 $y=f(x)$ 由 $cases(x=2t+abs(t),y=abs(t)sin t)$ 确定，则（　）.
#choices([$f(x)$ 连续，$f'(0)$ 不存在.],[$f'(0)$ 存在，$f'(x)$ 在 $x=0$ 处不连续.],[$f'(x)$ 连续，$f''(0)$ 不存在.],[$f''(0)$ 存在，$f''(x)$ 在 $x=0$ 处不连续.])
]

#ezexam.question(label: n => [2024 数二 2])[
设函数 $y=f(x)$ 由参数方程 $cases(x=1+t^3,y=e^(t^2))$ 确定，则 $lim_(x->infinity) x(f(2+2/x)-f(2))=$（　）.
#choices([$2e$],[$(4e)/3$],[$(2e)/3$],[$e/3$])
]

#ezexam.question(label: n => [2026 数一 13])[
设函数 $y=y(x)$ 由参数方程 $cases(x=2sin^2 t,y=t+cos t)$（$t in (0,pi/2)$）确定，则 $(dif^2 y)/(dif x^2)|_(t=pi/4)=$#fillin(len: 4em)[].
]
