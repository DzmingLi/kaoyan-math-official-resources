#import "../../template.typ": collection
#show: collection.with(title: "参数方程求导分类汇编", subject: "参数方程求导")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：参数方程求导

*一阶导数与微分*

#ezexam.question(label: n => [1992 数二 1（1）])[
设 $cases(x=f(t)-pi,y=f(e^(3t)-1))$，其中 $f$ 可导，且 $f'(0)!=0$，则 $(dif y)/(dif x)|_(t=0)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
先求导数，再代入值.
$ (dif y)/(dif x)=y'_t/x'_t=(3e^(3t)f'(e^(3t)-1))/(f'(t)), $
$ (dif y)/(dif x)|_(t=0)=(3f'(0))/(f'(0))=3. $
]
]

*高阶导数*

#ezexam.question(label: n => [1987 数二 3])[
设 $cases(x=5(t-sin t),y=5(1-cos t))$，求 $(dif y)/(dif x),(dif^2 y)/(dif x^2)$.
#ezexam.solution(show-number: false)[
$ (dif y)/(dif x)=y'_t/x'_t=(sin t)/(1-cos t), $
$ (dif^2 y)/(dif x^2)=(dif/(dif t)((sin t)/(1-cos t)))/((dif x)/(dif t)) $
$ = (cos t(1-cos t)-sin t dot sin t)/(1-cos t)^2 dot 1/(5(1-cos t))
=-1/(5(1-cos t)^2). $
]
]

#ezexam.question(label: n => [1989 数二 3（4）])[
已知 $cases(x=ln(1+t^2),y=arctan t)$，求 $(dif y)/(dif x)$ 及 $(dif^2 y)/(dif x^2)$.
#ezexam.solution(show-number: false)[
$ (dif y)/(dif x)=y'_t/x'_t=1/(1+t^2)/(2t/(1+t^2))=1/(2t); $
$ (dif^2 y)/(dif x^2)=(dif/(dif t)(1/(2t)))/((dif x)/(dif t)) $
$ =-1/(2t^2)/(2t/(1+t^2))=-(1+t^2)/(4t^3). $
]
]

#ezexam.question(label: n => [1991 数三 3（1）])[
设 $cases(x=t cos t,y=t sin t)$，求 $(dif^2 y)/(dif x^2)$.
#ezexam.solution(show-number: false)[
由参数方程求导公式，
$ (dif y)/(dif x)=(sin t+t cos t)/(cos t-t sin t), $
$ (dif^2 y)/(dif x^2)=1/(cos t-t sin t) dif/(dif t)((sin t+t cos t)/(cos t-t sin t))
=(2+t^2)/(cos t-t sin t)^3. $
]
]

#ezexam.question(label: n => [2010 数二 17])[
设函数 $y=f(x)$ 由参数方程 $cases(x=2t+t^2,y=psi(t))(t>-1)$ 所确定，其中 $psi(t)$ 具有2阶导数，且 $psi(1)=5/2,psi'(1)=6$. 已知 $(dif^2 y)/(dif x^2)=3/(4(1+t))$，求函数 $psi(t)$.
#ezexam.solution(show-number: false)[
解　因为 $(dif y)/(dif x)=psi'(t)/(2+2t)$，所以
$ (dif^2 y)/(dif x^2)=(((2+2t)psi''(t)-2psi'(t))/(2+2t)^2)/(2+2t) \
=((1+t)psi''(t)-psi'(t))/(4(1+t)^3). $
由题设 $(dif^2 y)/(dif x^2)=3/(4(1+t))$，故 $((1+t)psi''(t)-psi'(t))/(4(1+t)^3)=3/(4(1+t))$，从而 $(1+t)psi''(t)-psi'(t)=3(1+t)^2$，即 $psi''(t)-1/(1+t)psi'(t)=3(1+t)$. 设 $u=psi'(t)$，则有 $u'-1/(1+t)u=3(1+t)$，
$ u=e^(integral 1/(1+t)dif t)[integral 3(1+t)e^(-integral 1/(1+t)dif t)dif t+C_1] \
=(1+t)[integral 3(1+t) dot (1+t)^(-1)dif t+C_1] \
=(1+t)(3t+C_1). $
由 $u|_(t=1)=psi'(1)=6$，知 $C_1=0$，于是 $psi'(t)=3t(1+t)$.
$ psi(t)=3integral(t+t^2)dif t=3(1/2 t^2+1/3 t^3)+C_2=3/2 t^2+t^3+C_2. $
由 $psi(1)=5/2$，知 $C_2=0$，于是 $psi(t)=3/2 t^2+t^3(t>-1)$.
]
]

*变限积分与求导综合*

#ezexam.question(label: n => [1994 数一 3（1）、数二 3（1）])[
设 $cases(x=cos(t^2),y=t cos(t^2)-integral_1^(t^2)(cos u)/(2sqrt(u))dif u)$，求 $(dif y)/(dif x)$、$(dif^2 y)/(dif x^2)$ 在 $t=sqrt(pi/2)$ 时的值.
#ezexam.solution(show-number: false)[
在所求点附近 $t>0$，故 $x'= -2t sin(t^2)$，$y'=-2t^2 sin(t^2)$. 所以 $(dif y)/(dif x)=t$，$(dif^2 y)/(dif x^2)=-1/(2t sin(t^2))$，代入分别得 $sqrt(pi/2)$、$-1/sqrt(2pi)$.
]
]

*补充题目*

#ezexam.question(label: n => [1991 数一 1（1）、数二 1（1）])[
设 $cases(x=1+t^2,y=cos t)$，则 $(dif^2 y)/(dif x^2)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由 $(dif y)/(dif x)=-(sin t)/(2t)$，得
$ (dif^2 y)/(dif x^2) = 1/(2t) dif/(dif t)(-(sin t)/(2t)) = (sin t-t cos t)/(4t^3). $
]
]

#ezexam.question(label: n => [1992 数二 3（2）])[
设函数 $y=y(x)$ 由方程 $y-x e^y=1$ 所确定，求 $(dif^2 y)/(dif x^2)|_(x=0)$ 的值.
#ezexam.solution(show-number: false)[
由隐函数求导法，方程两边对 $x$ 求导，得
$ y'-e^y-x e^y y'=0, $
当 $x=0$ 时显见 $y=1$，代入上式，得 $y'(0)=e$. 再对上式求导，又得
$ y''-e^y dot y'-e^y dot y'-x e^y(y')^2-x e^y y''=0, $
再代入 $x=0,y=1,y'(0)=e$，得 $y''(0)=2e dot e-0=2e^2$.
]
]

#ezexam.question(label: n => [1993 数三 3（1）])[
设 $y=sin[f(x^2)]$，其中 $f$ 具有二阶导数，求 $(dif^2 y)/(dif x^2)$.
#ezexam.solution(show-number: false)[
由链式法则，$y'=2x f'(x^2)cos[f(x^2)]$. 再次求导，得
$ y''=2f'(x^2)cos[f(x^2)]+4x^2 f''(x^2)cos[f(x^2)]-4x^2[f'(x^2)]^2 sin[f(x^2)]. $
]
]

#ezexam.question(label: n => [1994 数三 1（2）])[
设函数 $y=y(x)$ 由参数方程 $cases(x=t-ln(1+t),y=t^3+t^2)$ 所确定，则 $(dif^2 y)/(dif x^2)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由 $x'=t/(1+t)$、$y'=t(3t+2)$，得 $(dif y)/(dif x)=(3t+2)(1+t)$，故 $(dif^2 y)/(dif x^2)=(6t+5)(t+1)/t$.
]
]

#ezexam.question(label: n => [1997 数二 3（2）])[
设 $y=y(x)$ 由 $cases(x=arctan t,2y-t y^2+e^t=5)$ 所确定，求 $(dif y)/(dif x)$.
#ezexam.solution(show-number: false)[
对 $t$ 求导，得 $(dif x)/(dif t)=1/(1+t^2)$、$2(1-t y)(dif y)/(dif t)=y^2-e^t$. 因此
$ (dif y)/(dif x)=((y^2-e^t)(1+t^2))/(2(1-t y)). $
]
]

#ezexam.question(label: n => [2004 数二 2])[
设函数 $y(x)$ 由参数方程 $cases(x=t^3+3t+1,y=t^3-3t+1)$ 确定，则曲线 $y=y(x)$ 向上凸的 $x$ 的取值范围为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(-infinity,1)$（或 $(-infinity,1]$）.
]
]

#ezexam.question(label: n => [2009 数二 12])[
设 $y=y(x)$ 是由方程 $x y+e^y=x+1$ 确定的隐函数，则 $(dif^2 y)/(dif x^2)|_(x=0)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
−3.
]
]

#ezexam.question(label: n => [2012 数二 9])[
设 $y=y(x)$ 是由方程 $x^2-y+1=e^y$ 所确定的隐函数，则 $lr((dif^2 y)/(dif x^2))|_(x=0)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
1.
]
]

#ezexam.question(label: n => [2013 数一 11])[
设曲线的参数方程为 $cases(x=sin t,y=t sin t+cos t)$，则 $((dif^2 y)/(dif x^2))|_(t=pi/4)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$sqrt(2)$.
]
]

#ezexam.question(label: n => [2015 数二 9])[
设 $cases(x=arctan t,y=3t+t^3)$，则 $(dif^2 y)/(dif x^2)|_(t=1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
48.
]
]

#ezexam.question(label: n => [2017 数二 10])[
设函数 $y=y(x)$ 由参数方程 $cases(x=t+e^t,y=sin t)$ 确定，则 $(dif^2 y)/(dif x^2)|_(t=0)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-1/8$.
]
]

#ezexam.question(label: n => [2020 数一 10、数二 9])[
设 $cases(x=sqrt(t^2+1),y=ln(t+sqrt(t^2+1)))$，则 $(dif^2 y)/(dif x^2)|_(t=1)=$#fillin[].
#ezexam.solution(show-number: false)[
$-sqrt(2)$.
]
]

#ezexam.question(label: n => [2021 数一 12、数二 12])[
设函数 $y=y(x)$ 由参数方程 $cases(x=2e^t+t+1,y=4(t-1)e^t+t^2)$ 确定，则 $(dif^2 y)/(dif x^2)|_(t=0)=$#fillin[].
#ezexam.solution(show-number: false)[
$2/3$.
]
]

#ezexam.question(label: n => [2021 数三 11])[
若 $y=cos(e^(-sqrt(x)))$，则 $(dif y)/(dif x)|_(x=1)=$#fillin[].
#ezexam.solution(show-number: false)[
$1/(2e)sin(1/e)$.
]
]

#ezexam.question(label: n => [2023 数一 3、数二 5])[
设函数 $y=f(x)$ 由 $cases(x=2t+abs(t),y=abs(t)sin t)$ 确定，则（　）.
#choices([$f(x)$ 连续，$f'(0)$ 不存在.],[$f'(0)$ 存在，$f'(x)$ 在 $x=0$ 处不连续.],[$f'(x)$ 连续，$f''(0)$ 不存在.],[$f''(0)$ 存在，$f''(x)$ 在 $x=0$ 处不连续.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2024 数二 2])[
设函数 $y=f(x)$ 由参数方程 $cases(x=1+t^3,y=e^(t^2))$ 确定，则 $lim_(x->infinity) x(f(2+2/x)-f(2))=$（　）.
#choices([$2e$],[$(4e)/3$],[$(2e)/3$],[$e/3$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2026 数一 13])[
设函数 $y=y(x)$ 由参数方程 $cases(x=2sin^2 t,y=t+cos t)$（$t in (0,pi/2)$）确定，则 $(dif^2 y)/(dif x^2)|_(t=pi/4)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-sqrt(2)/8$.
]
]
