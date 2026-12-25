#import "../../template.typ": collection
#show: collection.with(title: "导数的应用分类汇编", subject: "导数的应用")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：导数的应用

#ezexam.question(label: n => [1987 数一 1（1）])[
当 $x=$ #fillin(len: 4em)[] 时，函数 $y=x dot 2^x$ 取得极小值.
#ezexam.solution(show-number: false)[
由 $y'=2^x+x dot 2^x ln 2=2^x(1+x ln 2)=0$，得 $x=-frac(1,ln 2)$. 当 $x<-frac(1,ln 2)$ 时，$y'<0$；当 $x>-frac(1,ln 2)$ 时，$y'>0$. 故当 $x=-frac(1,ln 2)$ 时，函数 $y=x dot 2^x$ 取得极小值.
]
]

#ezexam.question(label: n => [1987 数一 2（1）])[
设 $lim_(x->a)(f(x)-f(a))/(x-a)^2=-1$，则在 $x=a$ 处（　）.
#choices([$f(x)$ 的导数存在，且 $f'(a)!=0$.],[$f(x)$ 取得极大值.],[$f(x)$ 取得极小值.],[$f(x)$ 的导数不存在.])
#ezexam.solution(show-number: false)[
*解一* 由极限的保号性，在 $a$ 的某个去心邻域内 $frac(f(x)-f(a),(x-a)^2)<0$，从而 $f(x)<f(a)$，故应选 B.
*解二* 取 $f(x)=-(x-a)^2$，$f'(a)=0$，故 A、D 不选；又 $f(x)$ 在 $a$ 取得极大值，C 不选.
]
]

#ezexam.question(label: n => [1987 数三 6])[
设 $y=sin x,0<=x<=pi/2$，问：$t$ 取何值，图中阴影部分的面积 $S_1$ 与 $S_2$ 之和 $S$ 最小？最大？
#align(center)[#image("assets/1987-数三-1987-数学三-面积.svg", width: 48mm)]
#ezexam.solution(show-number: false)[
分析　先利用定积分计算两部分图形面积之和，再求最值.

$ S(t)=S_1+S_2=integral_0^t (sin t-sin x)dif x+integral_t^(pi/2)(sin x-sin t)dif x $
$ =2t sin t+2cos t-pi/2 sin t-1. $
令
$ S'(t)=2sin t+2t cos t-2sin t-pi/2 cos t=(2t-pi/2)cos t=0, $
得 $t=pi/4$ 或 $pi/2$. 又在区间 $[0,pi/2]$ 上有 $S(0)=1$，$S(pi/4)=sqrt(2)-1$，$S(pi/2)=pi/2-1$. 可见当 $t=pi/4$ 时，$S$ 取最小值；当 $t=0$ 时，$S$ 取最大值.
]
]

#ezexam.question(label: n => [1987 数三 10])[
某商品的需求量 $x$ 对价格 $p$ 的弹性 $eta=-3p^3$，市场对该产品的最大需求量为1（万件），求需求函数.
#ezexam.solution(show-number: false)[
由弹性公式，得
$ eta=(dif x)/(dif p) dot p/x=-3p^3, $
即
$ 1/x dif x=-3p^2 dif p. $
两边积分得 $ln x=-p^3+C_1$，即 $x=e^(-p^3+C_1)=C e^(-p^3)$. 由 $x|_(p=0)=1$，解得 $C=1$. 故所求需求函数为 $x=e^(-p^3)$.
]
]

#ezexam.question(label: n => [1987 数二 5])[
（1）设 $f(x)$ 在 $(a,b)$ 内可导，且 $f'(x)>0$，则 $f(x)$ 在 $(a,b)$ 内单调增加.

（2）设 $g(x)$ 在 $x=c$ 处二阶可导，且 $g'(c)=0,g''(c)<0$，则 $g(c)$ 为 $g(x)$ 的一个极大值.
#ezexam.solution(show-number: false)[
（1）在 $(a,b)$ 内任取两不同点 $x_1,x_2$，根据拉格朗日公式
$ f(x_2)-f(x_1)=f'(xi)(x_2-x_1), quad xi "在" x_1 "与" x_2 "之间". $
因为 $f'(xi)>0$，所以当 $x_2>x_1$ 时 $f(x_2)>f(x_1)$，即 $f(x)$ 单增.

（2）因为
$ g''(c)=lim_(x->c)(g'(x)-g'(c))/(x-c)<0, $
故由极限的保号性，在 $c$ 的去心邻域内
$ (g'(x)-g'(c))/(x-c)<0. $
当 $x<c$ 时 $g'(x)>0$，当 $x>c$ 时 $g'(x)<0$，故 $g(c)$ 为极大值.
]
]

#ezexam.question(label: n => [1987 数四 7])[
设总成本 $C$ 关于产量 $x$ 的函数为 $C(x)=400+3x+1/2 x^2$，需求量 $x$ 关于价格 $P$ 的函数为 $P=100/sqrt(x)$，求：（1）边际成本；（2）边际收益；（3）边际利润；（4）收益对价格的弹性.
#ezexam.solution(show-number: false)[
分析　先求出成本函数、收益函数、利润函数，然后分别求导，即得相应的边际成本、边际收益、边际利润.

（1）成本函数为 $C(x)=400+3x+1/2 x^2$，所以边际成本 $C'(x)=3+x$.

（2）收益函数为 $R(x)=p x=100/sqrt(x) dot x=100sqrt(x)$，所以边际收益为 $R'(x)=50/sqrt(x)$.

（3）利润函数为 $L(x)=R(x)-C(x)$，所以边际利润为
$ L'(x)=R'(x)-C'(x)=50/sqrt(x)-x-3. $

（4）由 $p=100/sqrt(x)$，解得 $x=10000/p^2$，所以 $R(p)=10000/p$. 于是收益对价格的弹性为 $epsilon=p dot R'(p)/R(p)=-1$.
]
]

#ezexam.question(label: n => [1987 数四 8])[
设 $y=x^2,x in [0,1]$，问：$t$ 取何值，图中阴影部分的面积 $S_1$ 与 $S_2$ 之和 $S$ 最小？最大？
#align(center)[#image("assets/1987-数四-1987-数学四-面积.svg", width: 48mm)]
#ezexam.solution(show-number: false)[
解　$ S(t)=S_1(t)+S_2(t)=integral_0^t(t^2-x^2)dif x+integral_t^1(x^2-t^2)dif x $
$ =(t^2 x-1/3 x^3)|_0^t+(1/3 x^3-t^2 x)|_t^1=4/3 t^3-t^2+1/3. $
令 $S'(t)=4t^2-2t=2t(2t-1)=0$，得 $t=0$ 或 $t=1/2$. 在闭区间 $[0,1]$ 上，有 $S(0)=1/3$，$S(1/2)=1/4$，$S(1)=2/3$，可知当 $t=1/2$ 时，$S$ 取最小值；当 $t=1$ 时，$S$ 取最大值.
]
]

#ezexam.question(label: n => [1988 数三 1（2）、数四 1（2）])[
若函数 $f(x)$ 的极值点是 $x_0$，则必有 $f'(x_0)=0$.（　）
#ezexam.solution(show-number: false)[
错误. 反例如下：$f(x)=|x|$ 在 $x=0$ 点取极小值，但 $f'(0)$ 不存在.
]
]

#ezexam.question(label: n => [1988 数二 5])[
将长为 $a$ 的一段铁丝截成两段，用一段围成正方形，另一段围成圆，为使正方形与圆的面积之和最小，问两段铁丝的长为多少？
#ezexam.solution(show-number: false)[
设围成正方形的一段长为 $x$，另一段则为 $a-x$，正方形和圆面积之和
$ S=(x/4)^2+pi((a-x)/(2pi))^2. $
令 $S'=1/8 x-1/(2pi)(a-x)=0=>x_0=(4a)/(pi+4)$. 又 $S''(x_0)=1/8+1/(2pi)>0$. 故当围成正方形的一段铁丝长为 $(4a)/(pi+4)$，另一段为 $(pi a)/(pi+4)$ 时，可使正方形与圆的面积之和最小.
]
]

#ezexam.question(label: n => [1988 数四 5])[
将长为 $a$ 的一段铁丝截成两段，用一段围成正方形，另一段围成圆，为使正方形与圆的面积之和最小，问两段铁丝的长各为多少？
#ezexam.solution(show-number: false)[
对于实际问题，首先要根据已知构造数学模型. 设围成圆的一段铁丝长为 $x$，围成正方形的一段铁丝长为 $a-x$，圆与正方形的面积之和为 $S$，则
$ S=pi(frac(x,2pi))^2+(frac(a-x,4))^2=frac(x^2,4pi)+frac(1,16)x^2-frac(a,8)x+frac(a^2,16). $
令 $S'=frac(x,2pi)+frac(x,8)-frac(a,8)=0$，得 $x=frac(pi a,4+pi)$，且 $S''=frac(1,2pi)+frac(1,8)>0$. 所以当围成圆的铁丝长为 $frac(pi a,4+pi)$，围成正方形的铁丝长为 $a-frac(pi a,4+pi)=frac(4a,4+pi)$ 时，圆和正方形的面积之和最小.
]
]

#ezexam.question(label: n => [1989 数二 2（2）])[
若 $3a^2-5b<0$，则方程 $x^5+2a x^3+3b x+4c=0$（　）.
#choices([无实根.],[有唯一实根.],[有三个不同实根.],[有五个不同实根.])
#ezexam.solution(show-number: false)[
$ f(x)=x^5+2a x^3+3b x+4c$ 是奇次的，故方程 $f(x)=0$ 至少有一实根.

$f'(x)=5x^4+6a x^2+3b$ 的判别法
$ Delta=12(3a^2-5b)<0, $
故 $f'(x)>0$，所以 $f(x)$ 严格单调增加，方程 $f(x)=0$ 有根必唯一，故选 B.
]
]

#ezexam.question(label: n => [1989 数二 2（4）])[
设两函数 $f(x)$ 及 $g(x)$ 都在 $x=a$ 处取得极大值，则函数 $F(x)=f(x)g(x)$ 在 $x=a$ 处（　）.
#choices([必取极大值.],[必取极小值.],[不可能取极值.],[是否取极值不能确定.])
#ezexam.solution(show-number: false)[
取 $f(x)=g(x)=-x^2$，而 $f(x)g(x)=x^4$ 取了极小值；而
$ phi(x)=f(x)g(x)=-x^2(1-x^2) $
在 $x=0$ 处仍然取得了极大值. 这是因为
$ phi(x)=-x^2+x^4, quad phi'(x)=-2x+4x^3, quad phi''(x)=-2+12x^2. $
在驻点 $x=0$ 处 $phi''(0)=-2<0$，即取极大值. 于是也排除了 B. 故选 D.
]
]

#ezexam.question(label: n => [1989 数四 1（2）])[
某商品的需求量 $Q$ 与价格 $p$ 的函数关系为 $Q=a p^b$，其中 $a$ 和 $b$ 为常数，且 $a!=0$，则需求量对价格 $p$ 的弹性是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由弹性公式 $epsilon=p frac(Q'(p),Q(p))$，得
$ epsilon=p frac(a b p^(b-1),a p^b)=b. $
注：关键在于熟悉弹性的定义.
]
]

#ezexam.question(label: n => [1989 数四 4])[
已知某企业的总收入函数为 $R=26x-2x^2-4x^3$，总成本函数为 $C=8x+x^2$，其中 $x$ 表示产品的产量. 求利润函数、边际收入函数、边际成本函数以及企业获得最大利润时的产量和最大利润.
#ezexam.solution(show-number: false)[
① 利润函数为
$ L=R-C=26x-2x^2-4x^3-8x-x^2=18x-3x^2-4x^3. $
② 边际收入函数为 $M R=frac(dif R,dif x)=26-4x-12x^2$.
③ 边际成本函数为 $M C=frac(dif C,dif x)=8+2x$.
④ 对 $x$ 求导，并令 $L'=18-6x-12x^2=0$，得 $x=1$ 或 $x=-1.5$（产量不能为负，舍去）. 又因为 $L''(1)=(-6-24x)|_(x=1)=-30<0$，所以 $x=1$ 时 $L$ 达到极大值：
$ L(1)=(18x-3x^2-4x^3)|_(x=1)=11. $
因为 $x>0$ 时只有一个极大值，故该极大值就是最大值. 因此当产量为 $1$ 时利润最大，最大利润为 $11$.
]
]

#ezexam.question(label: n => [1990 数一 2（4）])[
已知 $f(x)$ 在 $x=0$ 的某个邻域内连续，且 $f(0)=0,lim_(x->0)f(x)/(1-cos x)=2$，则在点 $x=0$ 处 $f(x)$（　）.
#choices([不可导.],[可导，且 $f'(0)!=0$.],[取得极大值.],[取得极小值.])
#ezexam.solution(show-number: false)[
$ f'(0)&=lim_(x->0)frac(f(x)-f(0),x)=lim_(x->0)frac(f(x),1-cos x)frac(1-cos x,x) \
&=2lim_(x->0)frac(2sin^2(x/2),x)=2lim_(x->0)frac(sin(x/2),x/2)lim_(x->0)sin(x/2)=0. $
故 $x=0$ 是驻点. 又由 $lim_(x->0)frac(f(x),1-cos x)=2>0$ 的保号性，知在 $0$ 的某个去心邻域内有 $f(x)>0=f(0)$. 因此 $x=0$ 是极小值点，选 D.
]
]

#ezexam.question(label: n => [1990 数一 6])[
设不恒为常数的函数 $f(x)$ 在闭区间 $[a,b]$ 上连续，在开区间 $(a,b)$ 内可导，且 $f(a)=f(b)$. 证明在 $(a,b)$ 内至少存在一点 $xi$，使得 $f'(xi)>0$.
#ezexam.solution(show-number: false)[
证法一：因为 $f(x)$ 不恒为常数，至少存在 $x_0 in (a,b)$，使 $f(x_0)!=f(a)=f(b)$. 若 $f(x_0)>f(a)$，在 $[a,x_0]$ 上应用拉格朗日中值定理，存在 $xi in (a,x_0)$，使
$ f'(xi)=frac(f(x_0)-f(a),x_0-a)>0. $
若 $f(x_0)<f(b)$，在 $[x_0,b]$ 上应用拉格朗日中值定理，存在 $xi in (x_0,b)$，使
$ f'(xi)=frac(f(b)-f(x_0),b-x_0)>0. $
命题得证. 证法二：反证法. 若不存在这样的点，则对所有 $x in (a,b)$ 有 $f'(x)<=0$，所以 $f(x)$ 在 $[a,b]$ 上单调不增. 又 $f(a)=f(b)$，故 $f(x)$ 恒为常数，与题设矛盾.
]
]

#ezexam.question(label: n => [1990 数二 3（3）])[
求曲线 $y=1/(1+x^2) (x>0)$ 的拐点.
#ezexam.solution(show-number: false)[
$ y'=-(2x)/(1+x^2)^2, quad y''=(2(3x^2-1))/(1+x^2)^3. $
令 $y''=0$，得 $x=1/sqrt(3)$（$x>0$），没有二阶不可导点. 当 $x=1/sqrt(3)$ 时，$y=3/4$，点 $(1/sqrt(3),3/4)$ 是唯一的可能拐点. 由于 $0<x<1/sqrt(3)$ 时 $y''<0$，$x>1/sqrt(3)$ 时 $y''>0$，故所求拐点为 $(1/sqrt(3),3/4)$.
]
]

#ezexam.question(label: n => [1990 数二 5])[
证明：当 $x>0$，有不等式 $arctan x+1/x>pi/2$.
#ezexam.solution(show-number: false)[
设 $f(x)=arctan x+1/x-pi/2$，有 $f(+infinity)=lim_(x->+infinity)f(x)=0$，
$ f'(x)=1/(1+x^2)-1/x^2<0=>f(x)"单减", $
所以当 $0<x<+infinity$ 时，$f(x)>f(+infinity)=0$. 即 $arctan x+1/x>pi/2,x>0$.
]
]

#ezexam.question(label: n => [1990 数四 5])[
证明不等式 $1+x ln(x+sqrt(1+x^2))>=sqrt(1+x^2) (-infinity<x<+infinity)$.
#ezexam.solution(show-number: false)[
设 $f(x)=1+x ln(x+sqrt(1+x^2))-sqrt(1+x^2)$，则
$ f'(x)=ln(x+sqrt(1+x^2))+x frac(1+x/sqrt(1+x^2),x+sqrt(1+x^2))-frac(x,sqrt(1+x^2))=ln(x+sqrt(1+x^2)). $
令 $f'(x)=0$，得驻点 $x=0$. 而
$ f''(x)=frac(1,sqrt(1+x^2))>0, $
故 $x=0$ 为极小值点，亦即最小值点. 最小值 $f(0)=0$，所以 $f(x)>=0$，即
$ 1+x ln(x+sqrt(1+x^2))>=sqrt(1+x^2), quad -infinity<x<+infinity. $
注：通过极值的判定证明不等式，是证明函数不等式的常用方法之一.
]
]

#ezexam.question(label: n => [1991 数三 1（2）])[
曲线 $y=e^(-x^2)$ 的向上凸区间是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y''=(4x^2-2)e^(-x^2)$. 向上凸即 $y''<0$，故所求区间为 $(-sqrt(2)/2,sqrt(2)/2)$.
]
]

#ezexam.question(label: n => [1991 数三 4])[
利用导数证明：当 $x>1$ 时，有不等式 $(ln(1+x))/(ln x)>x/(1+x)$.
#ezexam.solution(show-number: false)[
*证一* 令 $F(x)=(1+x)ln(1+x)-x ln x$，则 $F'(x)=ln(1+1/x)>0$. 又 $F(1)=2ln 2>0$，故当 $x>1$ 时 $F(x)>0$. 除以正数 $(1+x)ln x$ 即得结论.

*证二* 令 $g(x)=x ln x$，在 $x>1$ 时 $g'(x)=1+ln x>0$，所以 $g(1+x)>g(x)$，即 $(1+x)ln(1+x)>x ln x$，从而得证.
]
]

#ezexam.question(label: n => [1991 数三 7])[
如图，$A$ 和 $D$ 分别是曲线 $y=e^x$ 和 $y=e^(-2x)$ 上的点，$A B$ 和 $D C$ 均垂直 $x$ 轴，且 $abs(A B):abs(D C)=2:1$，$abs(A B)<1$，求点 $B$ 和 $C$ 的横坐标，使梯形 $A B C D$ 的面积最大.
#cetz.canvas({
  import cetz.draw: *
  let p(x, y) = (2.4 * x, 1.3 * y)
  let xb = -0.9
  let xc = (calc.ln(2) - xb) / 2
  let ya = calc.exp(xb)
  let yd = calc.exp(-2 * xc)
  line(p(xb, 0), p(xb, ya), p(xc, yd), p(xc, 0), close: true, fill: luma(235))
  line(p(-1.6, 0), p(1.55, 0), mark: (end: ">"))
  line(p(0, -0.2), p(0, 3.5), mark: (end: ">"))
  line(..range(121).map(i => { let x = -1.45 + 2.55 * i / 120; p(x, calc.exp(x)) }))
  line(..range(121).map(i => { let x = -0.58 + 1.98 * i / 120; p(x, calc.exp(-2 * x)) }))
  content(p(xb - 0.12, ya + 0.18), $A$)
  content(p(xb, -0.25), $B$)
  content(p(xc + 0.13, yd + 0.19), $D$)
  content(p(xc, -0.25), $C$)
  content(p(-0.12, -0.25), $O$)
  content(p(1.62, -0.1), $x$)
  content(p(0.13, 3.5), $y$)
  content(p(1.1, 2.5), $y=e^x$, anchor: "west")
  content(p(-0.8, 2.6), $y=e^(-2x)$, anchor: "east")
})
#ezexam.solution(show-number: false)[
设 $B,C$ 的横坐标分别为 $x_1,x$. 由高度比得 $e^(x_1)=2e^(-2x)$，所以 $x_1=ln 2-2x$，$B C=3x-ln 2$. 面积为
$ S(x)=3/2(3x-ln 2)e^(-2x), quad S'(x)=3/2(3-6x+2ln 2)e^(-2x). $
驻点为 $x=1/2+(ln 2)/3$. 导数在该点左侧为正、右侧为负，且该点满足题设条件，故为最大值点. 所求横坐标为 $x_B=(ln 2)/3-1$，$x_C=1/2+(ln 2)/3$.
]
]

#ezexam.question(label: n => [1991 数四 1（3）、数五 1（3）])[
设 $f(x)=x e^x$，则 $f^((n))(x)$ 在点 $x=$ #fillin(len: 4em)[] 处取极小值 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由莱布尼茨公式 $f^((n))(x)=(x+n)e^x$，其导数为 $(x+n+1)e^x$，在 $x=-(n+1)$ 两侧由负变正，故在该点取极小值 $-e^(-(n+1))=-1/e^(n+1)$.
]
]

#ezexam.question(label: n => [1991 数四 7、数五 8])[
某厂家生产的一种产品同时在两个市场销售，售价分别为 $p_1$ 和 $p_2$，销售量分别为 $q_1$ 和 $q_2$；需求函数分别为
$ q_1=24-0.2p_1, quad q_2=10-0.05p_2, $
总成本函数为 $C=35+40(q_1+q_2)$. 试问：厂家如何确定两个市场的售价，能使其获得的总利润最大？最大总利润为多少？
#ezexam.solution(show-number: false)[
*解一* 总利润为
$ L=p_1 q_1+p_2 q_2-C=32p_1-0.2p_1^2+12p_2-0.05p_2^2-1395. $
由 $L_(p_1)=32-0.4p_1=0$，$L_(p_2)=12-0.1p_2=0$，得 $p_1=80,p_2=120$. 二阶导数组成的矩阵为 $op("diag")(-0.4,-0.1)$，负定，故这是唯一最大值点；此时 $q_1=8,q_2=4$，最大总利润为605.

*解二* 以销量为变量，价格为 $p_1=120-5q_1$、$p_2=200-20q_2$，所以
$ L=80q_1-5q_1^2+160q_2-20q_2^2-35. $
由 $L_(q_1)=80-10q_1=0$、$L_(q_2)=160-40q_2=0$，得 $q_1=8,q_2=4$，同样得 $p_1=80,p_2=120$，最大总利润为605.
]
]

#ezexam.question(label: n => [1991 数五 9])[
证明不等式 $ln(1+1/x)>1/(1+x)$（$0<x<+infinity$）.
#ezexam.solution(show-number: false)[
*证一* 对 $ln t$ 在 $[x,x+1]$ 上应用拉格朗日中值定理，有 $ln(x+1)-ln x=1/xi$，其中 $x<xi<x+1$. 因此 $ln(1+1/x)=1/xi>1/(1+x)$.

*证二* 令 $F(x)=ln(1+1/x)-1/(1+x)$，则 $F'(x)=-1/(x(1+x)^2)<0$，且 $lim_(x arrow +infinity)F(x)=0$. 故在 $(0,+infinity)$ 内恒有 $F(x)>0$.
]
]

#ezexam.question(label: n => [1992 数三 1（1）、数四 1（2）])[
设商品的需求函数为 $Q=100-5P$，其中 $Q,P$ 分别表示需求量和价格，如果商品需求弹性的绝对值大于1，则商品价格的取值范围是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由 $Q=100-5P$ 得 $Q'(P)=-5$，需求弹性为
$ epsilon=P frac(Q'(P),Q(P))=-frac(5P,100-5P). $
令 $|epsilon|=|frac(5P,100-5P)|>1$，解得 $P>20$ 或 $10<P<20$. 又由 $Q(P)=0$ 得最高价格 $P=20$，故价格范围为 $(10,20]$.
]
]

#ezexam.question(label: n => [1992 数三 7])[
求证：当 $x>=1$ 时，$arctan x-1/2 arccos((2x)/(1+x^2))=pi/4$.
#ezexam.solution(show-number: false)[
证明一：令 $f(x)=arctan x-frac(1,2)arccos(frac(2x,1+x^2))-pi/4$，则对于 $x>1$，
$ f'(x)=frac(1,1+x^2)+frac(2,2)frac((1+x^2)(1-x^2),(x^2-1)(1+x^2)^2)=0. $
又 $f$ 在 $[1,+infinity)$ 连续，所以它在此区间为常数，从而 $f(x)=f(1)=0$，即结论成立. 证明二：$f$ 在 $[1,x]$ 连续，在 $(1,x)$ 可导，由拉格朗日中值定理存在 $xi in (1,x)$，使
$ f(x)-f(1)=f'(xi)(x-1)=0. $
因为 $f(1)=0$，所以 $f(x)=0$，得证.
]
]

#ezexam.question(label: n => [1992 数二 1（2）])[
函数 $y=x+2cos x$ 在 $[0,pi/2]$ 上的最大值为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
令 $y'=1-2sin x=0$，解得驻点 $x=pi/6$. 比较如下函数值：
$ y(0)=2, quad y(pi/6)=pi/6+sqrt(3), quad y(pi/2)=pi/2. $
得知最大值为 $pi/6+sqrt(3)$.
]
]

#ezexam.question(label: n => [1992 数四 7])[
设生产某产品的固定成本为10，而当产量为 $x$ 时的边际成本函数为
$ M C=40-20x+3x^2 $
边际收入函数为
$ M R=32-10x. $
试求：（1）总利润函数；

（2）使总利润最大的产量.
#ezexam.solution(show-number: false)[
（1）由 $dif C/dif x=40-20x+3x^2,dif R/dif x=32-10x$，积分得
$ C(x)=40x-10x^2+x^3+C_1, quad R(x)=32x-5x^2+C_2. $
固定成本为 $10$，所以 $C(0)=10,C_1=10$；$R(0)=0$，故 $C_2=0$. 所以
$ C(x)=10+40x-10x^2+x^3, quad R(x)=32x-5x^2, $
总利润函数为 $L(x)=R(x)-C(x)=-10-8x+5x^2-x^3$.
（2）$L'(x)=-8+10x-3x^2,L''(x)=10-6x$. 由 $L'(x)=0$ 得驻点 $x_1=4/3,x_2=2$. $L''(4/3)=2>0$，所以 $x_1$ 是极小值点，舍去；$L''(2)=-2<0$，所以 $x_2$ 是极大值点. 故当产量为 $2$ 时总利润最大.
]
]

#ezexam.question(label: n => [1992 数四 8])[
求证：方程 $x+p+q cos x=0$ 恰有一个实根，其中 $p,q$ 为常数，且 $0<q<1$.
#ezexam.solution(show-number: false)[
（1）存在性：令 $f(x)=x+p+q cos x$. 当 $x->+infinity$ 时，$f(x)->+infinity$，所以存在 $b$ 使 $f(b)>0$；当 $x->-infinity$ 时，$f(x)->-infinity$，所以存在 $a$ 使 $f(a)<0$. 由介值定理，$(a,b)$ 内存在 $c$ 使 $f(c)=0$.
（2）唯一性. 方法一：反证. 若有两个不同实根 $x_1,x_2$，由罗尔定理，两者之间存在 $x_0$ 使 $f'(x_0)=0$，即 $1-q sin x_0=0$，于是 $sin x_0=1/q>1$，矛盾. 故实根唯一. 方法二：因为 $f'(x)=1-q sin x>0$，$f$ 在实数轴严格增加，所以实根唯一. 注：存在性常用连续函数介值定理，唯一性常用罗尔定理，也可用函数单调性判定.
]
]

#ezexam.question(label: n => [1993 数一 6（1）、数二 6（1）])[
设在 $[0,+infinity)$ 上函数 $f(x)$ 有连续导数，且 $f'(x)>=k>0$，$f(0)<0$，证明 $f(x)$ 在 $(0,+infinity)$ 内有且仅有一个零点.
#ezexam.solution(show-number: false)[
由 $f(x)-f(0)=integral_0^x f'(t)dif t>=k x$，取 $x_1>-f(0)/k$ 即有 $f(x_1)>0$. 由连续性和零点定理，$(0,x_1)$ 内至少存在一个零点. 又 $f'>0$，故 $f$ 严格递增，零点唯一.
]
]

#ezexam.question(label: n => [1993 数一 6（2）、数二 6（2）])[
设 $b>a>e$，证明 $a^b>b^a$.
#ezexam.solution(show-number: false)[
令 $f(x)=x ln a-a ln x$（$x>=a$）. 因为 $f'(x)=ln a-a/x>1-a/x>=0$，所以 $f(b)>f(a)=0$，即 $b ln a>a ln b$，从而 $a^b>b^a$.
]
]

#ezexam.question(label: n => [1993 数三 2（4）])[
设常数 $k>0$，函数 $f(x)=ln x-x/e+k$ 在 $(0,+infinity)$ 内零点个数为（　）.
#choices[3][2][1][0]
#ezexam.solution(show-number: false)[
B.$f'=1/x-1/e$，所以在 $(0,e)$ 递增、$(e,+infinity)$ 递减，最大值 $f(e)=k>0$，而两端极限均为 $-infinity$，故恰有两个零点.
]
]

#ezexam.question(label: n => [1993 数三 6])[
作半径为 $r$ 的球的外切正圆锥，问此圆锥的高 $h$ 为何值时，其体积 $V$ 最小，并求出该最小值.
#ezexam.solution(show-number: false)[
设圆锥底面圆半径为 $R$. 在轴截面中，$S C=h$，$O C=O D=r$，$B C=R$，$O D$ 垂直于母线 $S B$.
#cetz.canvas({
  import cetz.draw: *
  let rr = calc.sqrt(2)
  line((-rr,0),(0,4),(rr,0))
  let front = range(81).map(i => { let t = 180deg + i * 180deg / 80; (rr * calc.cos(t), 0.32 * calc.sin(t)) })
  let back = range(81).map(i => { let t = i * 180deg / 80; (rr * calc.cos(t), 0.32 * calc.sin(t)) })
  line(..front)
  line(..back, stroke: (dash: "dashed"))
  circle((0,1), radius: 1, stroke: (dash: "dashed"))
  line((0,4),(0,0), stroke: (dash: "dashed"))
  line((0,1),(calc.sqrt(8)/3,4/3))
  line((0,0),(rr,0), stroke: (dash: "dashed"))
  line((1.95,0),(1.95,4), mark: (start: ">", end: ">"))
  content((2.15,2), $h$)
  content((-0.18,4.15), $S$)
  content((-0.2,1), $O$)
  content((-0.15,-0.18), $C$)
  content((rr+0.15,-0.1), $B$)
  content((1.12,1.4), $D$)
})
由直角三角形相似，$R/h=r/sqrt((h-r)^2-r^2)$，所以
$ V(h)=pi/3 R^2 h=(pi r^2)/3 dot h^2/(h-2r), quad h>2r. $
$ V'(h)=(pi r^2)/3 dot (h(h-4r))/(h-2r)^2. $
导数在 $(2r,4r)$ 为负，在 $(4r,+infinity)$ 为正，故 $h=4r$ 时体积最小，$V_min=(8pi r^3)/3$.
]
]

#ezexam.question(label: n => [1993 数三 7])[
设 $x>0$，常数 $a>e$，证明 $(a+x)^a<a^(a+x)$.
#ezexam.solution(show-number: false)[
令 $f(x)=(a+x)ln a-a ln(a+x)$，则 $f(0)=0$，且 $f'(x)=ln a-a/(a+x)>0$. 故 $x>0$ 时 $f(x)>0$，即 $a ln(a+x)<(a+x)ln a$，从而得证.
]
]

#ezexam.question(label: n => [1993 数五 5])[
已知某厂生产 $x$ 件产品的成本为 $C=25000+200x+1/40 x^2$（元）. 问：

（1）要使平均成本最小，应生产多少件产品？

（2）若产品以每件500元售出，要使利润最大，应生产多少件产品？
#ezexam.solution(show-number: false)[
（1）平均成本 $y=C/x=25000/x+200+x/40$，故 $y'=-25000/x^2+1/40$. 在 $x>0$ 内唯一驻点为 $x=1000$，其前导数为负、其后为正，故应生产1000件.

（2）利润 $L=500x-C=300x-25000-x^2/40$，令 $L'=300-x/20=0$，得 $x=6000$. 又 $L''=-1/20<0$，故应生产6000件.
]
]

#ezexam.question(label: n => [1993 数五 6])[
设 $p,q$ 是大于1的常数，且 $1/p+1/q=1$. 证明：对于任意 $x>0$，有 $1/p x^p+1/q>=x$.
#ezexam.solution(show-number: false)[
令 $f(x)=x^p/p+1/q-x$，则 $f'=x^(p-1)-1$，在 $(0,1)$ 为负，在 $(1,+infinity)$ 为正. 因此最小值为 $f(1)=1/p+1/q-1=0$，即得结论.
]
]

#ezexam.question(label: n => [1993 数四 5])[
设某产品的成本函数为 $C=a q^2+b q+c$，需求函数为 $q=(d-p)/e$. 其中 $C$ 为成本，$q$ 为需求量（即产量），$p$ 为单价；$a,b,c,d,e$ 都是正的常数，且 $d>b$. 求：

（1）利润最大时的产量及最大利润；

（2）需求对价格的弹性；

（3）需求对价格弹性的绝对值为1时的产量.
#ezexam.solution(show-number: false)[
（1）由 $p=d-e q$，利润为 $L=p q-C=(d-b)q-(e+a)q^2-c$. 令 $L'=d-b-2(e+a)q=0$，得
$ q_*=(d-b)/(2(e+a)), quad L_max=(d-b)^2/(4(e+a))-c. $
因 $L''=-2(e+a)<0$，该点给出最大利润.

（2）按需求价格弹性的正号约定，
$ eta=-p/q dot (dif q)/(dif p)=p/(e q)=(d-e q)/(e q). $
若采用带符号的弹性定义，则为其相反数.

（3）由 $abs(eta)=1$ 得 $q=d/(2e)$.
]
]

#ezexam.question(label: n => [1993 数四 7])[
假设函数 $f(x)$ 在 $[0,1]$ 上连续，在 $(0,1)$ 内二阶可导. 过点 $A(0,f(0))$ 与 $B(1,f(1))$ 的直线与曲线 $y=f(x)$ 相交于点 $C(c,f(c))$，其中 $0<c<1$. 证明：在 $(0,1)$ 内至少存在一点 $xi$ 使 $f''(xi)=0$.
#ezexam.solution(show-number: false)[
证一：分别在 $[0,c]$ 与 $[c,1]$ 上应用拉格朗日中值定理，得 $xi_1∈(0,c)$、$xi_2∈(c,1)$，使 $f'(xi_1)=f'(xi_2)=f(1)-f(0)$. 再对 $f'$ 应用罗尔定理，得某 $xi∈(xi_1,xi_2)$ 满足 $f''(xi)=0$. 证二：令 $F(x)=f(x)-[f(1)-f(0)]x-f(0)$，则 $F(0)=F(c)=F(1)=0$. 连续两次应用罗尔定理即得 $F''(xi)=f''(xi)=0$.
]
]

#ezexam.question(label: n => [1994 数三 4])[
设当 $x>0$ 时，方程 $k x+1/x^2=1$ 有且仅有一个解，求 $k$ 的取值范围.
#ezexam.solution(show-number: false)[
令 $f(x)=k x+1/x^2-1$，则 $f'=k-2/x^3$，$f''=6/x^4>0$. 当 $k<=0$ 时，函数严格递减，从 $+infinity$ 趋于负值，恰有一根. 当 $k>0$ 时，函数在 $x=(2/k)^(1/3)$ 处取得唯一极小值，两端趋于 $+infinity$；恰有一根等价于极小值为零，解得 $k=2sqrt(3)/9$. 故 $k∈(-infinity,0]∪{2sqrt(3)/9}$.
]
]

#ezexam.question(label: n => [1995 数MBA 6])[
已知某企业生产某种产品的需求函数为 $P=26-2Q-4Q^2$，总成本 $C=8Q+Q^2$，其中 $Q$ 表示该产品的产量（需求量），$P$ 表示产品价格. 求利润函数、边际收入函数、边际成本函数，以及企业获得最大利润时的产量和最大利润.
#ezexam.solution(show-number: false)[
总收入为 $R=P Q=26Q-2Q^2-4Q^3$，利润为 $L=R-C=18Q-3Q^2-4Q^3$. 边际收入为 $R'=26-4Q-12Q^2$，边际成本为 $C'=8+2Q$. 令 $L'=18-6Q-12Q^2=0$，取非负根 $Q=1$. 在 $Q>=0$ 上，利润先增后减，因此产量为1时利润最大，最大利润为 $L(1)=11$.
]
]

#ezexam.question(label: n => [1995 数MBA 7])[
设 $f(x),g(x)$ 在 $[a,b]$ 上连续，且满足 $f(a)>g(a)$，$f(b)<g(b)$. 证明至少存在一点 $xi in (a,b)$，使 $f(xi)=g(xi)$.
#ezexam.solution(show-number: false)[
令 $phi(x)=f(x)-g(x)$，则 $phi$ 在 $[a,b]$ 上连续，且 $phi(a)>0$、$phi(b)<0$. 由零点定理，存在 $xi in (a,b)$ 使 $phi(xi)=0$，即 $f(xi)=g(xi)$.
]
]

#ezexam.question(label: n => [1995 数一 7、数二 7])[
假设函数 $f(x)$ 和 $g(x)$ 在 $[a,b]$ 上存在二阶导数，并且 $g''(x)≠0$，$f(a)=f(b)=g(a)=g(b)=0$. 试证：

（1）在开区间 $(a,b)$ 内 $g(x)≠0$；

（2）在开区间 $(a,b)$ 内至少存在一点 $xi$，使 $f(xi)/g(xi)=(f''(xi))/g''(xi)$.
#ezexam.solution(show-number: false)[
（1）若内点 $c$ 满足 $g(c)=0$，在 $[a,c]$、$[c,b]$ 各用一次罗尔定理，再对两个导数零点之间用罗尔定理，得某点 $g''=0$，矛盾.

（2）令 $phi=f g'-f'g$，则 $phi(a)=phi(b)=0$. 罗尔定理给出内点 $xi$ 使 $phi'(xi)=f(xi)g''(xi)-f''(xi)g(xi)=0$. 由两分母非零，即得结论.
]
]

#ezexam.question(label: n => [1995 数三 8])[
设 $lim_(x arrow 0)f(x)/x=1$，且 $f''(x)>0$，证明 $f(x)>=x$.
#ezexam.solution(show-number: false)[
由条件得 $f(0)=0$、$f'(0)=1$. 泰勒公式给出 $f(x)=x+x^2 (f''(xi))/2$，其中 $xi$ 在0与 $x$ 之间. 因 $f''(xi)>0$，故 $f(x)>=x$，等号仅在 $x=0$ 时成立.
]
]

#ezexam.question(label: n => [1995 数四 7、数五 6])[
设某产品的需求函数为 $Q=Q(P)$，收益函数为 $R=P Q$，其中 $P$ 为产品价格，$Q$ 为需求量（产品产量），$Q(P)$ 是单调减函数. 如果当价格为 $P_0$、对应产量为 $Q_0$ 时，边际收益 $((dif R)/(dif Q))|_(Q=Q_0)=a>0$，收益对价格的边际效应 $((dif R)/(dif P))|_(P=P_0)=c<0$，需求对价格的弹性为 $E_P=b>1$. 求 $P_0,Q_0$.
#ezexam.solution(show-number: false)[
由 $E_P=-(P/Q)(dif Q)/(dif P)$，得 $(dif R)/(dif Q)=P(1-1/E_P)$、$(dif R)/(dif P)=Q(1-E_P)$. 因此 $a=P_0(1-1/b)$、$c=Q_0(1-b)$，故 $P_0=a b/(b-1)$、$Q_0=c/(1-b)$.
]
]

#ezexam.question(label: n => [1995 数五 7])[
设 $f(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内可导. 证明至少存在一点 $xi in (a,b)$，使 $(b f(b)-a f(a))/(b-a)=f(xi)+xi f'(xi)$.
#ezexam.solution(show-number: false)[
令 $F(x)=x f(x)$，由拉格朗日中值定理，存在 $xi in (a,b)$，使 $(F(b)-F(a))/(b-a)=F'(xi)=f(xi)+xi f'(xi)$，即得结论.
]
]

#ezexam.question(label: n => [1995 数五 8])[
求函数 $z=f(x,y)=x^2 y(4-x-y)$ 在区域 $D={(x,y) | x>=0, y>=0, x+y<=6}$ 内的极值以及最大值、最小值.
#ezexam.solution(show-number: false)[
在区域内部，令 $f_x=x y(8-3x-2y)=0$、$f_y=x^2(4-x-2y)=0$，得驻点 $(2,1)$. 该点的海森矩阵为 $mat(-6,-4;-4,-8)$，负定，故为极大值点，极大值为4. 在 $x=0$ 或 $y=0$ 上函数值为0；在 $x+y=6$ 上，$f(x,6-x)=2x^3-12x^2$（$0<=x<=6$），其最小值在 $x=4$ 处取得，为 $-64$. 比较可知，最大值为 $f(2,1)=4$，最小值为 $f(4,2)=-64$.
]
]

#ezexam.question(label: n => [1996 数一 2（2）])[
$f(x)$ 有二阶连续导数，且 $f'(0)=0$，$lim_(x arrow 0)(f''(x))/abs(x)=1$，则（　）.
#choices[$f(0)$ 是 $f(x)$ 的极大值][$f(0)$ 是 $f(x)$ 的极小值][$(0,f(0))$ 是曲线 $y=f(x)$ 的拐点][$f(0)$ 不是极值，$(0,f(0))$ 也不是拐点]
#ezexam.solution(show-number: false)[
B. 在0的去心邻域内 $f''(x)>0$，所以 $f'$ 严格增加，且在0处由负变正，因此 $f(0)$ 为极小值.
]
]

#ezexam.question(label: n => [1996 数一 7])[
设 $f(x)$ 在 $[0,1]$ 上具有二阶导数，且满足 $abs(f(x))<=a$、$abs(f''(x))<=b$，其中 $a,b$ 都是非负常数，$c$ 是 $(0,1)$ 内任意一点. 证明 $abs(f'(c))<=2a+b/2$.
#ezexam.solution(show-number: false)[
在 $c$ 点作泰勒展开，分别取 $x=0,1$，得
$ f(0)=f(c)-c f'(c)+1/2 f''(xi_1)c^2, $
$ f(1)=f(c)+(1-c)f'(c)+1/2 f''(xi_2)(1-c)^2. $
两式相减后取绝对值，得 $abs(f'(c))<=2a+b/2 (c^2+(1-c)^2)<=2a+b/2$.
]
]

#ezexam.question(label: n => [1996 数三 2（4）])[
在区间 $(-infinity,+infinity)$ 内，方程 $abs(x)^(1/4)+abs(x)^(1/2)-cos x=0$（　）.
#choices[无实根][有且仅有一个实根][有且仅有两个实根][有无穷多个实根]
#ezexam.solution(show-number: false)[
C. 左端为偶函数，在0处为 $-1$，在1处大于0，且在 $(0,1)$ 上严格增加.$x>=1$ 时左端为正，故恰有一正一负两个根.
]
]

#ezexam.question(label: n => [1996 数三 7])[
设 $f(x)$ 在 $[a,b]$ 上具有二阶导数，且 $f(a)=f(b)=0$、$f'(a)f'(b)>0$. 证明存在 $xi,eta in (a,b)$，使 $f(xi)=0$ 及 $f''(eta)=0$.
#ezexam.solution(show-number: false)[
不妨设两端导数均为正，则在 $a$ 右侧附近函数为正，在 $b$ 左侧附近为负. 由连续性，存在内点 $xi$ 使 $f(xi)=0$；两端导数均为负时同理. 对 $[a,xi]$、$[xi,b]$ 分别用罗尔定理，得到 $f'$ 的两个内点零点，再对两点间的 $f'$ 用罗尔定理，得到 $f''(eta)=0$.
]
]

#ezexam.question(label: n => [1996 数五 2（1）])[
若 $f'(x_0)=f''(x_0)=0$，$f'''(x_0)>0$，则（　）.
#choices[$f'(x_0)$ 是 $f'(x)$ 的极大值][$f(x_0)$ 是 $f(x)$ 的极大值][$f(x_0)$ 是 $f(x)$ 的极小值][$(x_0,f(x_0))$ 是曲线 $y=f(x)$ 的拐点]
#ezexam.solution(show-number: false)[
D. 由 $f'''(x_0)>0$ 及 $f''(x_0)=0$，$f''(x)$ 在 $x_0$ 两侧由负变正，故曲线凹凸性改变，$(x_0,f(x_0))$ 为拐点.
]
]

#ezexam.question(label: n => [1996 数四 7、数五 6])[
设某商品单价为 $p$ 时，售出数量 $Q=a/(p+b)-c$，其中 $a,b,c>0$，且 $a>b c$.

（1）求 $p$ 在何范围变化时，使相应销售额增加或减少；

（2）要使销售额最大，单价 $p$ 应取何值？最大销售额是多少？
#ezexam.solution(show-number: false)[
销售额为 $R=p Q$，$R'=a b/(p+b)^2-c$，驻点为 $p_0=sqrt(a b/c)-b>0$.

（1）在实际价格范围 $0<p<a/c-b$ 内，$p<p_0$ 时销售额随价格增加而增加；$p>p_0$ 时随价格增加而减少.

（2）$p=p_0$ 时最大销售额为 $R_(max)=(sqrt(a)-sqrt(b c))^2$.
]
]

#ezexam.question(label: n => [1997 数三 5])[
一商家销售某种商品的价格满足关系 $p=7-0.2x$（万元/吨），$x$ 为销售量（单位：吨），商品的成本函数是 $C=3x+1$（万元）.

（1）若每销售一吨商品，政府要征税 $t$（万元），求该商家获最大利润时的销售量；

（2）$t$ 为何值时，政府税收总额最大？
#ezexam.solution(show-number: false)[
（1）税后利润 $R=-0.2x^2+(4-t)x-1$. 当 $0<=t<4$ 时，最大利润对应 $x=5/2 (4-t)$ 吨；$t>=4$ 时最优销量为0.

（2）在 $0<=t<=4$ 时，总税额 $T=t x=10t-5t^2/2$，在 $t=2$ 时最大；更高税率下销量为0. 因此应取 $t=2$ 万元/吨.
]
]

#ezexam.question(label: n => [1997 数二 2（3）])[
已知函数 $y=f(x)$ 对一切 $x$ 满足 $x f''(x)+3x[f'(x)]^2=1-e^(-x)$，若 $f'(x_0)=0$（$x_0≠0$），则（　）.
#choices[$f(x_0)$ 是 $f(x)$ 的极大值][$f(x_0)$ 是 $f(x)$ 的极小值][$(x_0,f(x_0))$ 是曲线 $y=f(x)$ 的拐点][$f(x_0)$ 不是 $f(x)$ 的极值，$(x_0,f(x_0))$ 也不是曲线 $y=f(x)$ 的拐点]
#ezexam.solution(show-number: false)[
B. 代入得 $f''(x_0)=(1-e^(-x_0))/x_0>0$，由二阶导数判别法，$f(x_0)$ 是极小值.
]
]

#ezexam.question(label: n => [1997 数二 8])[
就 $k$ 的不同取值情况，确定方程 $x-pi/2 sin x=k$ 在开区间 $(0,pi/2)$ 内根的个数，并证明你的结论.
#ezexam.solution(show-number: false)[
令 $F(x)=x-pi/2 sin x$，则 $F'(x)=1-pi/2 cos x$. 唯一驻点为 $x_0=arccos(2/pi)$，在其左侧递减，右侧递增. 两端点值均为0，最小值为
$ m=arccos(2/pi)-1/2 sqrt(pi^2-4)<0. $
因此 $k<m$ 或 $k>=0$ 时无根；$k=m$ 时有唯一根 $x_0$；$m<k<0$ 时，两段严格单调区间内各有一根，共两个不同根.
]
]

#ezexam.question(label: n => [1997 数四 5])[
假设某种商品的需求量 $Q$ 是单价 $p$（单位：元）的函数：$Q=12000-80p$；商品的总成本 $C$ 是需求量 $Q$ 的函数：$C=25000+50Q$；每单位商品需要纳税2元. 试求使销售利润最大的商品单价和最大利润额.
#ezexam.solution(show-number: false)[
利润为 $R=(p-2)Q-C=-80p^2+16160p-649000$. 令 $R'(p)=-160p+16160=0$，得 $p=101$. 由于 $R''=-160<0$，该点取得最大值. 因此最优单价为101元，最大利润为 $R(101)=167080$ 元.
]
]

#ezexam.question(label: n => [1998 数三 6])[
设函数 $f(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内可导，且 $f'(x)!=0$. 试证存在 $xi,eta in (a,b)$，使得
$ frac(f'(xi),f'(eta))=frac(e^b-e^a,b-a)dot e^(-eta). $
#ezexam.solution(show-number: false)[
令 $g(x)=e^x$，则 $g(x)$ 与 $f(x)$ 在 $[a,b]$ 上满足柯西中值定理条件，故由柯西中值定理，存在 $eta in (a,b)$，使得
$ frac(f(b)-f(a),e^b-e^a)=frac(f'(eta),e^eta), quad "（2分）" $
即
$ frac(f(b)-f(a),b-a)=frac((e^b-e^a)e^(-eta),b-a)dot f'(eta). quad "（3分）" $
又 $f(x)$ 在 $[a,b]$ 上满足拉格朗日中值定理条件，故由拉格朗日中值定理，存在 $xi in (a,b)$，使得 $frac(f(b)-f(a),b-a)=f'(xi)$. （5分）

由题设 $f'(x)!=0$ 知 $f'(eta)!=0$，从而
$ frac(f'(xi),f'(eta))=frac(e^b-e^a,b-a)dot e^(-eta). quad "（6分）" $
]
]

#ezexam.question(label: n => [1998 数二 2（4）])[
设函数 $f(x)$ 在 $x=a$ 的某个邻域内连续，且 $f(a)$ 为其极大值，则存在 $delta>0$，当 $x in (a-delta,a+delta)$ 时，必有（　）.
#choices[$(x-a)[f(x)-f(a)]>=0$.][$(x-a)[f(x)-f(a)]<=0$.][$lim_(t -> a) frac(f(t)-f(x),(t-x)^2)>=0$（$x!=a$）.][$lim_(t -> a) frac(f(t)-f(x),(t-x)^2)<=0$（$x!=a$）.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [1998 数二 11])[
设 $x in (0,1)$，证明

（1）$(1+x)ln^2(1+x)<x^2$；

（2）$frac(1,ln 2)-1<frac(1,ln(1+x))-frac(1,x)<frac(1,2)$.
#ezexam.solution(show-number: false)[
（1）令 $phi(x)=(1+x)ln^2(1+x)-x^2$，则有 $phi(0)=0$， （1分）
$ phi'(x)=ln^2(1+x)+2ln(1+x)-2x, quad phi'(0)=0. $
因为当 $x in (0,1)$ 时，$phi''(x)=frac(2,1+x)[ln(1+x)-x]<0$，所以 $phi'(x)<0$，从而 $phi(x)<0$，即
$ (1+x)ln^2(1+x)<x^2. quad "（3分）" $
（2）令 $f(x)=frac(1,ln(1+x))-frac(1,x)$，$x in (0,1]$，则有
$ f'(x)=frac((1+x)ln^2(1+x)-x^2,x^2(1+x)ln^2(1+x)). quad "（4分）" $
由（1）知，$f'(x)<0$（当 $x in (0,1)$），于是推知在 $(0,1)$ 内 $f(x)$ 单调减少. 又 $f(x)$ 在区间 $(0,1]$ 上连续，且 $f(1)=frac(1,ln 2)-1$，故当 $x in (0,1)$ 时，
$ f(x)=frac(1,ln(1+x))-frac(1,x)>frac(1,ln 2)-1. $
不等式左边证毕. （6分）

又
$ lim_(x -> 0^+) f(x)&=lim_(x -> 0^+) frac(x-ln(1+x),x ln(1+x))=lim_(x -> 0^+) frac(x-ln(1+x),x^2) \
&=lim_(x -> 0^+) frac(x,2x(1+x))=frac(1,2), $
故当 $x in (0,1)$ 时，$f(x)=frac(1,ln(1+x))-frac(1,x)<frac(1,2)$，不等式右边证毕. （8分）
]
]

#ezexam.question(label: n => [1998 数四 7])[
设 $f(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内可导，且 $f(a)=f(b)=1$，试证存在 $xi,eta in (a,b)$，使得
$ e^(eta-xi)[f(eta)+f'(eta)]=1. $
#ezexam.solution(show-number: false)[
令 $F(x)=e^x f(x)$，则 $F(x)$ 在 $[a,b]$ 上满足拉格朗日中值定理条件，故存在 $eta in (a,b)$，使得
$ frac(e^b f(b)-e^a f(a),b-a)=e^eta[f(eta)+f'(eta)]. quad "（3分）" $
由条件 $f(a)=f(b)=1$，得
$ frac(e^b-e^a,b-a)=e^eta[f(eta)+f'(eta)]. quad "（1）" quad "（4分）" $
再令 $phi(x)=e^x$，则 $phi(x)$ 在 $[a,b]$ 上满足拉格朗日中值定理条件，故存在 $xi in (a,b)$，使得
$ frac(e^b-e^a,b-a)=e^xi. quad "（2）" quad "（5分）" $
综合（1）、（2）两式，有
$ e^(eta-xi)[f(eta)+f'(eta)]=1. quad "（6分）" $
]
]

#ezexam.question(label: n => [1999 数一 6])[
试证：当 $x>0$ 时，$(x^2-1)ln x>=(x-1)^2$.
#ezexam.solution(show-number: false)[
*证法1* 令 $phi(x)=(x^2-1)ln x-(x-1)^2$，易知 $phi(1)=0$. 由于
$ phi'(x)&=2x ln x-x+2-frac(1,x), quad phi'(1)=0. \
phi''(x)&=2ln x+1+frac(1,x^2), quad phi''(1)=2>0. \
phi'''(x)&=frac(2(x^2-1),x^3). quad "（3分）" $
所以当 $0<x<1$ 时 $phi'''(x)<0$；当 $1<x<+infinity$ 时 $phi'''(x)>0$，从而推知当 $x in (0,+infinity)$ 时 $phi''(x)>0$. （4分）

由 $phi'(1)=0$ 推知当 $0<x<1$ 时 $phi'(x)<0$；当 $1<x<+infinity$ 时 $phi'(x)>0$. （5分）

再由 $phi(1)=0$ 推知当 $x>0$ 时 $(x^2-1)ln x>=(x-1)^2$. （6分）

*证法2* 令 $phi(x)=ln x-frac(x-1,x+1)$.
$ phi'(x)=frac(1,x)-frac(2,(x+1)^2)=frac(x^2+1,x(x+1)^2)>0 quad ("当" x>0). quad "（3分）" $
$phi(1)=0$，所以当 $0<x<1$ 时，$phi(x)<0$，当 $1<x<+infinity$ 时，$phi(x)>0$. （5分）

于是当 $x>0$ 时，
$ (x^2-1)phi(x)=(x^2-1)ln x-(x-1)^2>=0, $
即 $(x^2-1)ln x>=(x-1)^2$. （6分）

注：也可令 $phi(x)=(x+1)ln x-(x-1)$ 来处理.
]
]

#ezexam.question(label: n => [1999 数三 8])[
设函数 $f(x)$ 在区间 $[0,1]$ 上连续，在 $(0,1)$ 内可导，且 $f(0)=f(1)=0$，$f(frac(1,2))=1$. 试证：（1）存在 $eta in (frac(1,2),1)$ 使 $f(eta)=eta$；

（2）对任意实数 $lambda$，必存在 $xi in (0,eta)$ 使得 $f'(xi)-lambda[f(xi)-xi]=1$.
#ezexam.solution(show-number: false)[
（1）令 $Phi(x)=f(x)-x$，则 $Phi(x)$ 在 $[0,1]$ 上连续，且
$ Phi(1)=-1<0,quad Phi(frac(1,2))=frac(1,2)>0. $
由介值定理，存在 $eta in (frac(1,2),1)$，使 $Phi(eta)=f(eta)-eta=0$，即 $f(eta)=eta$. （3分）

（2）令
$ F(x)=e^(-lambda x)Phi(x)=e^(-lambda x)[f(x)-x]. quad "（4分）" $
则 $F(x)$ 在 $[0,eta]$ 上连续，在 $(0,eta)$ 内可导，且
$ F(0)=0,quad F(eta)=e^(-lambda eta)Phi(eta)=0. $
由罗尔定理，存在 $xi in (0,eta)$，使 $F'(xi)=0$， （6分）
即
$ e^(-lambda xi){f'(xi)-lambda[f(xi)-xi]-1}=0, $
从而
$ f'(xi)-lambda[f(xi)-xi]=1. quad "（7分）" $
]
]

#ezexam.question(label: n => [1999 数二 8])[
设函数 $f(x)$ 在闭区间 $[-1,1]$ 上具有三阶连续导数，且 $f(-1)=0,f(1)=1,f'(0)=0$，证明：在开区间 $(-1,1)$ 内至少存在一点 $xi$，使 $f'''(xi)=3$.
#ezexam.solution(show-number: false)[
由麦克劳林公式得
$ f(x)=f(0)+f'(0)x+frac(1,2!)f''(0)x^2+frac(1,3!)f'''(eta)x^3, $
其中 $eta$ 介于0与 $x$ 之间，$x in [-1,1]$. （1分）

分别令 $x=-1$ 和 $x=1$，并结合已知条件，得
$ 0=f(-1)=f(0)+frac(1,2)f''(0)-frac(1,6)f'''(eta_1), quad -1<eta_1<0, \
1=f(1)=f(0)+frac(1,2)f''(0)+frac(1,6)f'''(eta_2), quad 0<eta_2<1. quad "（4分）" $
两式相减，可得
$ f'''(eta_1)+f'''(eta_2)=6. quad "（5分）" $
由 $f'''(x)$ 的连续性，$f'''(x)$ 在闭区间 $[eta_1,eta_2]$ 上有最大值和最小值，设它们分别为 $M$ 和 $m$，则有
$ m<=frac(1,2)[f'''(eta_1)+f'''(eta_2)]<=M. quad "（6分）" $
再由连续函数的介值定理知，至少存在一点 $xi in [eta_1,eta_2]subset(-1,1)$，使
$ f'''(xi)=frac(1,2)[f'''(eta_1)+f'''(eta_2)]=3. quad "（8分）" $
]
]

#ezexam.question(label: n => [1999 数四 8])[
证明：当 $0<x<pi$ 时，有 $sin frac(x,2)>frac(x,pi)$.
#ezexam.solution(show-number: false)[
*证法1* 设 $f(x)=sin frac(x,2)-frac(x,pi)$，有 （1分）
$ f'(x)=frac(1,2)cos frac(x,2)-frac(1,pi), $
$ f''(x)=-frac(1,4)sin frac(x,2)<0 quad (0<x<pi), quad "（2分）" $
则函数 $f(x)$ 对应的曲线在 $(0,pi)$ 内向上凸. （3分）

由于
$ f(0)=f(pi)=0, quad "（5分）" $
可见，当 $0<x<pi$ 时，$f(x)>0$，即
$ sin frac(x,2)>frac(x,pi). quad "（6分）" $
*证法2* 为证所给不等式，只需证明
$ frac(sin frac(x,2),x)>frac(1,pi) quad (0<x<pi). $
令
$ f(x)=frac(sin frac(x,2),x)-frac(1,pi) quad (0<x<pi), quad "（1分）" $
则
$ f'(x)=frac(frac(x,2)cos frac(x,2)-sin frac(x,2),x^2)=frac(cos frac(x,2)(frac(x,2)-tan frac(x,2)),x^2). quad "（3分）" $
因为对于 $0<x<pi$，有 $cos frac(x,2)>0$，$tan frac(x,2)>frac(x,2)$，所以 $f'(x)<0$，从而 $f(x)$ 在 $(0,pi)$ 内是单调减函数. 因此，$f(x)>f(pi)=0$（$0<x<pi$），即
$ f(x)=frac(sin frac(x,2),x)-frac(1,pi)>0. quad "（6分）" $
于是，不等式得证.
]
]

#ezexam.question(label: n => [2000 数三 5])[
假设某企业在两个相互分割的市场上出售同一种产品，两个市场的需求函数分别是
$ p_1=18-2Q_1,quad p_2=12-Q_2, $
其中 $p_1$ 和 $p_2$ 分别表示该产品在两个市场的价格（单位：万元/吨），$Q_1$ 和 $Q_2$ 分别表示该产品在两个市场的销售量（即需求量，单位：吨），并且该企业生产这种产品的总成本函数是
$ C=2Q+5, $
其中 $Q$ 表示该产品在两个市场的销售总量，即 $Q=Q_1+Q_2$.

（1）如果该企业实行价格差别策略，试确定两个市场上该产品的销售量和价格，使该企业获得最大利润；

（2）如果该企业实行价格无差别策略，试确定两个市场上该产品的销售量及其统一的价格，使该企业的总利润最大化；并比较两种价格策略下的总利润大小.
#ezexam.solution(show-number: false)[
（1）根据题意，总利润函数为
$ L=R-C=p_1 Q_1+p_2 Q_2-(2Q+5)=-2Q_1^2-Q_2^2+16Q_1+10Q_2-5. quad "（1分）" $
令 $cases(L'_(Q_1)=-4Q_1+16=0,L'_(Q_2)=-2Q_2+10=0)$. 解得 $Q_1=4,Q_2=5$，则 $p_1=10$（万元/吨），$p_2=7$（万元/吨）. （2分）

因驻点 $(4,5)$ 唯一，且实际问题一定存在最大值，故最大值必在驻点处达到，最大利润为
$ L=-2times 4^2-5^2+16times 4+10times 5-5=52 "（万元）". quad "（3分）" $
（2）若实行价格无差别策略，则 $p_1=p_2$，于是有约束条件 $2Q_1-Q_2=6$. 构造拉格朗日函数
$ F(Q_1,Q_2,lambda)=-2Q_1^2-Q_2^2+16Q_1+10Q_2-5+lambda(2Q_1-Q_2-6), quad "（4分）" $
令 $cases(F'_(Q_1)=-4Q_1+16+2lambda=0,F'_(Q_2)=-2Q_2+10-lambda=0,F'_lambda=2Q_1-Q_2-6=0)$，

解得 $Q_1=5,Q_2=4,lambda=2$，则 $p_1=p_2=8$. （5分）

最大利润 $L=-2times 5^2-4^2+16times 5+10times 4-5=49$（万元）. 由上述结果可知，企业实行差别定价所得总利润要大于统一价格的总利润. （6分）
]
]

#ezexam.question(label: n => [2000 数二 2（2）])[
设函数 $f(x)$ 满足关系式 $f''(x)+[f'(x)]^2=x$，且 $f'(0)=0$，则（　）.
#choices[$f(0)$ 是 $f(x)$ 的极大值.][$f(0)$ 是 $f(x)$ 的极小值.][点 $(0,f(0))$ 是曲线 $y=f(x)$ 的拐点.][$f(0)$ 不是 $f(x)$ 的极值，点 $(0,f(0))$ 也不是曲线 $y=f(x)$ 的拐点.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2001 数三 2（1）、数四 2（1）])[
设 $f(x)$ 的导数在 $x=a$ 处连续，又 $lim_(x->a) f'(x)/(x-a)=-1$，则（　）.
#choices[$x=a$ 是 $f(x)$ 的极小值点.][$x=a$ 是 $f(x)$ 的极大值点.][$(a,f(a))$ 是曲线 $y=f(x)$ 的拐点.][$x=a$ 不是 $f(x)$ 的极值点，$(a,f(a))$ 也不是曲线 $y=f(x)$ 的拐点.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2001 数二 2（3）])[
曲线 $y=(x-1)^2(x-3)^2$ 的拐点个数为（　）.
#choices[0.][1.][2.][3.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2001 数二 2（4）])[
已知函数 $f(x)$ 在区间 $(1-delta,1+delta)$ 内具有二阶导数，$f'(x)$ 严格单调减少，且 $f(1)=f'(1)=1$，则（　）.
#choices[在 $(1-delta,1)$ 和 $(1,1+delta)$ 内均有 $f(x)<x$.][在 $(1-delta,1)$ 和 $(1,1+delta)$ 内均有 $f(x)>x$.][在 $(1-delta,1)$ 内，$f(x)<x$，在 $(1,1+delta)$ 内，$f(x)>x$.][在 $(1-delta,1)$ 内，$f(x)>x$，在 $(1,1+delta)$ 内，$f(x)<x$.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2001 数四 6])[
某商品进价为 $a$（元/件），根据以往经验，当销售价为 $b$（元/件）时，销售量为 $c$ 件（$a,b,c$ 均为正常数，且 $b>=4/3 a$），市场调查表明，销售价每下降10%，销售量可增加40%. 现决定一次性降价. 试问，当销售价定为多少时，可获得最大利润？并求出最大利润.
#ezexam.solution(show-number: false)[
*解* 设 $p$ 表示降价后的销售价，$x$ 为增加的销售量，$L(x)$ 为总利润，那么
$ x/(b-p)=(0.4c)/(0.1b), $
则 $p=b-b/(4c)x$，从而 $L(x)=(b-b/(4c)x-a)(c+x)$. 对 $x$ 求导，得 $L'(x)=-b/(2c)x+3/4 b-a$. 令 $L'(x)=0$，得唯一驻点 $x_0=((3b-4a)c)/(2b)$. 由问题的实际意义或 $L''(x_0)=-b/(2c)<0$ 可知，$x_0$ 为极大值点，也是最大值点，故定价为
$ p=b-(3/8 b-1/2 a)=5/8 b+1/2 a #text[（元）] $
时，得最大利润
$ L(x_0)=c/(16b)(5b-4a)^2 #text[（元）]. $
]
]

#ezexam.question(label: n => [2002 数二 9])[
设 $0<a<b$，证明不等式
$ (2a)/(a^2+b^2)<(ln b-ln a)/(b-a)<1/sqrt(a b). $
#ezexam.solution(show-number: false)[
*证* 先证右边不等式. 设 $phi(x)=ln x-ln a-(x-a)/sqrt(a x) (x>a>0)$，因为
$ phi'(x)=1/x-1/sqrt(a)(1/(2sqrt(x))+a/(2x sqrt(x)))=-(sqrt(x)-sqrt(a))^2/(2x sqrt(a x))<0, $
故当 $x>a$ 时 $phi(x)$ 单调减少，又 $phi(a)=0$，所以，当 $x>a$ 时 $phi(x)<phi(a)=0$，即 $ln x-ln a<(x-a)/sqrt(a x)$. 从而当 $b>a>0$ 时，$ln b-ln a<(b-a)/sqrt(a b)$，即
$ (ln b-ln a)/(b-a)<1/sqrt(a b). $
再证左边不等式.

*证法1* 设函数 $f(x)=ln x (x>a>0)$，由拉格朗日中值定理知，至少存在点 $xi in (a,b)$，使
$ (ln b-ln a)/(b-a)=lr((ln x)'|)_(x=xi)=1/xi, $
由于 $0<a<xi<b$，故 $1/xi>1/b>(2a)/(a^2+b^2)$，从而
$ (ln b-ln a)/(b-a)>(2a)/(a^2+b^2). $
*证法2* 设 $f(x)=(x^2+a^2)(ln x-ln a)-2a(x-a) (x>a>0)$，因为
$ f'(x)=2x(ln x-ln a)+(x^2+a^2)1/x-2a=2x(ln x-ln a)+(x-a)^2/x>0, $
故当 $x>a$ 时 $f(x)$ 单调增加，又 $f(a)=0$，所以当 $x>a$ 时，$f(x)>f(a)=0$，即 $(x^2+a^2)(ln x-ln a)-2a(x-a)>0$. 从而当 $b>a>0$ 时，有 $(a^2+b^2)(ln b-ln a)-2a(b-a)>0$，即
$ (2a)/(a^2+b^2)<(ln b-ln a)/(b-a). $
]
]

#ezexam.question(label: n => [2002 数四 7])[
设某商品需求量 $Q$ 是价格 $p$ 的单调减少函数：$Q=Q(p)$，其需求弹性 $eta=(2p^2)/(192-p^2)>0$.

（1）设 $R$ 为总收益函数，证明 $(dif R)/(dif p)=Q(1-eta)$.

（2）求 $p=6$ 时，总收益对价格的弹性，并说明其经济意义.
#ezexam.solution(show-number: false)[
*解* （1）$R(p)=p Q(p)$. 上式两边对 $p$ 求导数，得
$ (dif R)/(dif p)=Q+p(dif Q)/(dif p)=Q(1+p/Q (dif Q)/(dif p))=Q(1-eta). $
（2）
$ (E R)/(E p)=p/R (dif R)/(dif p)=p/(p Q)Q(1-eta)=1-eta=1-(2p^2)/(192-p^2)=(192-3p^2)/(192-p^2). \
lr((E R)/(E p)|)_(p=6)=(192-3times 6^2)/(192-6^2)=7/13 approx 0.54. $
经济意义：当 $p=6$ 时，若价格上涨1%，则总收益将增加0.54%.
]
]

#ezexam.question(label: n => [2003 数一 2（1）、数二 2（4）])[
设函数 $f(x)$ 在 $(-infinity,+infinity)$ 内连续，其导函数的图形如图所示，则 $f(x)$ 有（　）.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 set-style(stroke:.7pt)
 line((-2.3,0),(2.4,0),mark:(end:">"));line((0,-2),(0,2.3),mark:(end:">"))
 content((2.4,0),$x$,anchor:"north");content((0,2.3),$y$,anchor:"east");content((0,0),$O$,anchor:"north-east")
 line(..range(0,81).map(i=>{let x=-2.1+2.02*i/80;(x,.75*(x + 1)*(x + 1) - .55 - .17/x)}))
 line(..range(0,81).map(i=>{let x=.08+2.02*i/80;(x,.95*calc.ln(x/.55))}))
})
#choices[一个极小值点和两个极大值点.][两个极小值点和一个极大值点.][两个极小值点和两个极大值点.][三个极小值点和一个极大值点.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2003 数三 8])[
设函数 $f(x)$ 在 $[0,3]$ 上连续，在 $(0,3)$ 内可导，且 $f(0)+f(1)+f(2)=3,f(3)=1$. 试证必存在 $xi in (0,3)$，使 $f'(xi)=0$.
#ezexam.solution(show-number: false)[
证 因为 $f(x)$ 在 $[0,3]$ 上连续，所以 $f(x)$ 在 $[0,2]$ 上连续，且在 $[0,2]$ 上必有最大值 $M$ 和最小值 $m$，于是
$ m<=f(0)<=M, quad m<=f(1)<=M, quad m<=f(2)<=M. $
故
$ m<=(f(0)+f(1)+f(2))/3<=M. $
由介值定理知，至少存在一点 $c in [0,2]$，使
$ f(c)=(f(0)+f(1)+f(2))/3=1. $
因为 $f(c)=1=f(3)$，且 $f(x)$ 在 $[c,3]$ 上连续，在 $(c,3)$ 内可导，所以由罗尔定理知，必存在 $xi in (c,3) subset (0,3)$，使 $f'(xi)=0$.
]
]

#ezexam.question(label: n => [2003 数二 7])[
讨论曲线 $y=4 ln x+k$ 与曲线 $y=4x+ln^4 x$ 交点的个数，其中 $k$ 为常数.
#ezexam.solution(show-number: false)[
解 问题等价于讨论方程 $ln^4 x-4 ln x+4x-k=0$ 有几个不同实根. 设 $phi(x)=ln^4 x-4 ln x+4x-k$，则
$ phi'(x)=4(ln^3 x-1+x)/x. $
不难看出，$x=1$ 是 $phi(x)$ 的驻点. 当 $0<x<1$ 时，$phi'(x)<0$，即 $phi(x)$ 单调减少；当 $x>1$ 时，$phi'(x)>0$，即 $phi(x)$ 单调增加，故 $phi(1)=4-k$ 为函数 $phi(x)$ 的最小值. 当 $k<4$，即 $4-k>0$ 时，$phi(x)=0$ 无实根，即两条曲线无交点. 当 $k=4$，即 $4-k=0$ 时，$phi(x)=0$ 有唯一实根，即两条曲线只有一个交点. 当 $k>4$，即 $4-k<0$ 时，由于
$ lim_(x->0^+) phi(x)=lim_(x->0^+) [ln x(ln^3 x-4)+4x-k]=+infinity; $
$ lim_(x->+infinity) phi(x)=lim_(x->+infinity) [ln x(ln^3 x-4)+4x-k]=+infinity, $
故 $phi(x)=0$ 有两个实根，分别位于 $(0,1)$ 与 $(1,+infinity)$ 内，即两条曲线有两个交点.
]
]

#ezexam.question(label: n => [2004 数一 15、数二 19])[
设 $e<a<b<e^2$，证明 $ln^2 b-ln^2 a>4/e^2 (b-a)$.
#ezexam.solution(show-number: false)[
证法1　设 $phi(x)=ln^2 x-4/e^2 x$，则
$ phi'(x)=2 (ln x)/x-4/e^2, quad phi''(x)=2 (1-ln x)/x^2, $
所以当 $x>e$ 时，$phi''(x)<0$，故 $phi'(x)$ 单调减少，从而当 $e<x<e^2$ 时，
$ phi'(x)>phi'(e^2)=4/e^2-4/e^2=0, $
即当 $e<x<e^2$ 时，$phi(x)$ 单调增加. 因此当 $e<a<b<e^2$ 时，$phi(b)>phi(a)$，即
$ ln^2 b-4/e^2 b>ln^2 a-4/e^2 a, $
故 $ln^2 b-ln^2 a>4/e^2(b-a)$. 证法2　对函数 $ln^2 x$ 在 $[a,b]$ 上应用拉格朗日中值定理，得
$ ln^2 b-ln^2 a=(2ln xi)/xi (b-a),quad a<xi<b. $
设 $phi(t)=(ln t)/t$，则 $phi'(t)=(1-ln t)/t^2$. 当 $t>e$ 时，$phi'(t)<0$，所以 $phi(t)$ 单调减少，从而 $phi(xi)>phi(e^2)$，即
$ (ln xi)/xi>(ln e^2)/e^2=2/e^2, $
故 $ln^2 b-ln^2 a>4/e^2(b-a)$.
]
]

#ezexam.question(label: n => [2004 数二 8、数三 9、数四 9])[
设 $f(x)=|x(1-x)|$，则
#choices([$x=0$ 是 $f(x)$ 的极值点，但 $(0,0)$ 不是曲线 $y=f(x)$ 的拐点.],[$x=0$ 不是 $f(x)$ 的极值点，但 $(0,0)$ 是曲线 $y=f(x)$ 的拐点.],[$x=0$ 是 $f(x)$ 的极值点，且 $(0,0)$ 是曲线 $y=f(x)$ 的拐点.],[$x=0$ 不是 $f(x)$ 的极值点，$(0,0)$ 也不是曲线 $y=f(x)$ 的拐点.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2004 数三 18、数四 18])[
设某商品的需求函数为 $Q=100-5P$，其中价格 $P in (0,20)$，$Q$ 为需求量.

（Ⅰ）求需求量对价格的弹性 $E_d (E_d>0)$；

（Ⅱ）推导 $(dif R)/(dif P)=Q(1-E_d)$（其中 $R$ 为收益），并用弹性 $E_d$ 说明价格在何范围内变化时，降低价格反而使收益增加.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$E_d=|P/Q Q'|=P/(20-P)$.

（Ⅱ）由 $R=P Q$，得
$ (dif R)/(dif P)=Q+P Q'=Q(1+P/Q Q')=Q(1-E_d). $
又由 $E_d=P/(20-P)=1$，得 $P=10$. 当 $10<P<20$ 时，$E_d>1$，于是 $(dif R)/(dif P)<0$，故当 $10<P<20$ 时，降低价格反而使收益增加.
]
]

#ezexam.question(label: n => [2004 数四 19])[
设 $F(x)=cases(e^(2x) & x<=0,e^(-2x) & x>0)$，$S$ 表示夹在 $x$ 轴与曲线 $y=F(x)$ 之间的面积. 对任何 $t>0$，$S_1(t)$ 表示矩形 $-t<=x<=t,0<=y<=F(t)$ 的面积. 求：

（Ⅰ）$S(t)=S-S_1(t)$ 的表达式；

（Ⅱ）$S(t)$ 的最小值.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$S=2integral_0^(+infinity)e^(-2x)dif x=-e^(-2x)|_0^(+infinity)=1$，$S_1(t)=2t e^(-2t)$，因此 $S(t)=1-2t e^(-2t),t in (0,+infinity)$.

（Ⅱ）由于 $S'(t)=-2(1-2t)e^(-2t)$，故 $S(t)$ 的唯一驻点为 $t=1/2$. 又 $S''(t)=8(1-t)e^(-2t),S''(1/2)=4/e>0$，所以 $S(1/2)=1-1/e$ 为极小值，它也是最小值.
]
]

#ezexam.question(label: n => [2005 数一 18、数二 19])[
已知函数 $f(x)$ 在 $[0,1]$ 上连续，在 $(0,1)$ 内可导，且 $f(0)=0,f(1)=1$. 证明：

（Ⅰ）存在 $xi in (0,1)$，使得 $f(xi)=1-xi$；

（Ⅱ）存在两个不同的点 $eta,zeta in (0,1)$，使得 $f'(eta)f'(zeta)=1$.
#ezexam.solution(show-number: false)[
证　（Ⅰ）令 $g(x)=f(x)+x-1$，则 $g(x)$ 在 $[0,1]$ 上连续，且 $g(0)=-1<0,g(1)=1>0$，所以存在 $xi in (0,1)$，使得 $g(xi)=f(xi)+xi-1=0$，即 $f(xi)=1-xi$.

（Ⅱ）根据拉格朗日中值定理，存在 $eta in (0,xi),zeta in (xi,1)$，使得
$ f'(eta)=(f(xi)-f(0))/xi=(1-xi)/xi, \
f'(zeta)=(f(1)-f(xi))/(1-xi)=(1-(1-xi))/(1-xi)=xi/(1-xi), $
从而 $f'(eta)f'(zeta)=(1-xi)/xi dot xi/(1-xi)=1$.
]
]

#ezexam.question(label: n => [2005 数三 10、数四 10])[
设 $f(x)=x sin x+cos x$，下列命题中正确的是
#choices([$f(0)$ 是极大值，$f(pi/2)$ 是极小值.],[$f(0)$ 是极小值，$f(pi/2)$ 是极大值.],[$f(0)$ 是极大值，$f(pi/2)$ 也是极大值.],[$f(0)$ 是极小值，$f(pi/2)$ 也是极小值.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2005 数四 18])[
求 $f(x,y)=x^2-y^2+2$ 在椭圆域 $D={(x,y)|x^2+y^2/4<=1}$ 上的最大值和最小值.
#ezexam.solution(show-number: false)[
解法1　由
$ cases(f'_x(x,y)=2x=0,f'_y(x,y)=-2y=0), $
可求得 $f(x,y)=x^2-y^2+2$ 在区域 $x^2+y^2/4<1$ 内的唯一驻点 $(0,0)$. 在椭圆 $x^2+y^2/4=1$ 上，
$ f(x,y)=x^2-(4-4x^2)+2=5x^2-2,quad -1<=x<=1, $
求得椭圆域 $D$ 上可能的最值 $f(plus.minus 1,0)=3,f(0,plus.minus 2)=-2$. 又由于 $f(0,0)=2$，因此 $f(x,y)$ 在椭圆域 $D$ 上的最大值为3，最小值为 $-2$. 解法2　由
$ cases(f'_x(x,y)=2x=0,f'_y(x,y)=-2y=0), $
可求得 $f(x,y)=x^2-y^2+2$ 在区域 $x^2+y^2/4<1$ 内的唯一驻点 $(0,0)$. 又由于
$ A=f''_(x x)(0,0)=2,B=f''_(x y)(0,0)=0, $
$ C=f''_(y y)(0,0)=-2,B^2-A C=4>0, $
因此 $(0,0)$ 不是极值点，$f(x,y)$ 在 $D$ 上的最大值与最小值在椭圆 $x^2+y^2/4=1$ 上取得. 在椭圆 $x^2+y^2/4=1$ 上，
$ f(x,y)=x^2-(4-4x^2)+2=5x^2-2,quad -1<=x<=1. $
记 $g(x)=5x^2-2 (-1<=x<=1)$，其最大值为 $g(plus.minus 1)=3$，最小值为 $g(0)=-2$. 因此 $f(x,y)$ 在椭圆域 $D$ 上的最大值为3，最小值为 $-2$. 解法3　在区域 $x^2+y^2/4<1$ 内同解法2. 在椭圆 $x^2+y^2/4=1$ 上，用拉格朗日乘数法求最大值与最小值. 设 $L=x^2-y^2+2+lambda(x^2+y^2/4-1)$，由
$ cases(L'_x=2x+2lambda x=0,L'_y=-2y+lambda/2 y=0,L'_lambda=x^2+y^2/4-1=0), $
求得4个可能的极值点 $M_1(0,2),M_2(0,-2),M_3(1,0)$ 和 $M_4(-1,0)$. 又 $f(M_1)=-2,f(M_2)=-2,f(M_3)=3,f(M_4)=3$，得 $f(x,y)$ 在 $D$ 上的最大值为3，最小值为 $-2$.
]
]

#ezexam.question(label: n => [2006 数二 19、数三 17、数四 17])[
证明：当 $0<a<b<pi$ 时，$b sin b+2cos b+pi b>a sin a+2cos a+pi a$.
#ezexam.solution(show-number: false)[
证法1　设 $f(x)=x sin x+2cos x+pi x,x in [0,pi]$，则
$ f'(x)=sin x+x cos x-2sin x+pi=x cos x-sin x+pi, $
$ f''(x)=cos x-x sin x-cos x=-x sin x<0,quad x in (0,pi), $
故 $f'(x)$ 在 $[0,pi]$ 上单调减少，从而 $f'(x)>f'(pi)=0,x in (0,pi)$，因此 $f(x)$ 在 $[0,pi]$ 上单调增加. 当 $0<a<b<pi$ 时，$f(b)>f(a)$，即 $b sin b+2cos b+pi b>a sin a+2cos a+pi a$. 证法2　设 $phi(x)=x sin x+2cos x,x in [0,pi]$. 在 $[a,b]$ 上应用拉格朗日中值定理，有 $phi(b)-phi(a)=phi'(xi)(b-a),xi in (a,b) subset (0,pi)$，即
$ b sin b+2cos b-a sin a-2cos a=(xi cos xi-sin xi)(b-a). $
设 $g(x)=x cos x-sin x,x in [0,pi]$，则
$ g'(x)=cos x-x sin x-cos x=-x sin x<0,quad x in (0,pi), $
因此 $g(x)$ 在 $[0,pi]$ 上单调减少，故 $xi cos xi-sin xi>g(pi)=-pi$，于是
$ b sin b+2cos b-a sin a-2cos a>-pi(b-a), $
移项得 $b sin b+2cos b+pi b>a sin a+2cos a+pi a$.
]
]

#ezexam.question(label: n => [2007 数一 17])[
求函数 $f(x,y)=x^2+2y^2-x^2 y^2$ 在区域 $D={(x,y)|x^2+y^2<=4,y>=0}$ 上的最大值和最小值.
#ezexam.solution(show-number: false)[
解法1　由
$ cases(f'_x=2x-2x y^2=0,f'_y=4y-2x^2 y=0), $
得 $D$ 内驻点为 $(plus.minus sqrt(2),1)$，$f(plus.minus sqrt(2),1)=2$. 在边界 $L_1:y=0 (-2<=x<=2)$ 上，记 $g(x)=f(x,0)=x^2$，显见在 $L_1$ 上 $f(x,y)$ 的最大值为4，最小值为0. 在边界 $L_2:x^2+y^2=4 (y>=0)$ 上，记
$ h(x)=f(x,sqrt(4-x^2))=x^4-5x^2+8,quad -2<=x<=2, $
由 $h'(x)=4x^3-10x=0$ 得驻点
$ x_1=0,x_2=-sqrt(5/2),x_3=sqrt(5/2), $
$ h(0)=f(0,2)=8,quad h(plus.minus sqrt(5/2))=f(plus.minus sqrt(5/2),sqrt(3/2))=7/4. $
综上，$f(x,y)$ 在 $D$ 上的最大值为8，最小值为0. 解法2　在 $D$ 内与边界 $L_1$ 上同解法1. 在边界 $L_2:x^2+y^2=4 (y>=0)$ 上，构造函数
$ F(x,y,lambda)=x^2+2y^2-x^2 y^2+lambda(x^2+y^2-4), $
令
$ cases(F'_x=2x-2x y^2+2lambda x=0,F'_y=4y-2x^2 y+2lambda y=0,F'_lambda=x^2+y^2-4=0), $
解得
$ cases(x=plus.minus sqrt(5/2),y=sqrt(3/2)),quad cases(x=0,y=2), $
$ f(plus.minus sqrt(5/2),sqrt(3/2))=7/4,quad f(0,2)=8. $
综上，$f(x,y)$ 在 $D$ 上的最大值为8，最小值为0.
]
]

#ezexam.question(label: n => [2007 数一 19、数二 21])[
设函数 $f(x),g(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内具有二阶导数且存在相等的最大值，$f(a)=g(a),f(b)=g(b)$，证明：存在 $xi in (a,b)$，使得 $f''(xi)=g''(xi)$.
#ezexam.solution(show-number: false)[
证　令 $h(x)=f(x)-g(x)$，则 $h(a)=h(b)=0$. 设 $f(x),g(x)$ 在 $(a,b)$ 内的最大值 $M$ 分别在 $alpha in (a,b),beta in (a,b)$ 取得. 当 $alpha=beta$ 时，取 $eta=alpha$，则 $h(eta)=0$. 当 $alpha!=beta$ 时，
$ h(alpha)=f(alpha)-g(alpha)=M-g(alpha)>=0, $
$ h(beta)=f(beta)-g(beta)=f(beta)-M<=0, $
由介值定理，存在介于 $alpha$ 与 $beta$ 之间的点 $eta$，使得 $h(eta)=0$. 综上，存在 $eta in (a,b)$，使得 $h(eta)=0$. 因此由罗尔定理可知，存在 $xi_1 in (a,eta),xi_2 in (eta,b)$，使得 $h'(xi_1)=h'(xi_2)=0$，再由罗尔定理可知，存在 $xi in (xi_1,xi_2) subset (a,b)$，使得 $h''(xi)=0$，即 $f''(xi)=g''(xi)$.
]
]

#ezexam.question(label: n => [2007 数三 5、数四 5])[
设某商品的需求函数为 $Q=160-2p$，其中 $Q,p$ 分别表示需求量和价格. 如果该商品需求弹性的绝对值等于1，则商品的价格是
#choices[10.][20.][30.][40.]
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2007 数三 17、数四 17])[
设函数 $y=y(x)$ 由方程 $y ln y-x+y=0$ 确定，试判断曲线 $y=y(x)$ 在点 $(1,1)$ 附近的凹凸性.
#ezexam.solution(show-number: false)[
解　在 $y ln y-x+y=0$ 两边对 $x$ 求导得
$ y'ln y+y'-1+y'=0, $
于是 $y'=1/(2+ln y)$. 两边对 $x$ 再求导得
$ y''=-(y'/y)/(2+ln y)^2, $
将 $y'$ 代入得 $y''=-1/(y(2+ln y)^3)$. 将 $x=1,y=1$ 代入得 $y''(1)=-1/8$. 由于二阶导函数 $y''$ 在 $x=1$ 的附近是连续函数，所以由 $y''(1)=-1/8$，可知在 $x=1$ 的附近 $y''<0$，故曲线 $y=y(x)$ 在点 $(1,1)$ 附近是凸的.
]
]

#ezexam.question(label: n => [2007 数三 19、数四 19])[
设函数 $f(x),g(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内二阶可导且存在相等的最大值，又 $f(a)=g(a),f(b)=g(b)$. 证明：

（Ⅰ）存在 $eta in (a,b)$，使得 $f(eta)=g(eta)$；

（Ⅱ）存在 $xi in (a,b)$，使得 $f''(xi)=g''(xi)$.
#ezexam.solution(show-number: false)[
证　（Ⅰ）设 $f(x),g(x)$ 在 $(a,b)$ 内的最大值为 $M$，则存在 $alpha in (a,b),beta in (a,b)$（不妨设 $alpha<=beta$），使 $f(alpha)=M=g(beta)$. 当 $alpha=beta$ 时，取 $eta=alpha=beta in (a,b)$，有 $f(eta)=g(eta)$；

当 $alpha<beta$ 时，令 $h(x)=f(x)-g(x)$，则
$ h(alpha)=f(alpha)-g(alpha)=M-g(alpha)>=0, $
$ h(beta)=f(beta)-g(beta)=f(beta)-M<=0, $
则由介值定理，在 $eta in [alpha,beta] subset (a,b)$，使得 $h(eta)=0$，即 $f(eta)=g(eta)$.

（Ⅱ）因为
$ h(a)=f(a)-g(a)=0,h(eta)=0,h(b)=f(b)-g(b)=0, $
则由罗尔定理，在 $xi_1 in (a,eta),xi_2 in (eta,b)$，使得 $h'(xi_1)=h'(xi_2)=0$. 再由罗尔定理知，存在 $xi in (xi_1,xi_2) subset (a,b)$，使得 $h''(xi)=0$，即 $f''(xi)=g''(xi)$.
]
]

#ezexam.question(label: n => [2008 数二 12])[
曲线 $y=(x-5)x^(2/3)$ 的拐点坐标为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(-1,-6)$.
]
]

#ezexam.question(label: n => [2008 数二 21、数四 17])[
求函数 $u=x^2+y^2+z^2$ 在约束条件 $z=x^2+y^2$ 和 $x+y+z=4$ 下的最大值与最小值.
#ezexam.solution(show-number: false)[
解　作拉格朗日函数
$ F(x,y,z,lambda,mu)=x^2+y^2+z^2+lambda(x^2+y^2-z)+mu(x+y+z-4), $
令
$ cases(F'_x=2x+2lambda x+mu=0,F'_y=2y+2lambda y+mu=0,F'_z=2z-lambda+mu=0,F'_lambda=x^2+y^2-z=0,F'_mu=x+y+z-4=0), $
解此方程组，得 $(x_1,y_1,z_1)=(1,1,2)$，$(x_2,y_2,z_2)=(-2,-2,8)$，故所求的最大值为72，最小值为6.
]
]

#ezexam.question(label: n => [2009 数三 12])[
设某产品的需求函数为 $Q=Q(p)$，其对价格 $p$ 的弹性 $epsilon_p=0.2$，则当需求量为10000件时，价格增加1元会使产品收益增加 #fillin(len: 4em)[] 元.
#ezexam.solution(show-number: false)[
8000.
]
]

#ezexam.question(label: n => [2009 数二 13])[
函数 $y=x^(2x)$ 在区间 $(0,1]$ 上的最小值为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$e^(-2/e)$.
]
]

#ezexam.question(label: n => [2010 数三 3])[
设函数 $f(x),g(x)$ 具有二阶导数，且 $g''(x)<0$. 若 $g(x_0)=a$ 是 $g(x)$ 的极值，则 $f(g(x))$ 在 $x_0$ 取极大值的一个充分条件是
#choices([$f'(a)<0$.],[$f'(a)>0$.],[$f''(a)<0$.],[$f''(a)>0$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2010 数三 11])[
设某商品的收益函数为 $R(p)$，收益弹性为 $1+p^3$，其中 $p$ 为价格，且 $R(1)=1$，则 $R(p)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$p e^(1/3(p^3-1))$.
]
]

#ezexam.question(label: n => [2010 数三 12])[
若曲线 $y=x^3+a x^2+b x+1$ 有拐点 $(-1,0)$，则 $b=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
3.
]
]

#ezexam.question(label: n => [2010 数三 17])[
求函数 $u=x y+2y z$ 在约束条件 $x^2+y^2+z^2=10$ 下的最大值和最小值.
#ezexam.solution(show-number: false)[
解　设 $F(x,y,z,lambda)=x y+2y z+lambda(x^2+y^2+z^2-10)$. 令
$ cases(F'_x=y+2lambda x=0,F'_y=x+2z+2lambda y=0,F'_z=2y+2lambda z=0,F'_lambda=x^2+y^2+z^2-10=0), $
得可能的最值点
$ A(1,sqrt(5),2),quad B(-1,sqrt(5),-2), $
$ C(1,-sqrt(5),2),quad D(-1,-sqrt(5),-2), $
$ E(2sqrt(2),0,-sqrt(2)),quad F(-2sqrt(2),0,sqrt(2)). $
因为在 $A,D$ 两点处 $u=5sqrt(5)$；在 $B,C$ 两点处 $u=-5sqrt(5)$；在 $E,F$ 两点处 $u=0$. 所以 $u_(max)=5sqrt(5),u_(min)=-5sqrt(5)$.
]
]

#ezexam.question(label: n => [2010 数二 13])[
已知一个长方形的长 $l$ 以2 cm/s的速率增加，宽 $w$ 以3 cm/s的速率增加，则当 $l=12$ cm，$w=5$ cm时，它的对角线增加的速率为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
3 cm/s.
]
]

#ezexam.question(label: n => [2010 数二 21])[
设函数 $f(x)$ 在闭区间 $[0,1]$ 上连续，在开区间 $(0,1)$ 内可导，且 $f(0)=0,f(1)=1/3$. 证明：存在 $xi in(0,1/2),eta in(1/2,1)$，使得 $f'(xi)+f'(eta)=xi^2+eta^2$.
#ezexam.solution(show-number: false)[
证　设函数 $F(x)=f(x)-1/3 x^3$，由题意知 $F(0)=0,F(1)=0$. 在 $[0,1/2]$ 和 $[1/2,1]$ 上分别应用拉格朗日中值定理，有
$ F(1/2)-F(0)=F'(xi)(1/2-0)=1/2[f'(xi)-xi^2],quad xi in(0,1/2), $
$ F(1)-F(1/2)=F'(eta)(1-1/2)=1/2[f'(eta)-eta^2],quad eta in(1/2,1). $
二式相加，得 $F(1)-F(0)=1/2[f'(xi)-xi^2]+1/2[f'(eta)-eta^2]=0$，即 $f'(xi)+f'(eta)=xi^2+eta^2$.
]
]

#ezexam.question(label: n => [2011 数一 1])[
曲线 $y=(x-1)(x-2)^2(x-3)^3(x-4)^4$ 的拐点是
#choices([$(1,0)$.],[$(2,0)$.],[$(3,0)$.],[$(4,0)$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2011 数一 3])[
设函数 $f(x)$ 具有二阶连续导数，且 $f(x)>0,f'(0)=0$，则函数 $z=f(x)ln f(y)$ 在点 $(0,0)$ 处取得极小值的一个充分条件是
#choices([$f(0)>1,f''(0)>0$.],[$f(0)>1,f''(0)<0$.],[$f(0)<1,f''(0)>0$.],[$f(0)<1,f''(0)<0$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2011 数一 17])[
求方程 $k arctan x-x=0$ 不同实根的个数，其中 $k$ 为参数.
#ezexam.solution(show-number: false)[
解　令 $f(x)=k arctan x-x$，则 $f(x)$ 是 $(-infinity,+infinity)$ 内的奇函数，且
$ f(0)=0,quad f'(x)=(k-1-x^2)/(1+x^2). $
当 $k-1<=0$ 即 $k<=1$ 时，$f'(x)<0(x!=0)$，$f(x)$ 在 $(-infinity,+infinity)$ 内单调减少，方程 $f(x)=0$ 只有一个实根 $x=0$. 当 $k-1>0$ 即 $k>1$ 时，在区间 $(0,sqrt(k-1))$ 内 $f'(x)>0$，$f(x)$ 单调增加；在区间 $(sqrt(k-1),+infinity)$ 内 $f'(x)<0$，$f(x)$ 单调减少，所以 $f(sqrt(k-1))$ 是 $f(x)$ 在 $(0,+infinity)$ 内的最大值. 由于 $f(0)=0$，所以 $f(sqrt(k-1))>0$. 又因 $lim_(x->+infinity)f(x)=lim_(x->+infinity)x((k arctan x)/x-1)=-infinity$，所以存在 $xi in (sqrt(k-1),+infinity)$，使得 $f(xi)=0$. 由 $f(x)$ 是奇函数及其单调性可知：当 $k>1$ 时，方程 $f(x)=0$ 有且仅有3个不同实根 $x=-xi,x=0,x=xi$.
]
]

#ezexam.question(label: n => [2011 数一 18、数二 19])[
（Ⅰ）证明：对任意的正整数 $n$，都有 $1/(n+1)<ln(1+1/n)<1/n$ 成立.
（Ⅱ）设 $a_n=1+1/2+dots+1/n-ln n(n=1,2,dots)$，证明数列 ${a_n}$ 收敛.
#ezexam.solution(show-number: false)[
证　（Ⅰ）根据拉格朗日中值定理，存在 $xi in (n,n+1)$，使得
$ ln(1+1/n)=ln(n+1)-ln n=1/xi, $
所以
$ 1/(n+1)<ln(1+1/n)=1/xi<1/n. $
（Ⅱ）当 $n>=1$ 时，由（Ⅰ）知
$ a_(n+1)-a_n=1/(n+1)-ln(1+1/n)<0, $
且
$ a_n=1+1/2+dots+1/n-ln n $
$ >ln(1+1)+ln(1+1/2)+dots+ln(1+1/n)-ln n $
$ =ln(1+n)-ln n>0, $
所以数列 ${a_n}$ 单调减少且有下界，故 ${a_n}$ 收敛.
]
]

#ezexam.question(label: n => [2011 数三 18])[
证明方程 $4arctan x-x+(4pi)/3-sqrt(3)=0$ 恰有两个实根.
#ezexam.solution(show-number: false)[
证　设 $f(x)=4arctan x-x+(4pi)/3-sqrt(3)$，则
$ f'(x)=4/(1+x^2)-1=((sqrt(3)-x)(sqrt(3)+x))/(1+x^2). $
令 $f'(x)=0$，解得驻点 $x_1=-sqrt(3),x_2=sqrt(3)$. 由单调性判别法知：$f(x)$ 在 $(-infinity,-sqrt(3)]$ 上单调减少，在 $[-sqrt(3),sqrt(3)]$ 上单调增加，在 $[sqrt(3),+infinity)$ 上单调减少. 因为 $f(-sqrt(3))=0$，且由上述单调性可知 $f(-sqrt(3))$ 是 $f(x)$ 在 $(-infinity,sqrt(3)]$ 上的最小值，所以 $x=-sqrt(3)$ 是函数 $f(x)$ 在 $(-infinity,sqrt(3)]$ 上唯一的零点. 又因为 $f(sqrt(3))=2((4pi)/3-sqrt(3))>0$，且 $lim_(x->+infinity)f(x)=-infinity$，所以由连续函数的介值定理知 $f(x)$ 在 $(sqrt(3),+infinity)$ 内存在零点，且由 $f(x)$ 的单调性知零点唯一. 综上可知，$f(x)$ 在 $(-infinity,+infinity)$ 内恰有两个零点，即原方程恰有两个实根.
]
]

#ezexam.question(label: n => [2011 数二 5])[
设函数 $f(x),g(x)$ 均有二阶连续导数，满足 $f(0)>0,g(0)<0$，且 $f'(0)=g'(0)=0$，则函数 $z=f(x)g(y)$ 在点 $(0,0)$ 处取得极小值的一个充分条件是
#choices([$f''(0)<0,g''(0)>0$.],[$f''(0)<0,g''(0)<0$.],[$f''(0)>0,g''(0)>0$.],[$f''(0)>0,g''(0)<0$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2011 数二 16])[
设函数 $y=y(x)$ 由参数方程
$ cases(x=1/3 t^3+t+1/3,y=1/3 t^3-t+1/3) $
确定，求 $y=y(x)$ 的极值和曲线 $y=y(x)$ 的凹凸区间及拐点.
#ezexam.solution(show-number: false)[
解　令 $ (dif y)/(dif x)=(t^2-1)/(t^2+1)=0 $，得 $t=plus.minus 1$. 当 $t=1$ 时，$x=5/3$；当 $t=-1$ 时，$x=-1$. 令
$ (dif^2 y)/(dif x^2)=((4t)/(t^2+1)^2)/(t^2+1)=(4t)/(t^2+1)^3=0, $
得 $t=0$，即 $x=1/3$. 列表如下：
#table(columns:8,[$t$],[$(-infinity,-1)$],[−1],[$(-1,0)$],[0],[$(0,1)$],[1],[$(1,+infinity)$],[$x$],[$(-infinity,-1)$],[−1],[$(-1,1/3)$],[$1/3$],[$(1/3,5/3)$],[$5/3$],[$(5/3,+infinity)$],[$y'$],[+],[0],[−],[−],[−],[0],[+],[$y''$],[−],[−],[−],[0],[+],[+],[+])
由此可知，函数 $y(x)$ 的极大值为 $y(-1)=y|_(t=-1)=1$，极小值为 $y(5/3)=y|_(t=1)=-1/3$. 曲线 $y=y(x)$ 的凹区间为 $(1/3,+infinity)$，凸区间为 $(-infinity,1/3)$. 由于 $y(1/3)=y|_(t=0)=1/3$，所以曲线 $y=y(x)$ 的拐点为 $(1/3,1/3)$.
]
]

#ezexam.question(label: n => [2012 数一 15、数二 20、数三 18])[
证明：$x ln((1+x)/(1-x))+cos x>=1+x^2/2 (-1<x<1)$.
#ezexam.solution(show-number: false)[
证　记 $f(x)=x ln((1+x)/(1-x))+cos x-x^2/2-1$，则
$ f'(x)=ln((1+x)/(1-x))+(2x)/(1-x^2)-sin x-x, quad f''(x)=4/(1-x^2)^2-1-cos x. $
当 $-1<x<1$ 时，由于 $4/(1-x^2)^2>=4,1+cos x<=2$，所以 $f''(x)>=2>0$，从而 $f'(x)$ 单调增加. 又因为 $f'(0)=0$，所以，当 $-1<x<0$ 时，$f'(x)<0$；当 $0<x<1$ 时，$f'(x)>0$，于是 $f(0)=0$ 是函数 $f(x)$ 在 $(-1,1)$ 内的最小值. 从而当 $-1<x<1$ 时，$f(x)>=f(0)=0$，即
$ x ln((1+x)/(1-x))+cos x>=1+x^2/2. $
]
]

#ezexam.question(label: n => [2012 数一 16、数二 16])[
求函数 $f(x,y)=x e^(-(x^2+y^2)/2)$ 的极值.
#ezexam.solution(show-number: false)[
解　因为
$ f'_x=(1-x^2)e^(-(x^2+y^2)/2),quad f'_y=-x y e^(-(x^2+y^2)/2), $
令 $cases(f'_x=0,f'_y=0)$，得驻点 $(1,0)$ 和 $(-1,0)$. 记
$ A=f''_(x x)=x(x^2-3)e^(-(x^2+y^2)/2),quad B=f''_(x y)=y(x^2-1)e^(-(x^2+y^2)/2),quad C=f''_(y y)=x(y^2-1)e^(-(x^2+y^2)/2). $
在点 $(1,0)$ 处，由于 $B^2-A C=-2e^(-1)<0,A=-2e^(-1/2)<0$，所以 $f(1,0)=e^(-1/2)$ 是 $f(x,y)$ 的极大值. 在点 $(-1,0)$ 处，由于 $B^2-A C=-2e^(-1)<0,A=2e^(-1/2)>0$，所以 $f(-1,0)=-e^(-1/2)$ 是 $f(x,y)$ 的极小值.
]
]

#ezexam.question(label: n => [2012 数三 17])[
某企业为生产甲、乙两种型号的产品投入的固定成本为10 000（万元）. 设该企业生产甲、乙两种产品的产量分别为 $x$（件）和 $y$（件），且这两种产品的边际成本分别为 $20+x/2$（万元/件）与 $6+y$（万元/件）.

（Ⅰ）求生产甲、乙两种产品的总成本函数 $C(x,y)$（万元）；

（Ⅱ）当总产量为50件时，甲、乙两种产品的产量各为多少时可使总成本最小？求最小成本；

（Ⅲ）求总产量为50件且总成本最小时甲产品的边际成本，并解释其经济意义.
#ezexam.solution(show-number: false)[
解　（Ⅰ）由题设知 $(partial C)/(partial x)=20+x/2,(partial C)/(partial y)=6+y,C(0,0)=10 000$，从而有
$ C(x,y)=10 000+20x+x^2/4+6y+y^2/2. $

（Ⅱ）由题设知 $x+y=50$，此时的成本函数为
$ f(x)=C(x,50-x)=10 000+20x+x^2/4+6(50-x)+(50-x)^2/2,quad 0<=x<=50, $
求导得 $f'(x)=3x/2-36$，令 $f'(x)=0$，解得唯一驻点 $x=24$. 又 $f''(24)=3/2>0$，所以 $x=24$ 是成本函数 $C(x,50-x)$ 的最小值点. 故当甲为24件，乙为26件时，总成本达到最小，最小成本为 $C(24,26)=11 118$ 万元.

（Ⅲ）$lr((partial C)/(partial x))|_(x=24,y=26)=lr(20+x/2)|_(x=24,y=26)=32$，其经济意义为：当生产乙产品26件时，生产第25件甲产品需32万元.
]
]

#ezexam.question(label: n => [2013 数一 17])[
求函数 $f(x,y)=(y+x^3/3)e^(x+y)$ 的极值.
#ezexam.solution(show-number: false)[
$ f_x'(x,y)=(x^2+y+x^3/3)e^(x+y),quad f_y'(x,y)=(1+y+x^3/3)e^(x+y). $
由 $f_x'=0,f_y'=0$ 得驻点 $(-1,-2/3)$ 与 $(1,-4/3)$. 在点 $(-1,-2/3)$ 处，$A=f_(x x)''=-e^(-5/3),B=f_(x y)''=e^(-5/3),C=f_(y y)''=e^(-5/3)$. 由于 $A C-B^2<0$，故该点不是极值点. 在点 $(1,-4/3)$ 处，$A=3e^(-1/3),B=e^(-1/3),C=e^(-1/3)$，$A C-B^2=2e^(-2/3)>0$，且 $A>0$，所以 $f(x,y)$ 在该点取得极小值
$ f(1,-4/3)=-e^(-1/3). $
]
]

#ezexam.question(label: n => [2013 数一 18、数二 18])[
设 $f(x)$ 是区间 $[-1,1]$ 上具有二阶导数的奇函数，且 $f(1)=1$. 证明：

（Ⅰ）存在 $xi in (0,1)$，使得 $f'(xi)=1$；

（Ⅱ）存在 $eta in (-1,1)$，使得 $f''(eta)+f'(eta)=1$.
#ezexam.solution(show-number: false)[
（Ⅰ）因为 $f(x)$ 是奇函数，所以 $f(0)=0$. 由拉格朗日中值定理，存在 $xi in (0,1)$，使得
$ f'(xi)=(f(1)-f(0))/(1-0)=1. $

（Ⅱ）由于 $f(x)$ 是奇函数，故 $f'(x)$ 是偶函数，即 $f'(-xi)=f'(xi)=1$. 令 $F(x)=[f'(x)-1]e^x$，则 $F(-xi)=F(xi)=0$. 由罗尔定理，存在 $eta in (-xi,xi) subset (-1,1)$，使得
$ F'(eta)=e^eta[f''(eta)+f'(eta)-1]=0. $
因 $e^eta!=0$，故 $f''(eta)+f'(eta)=1$.
]
]

#ezexam.question(label: n => [2013 数三 18])[
设生产某商品的固定成本为60 000元，可变成本为20元/件，价格函数为 $p=60-Q/1000$（$p$ 是单价，单位：元；$Q$ 是销量，单位：件）. 已知产销平衡，求：

（Ⅰ）该商品的边际利润；

（Ⅱ）当 $p=50$ 时的边际利润，并解释其经济意义；

（Ⅲ）使得利润最大的定价 $p$.
#ezexam.solution(show-number: false)[
（Ⅰ）成本函数 $C(Q)=60000+20Q$，收益函数 $R(Q)=p Q=60Q-Q^2/1000$，利润函数
$ L(Q)=R(Q)-C(Q)=-Q^2/1000+40Q-60000, $
故该商品的边际利润 $L'(Q)=-Q/500+40$.

（Ⅱ）当 $p=50$ 时，销量 $Q=10000$，$L'(10000)=20$. 其经济意义为：销售第10 001件商品时所得的利润为20元.

（Ⅲ）令 $L'(Q)=-Q/500+40=0$，得 $Q=20000$，且 $L''(20000)<0$，故当 $Q=20000$ 件时利润最大，此时 $p=40$（元）.
]
]

#ezexam.question(label: n => [2013 数三 19])[
设函数 $f(x)$ 在 $[0,+infinity)$ 上可导，$f(0)=0$，且 $lim_(x->+infinity)f(x)=2$. 证明：

（Ⅰ）存在 $a>0$，使得 $f(a)=1$；

（Ⅱ）对（Ⅰ）中的 $a$，存在 $xi in (0,a)$，使得 $f'(xi)=1/a$.
#ezexam.solution(show-number: false)[
（Ⅰ）因为 $lim_(x->+infinity)f(x)=2$，所以存在 $x_0>0$，使得 $f(x_0)>1$. 因为 $f(x)$ 在 $[0,+infinity)$ 上可导，所以 $f(x)$ 在 $[0,+infinity)$ 上连续. 又 $f(0)=0$，根据连续函数的介值定理，存在 $a in (0,x_0)$，使得 $f(a)=1$.

（Ⅱ）因为函数 $f(x)$ 在区间 $[0,a]$ 上可导，根据微分中值定理，存在 $xi in (0,a)$，使得 $f(a)-f(0)=a f'(xi)$. 又因为 $f(0)=0,f(a)=1$，所以 $f'(xi)=1/a$.
]
]

#ezexam.question(label: n => [2014 数一 16])[
设函数 $y=f(x)$ 由方程 $y^3+x y^2+x^2 y+6=0$ 确定，求 $f(x)$ 的极值.
#ezexam.solution(show-number: false)[
在 $y^3+x y^2+x^2 y+6=0$ 两端关于 $x$ 求导，得
$ 3y^2 y'+y^2+2x y y'+2x y+x^2 y'=0. $
令 $y'=0$，得 $y=-2x$ 或 $y=0$（不适合方程，舍去）. 将 $y=-2x$ 代入方程得 $-6x^3+6=0$，解得 $x=1,f(1)=-2$. 在 $3y^2 y'+y^2+2x y y'+2x y+x^2 y'=0$ 两端关于 $x$ 求导，得
$ (3y^2+2x y+x^2)y''+2(3y+x)(y')^2+4(y+x)y'+2y=0. $
求得 $f''(1)=4/9>0$. 所以 $x=1$ 是函数 $f(x)$ 的极小值点，极小值为 $f(1)=-2$.
]
]

#ezexam.question(label: n => [2014 数三 9])[
设某商品的需求函数为 $Q=40-2P$（$P$ 为商品的价格），则该商品的边际收益为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$20-Q$.
]
]

#ezexam.question(label: n => [2015 数一 1、数二 4、数三 2])[
设函数 $f(x)$ 在 $(-infinity,+infinity)$ 内连续，其 2 阶导数 $f''(x)$ 的图形如图所示，则曲线 $y=f(x)$ 的拐点个数为

#import "@preview/cetz:0.5.2": canvas, draw
#canvas(length: 1cm, {
 import draw: *
 line((-2.2,0),(2.3,0),mark:(end: ">"))
 line((0,-1.3),(0,3.3),mark:(end: ">"))
 bezier((-1.7,1.5),(-0.85,0),(-1.65,0.3),(-1.15,0))
 bezier((-0.85,0),(-0.2,2.4),(-0.4,0),(-0.25,1.2))
 bezier((0.08,-1.25),(1.7,1.35),(0.25,0.4),(0.8,0.9))
 content((-0.85,-0.22),$O$)
 content((2.4,-0.15),$x$)
 content((-0.1,3.5),$f''(x)$)
})
#choices([0.], [1.], [2.], [3.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2015 数三 17])[
为了实现利润最大化，厂商需要对某商品确定其定价模型. 设 $Q$ 为该商品的需求量，$p$ 为价格，$M C$ 为边际成本，$eta$ 为需求弹性（$eta>0$）.

（Ⅰ）证明定价模型为 $p=(M C)/(1-1/eta)$；

（Ⅱ）若该商品的成本函数为 $C(Q)=1600+Q^2$，需求函数为 $Q=40-p$，试由（Ⅰ）中的定价模型确定此商品的价格.
#ezexam.solution(show-number: false)[
（Ⅰ）由收益 $R=p Q$，得边际收益
$ M R=dif R/dif Q=p+Q dif p/dif Q=p(1-1/eta). $
欲使利润最大，应有 $M R=M C$，即 $p(1-1/eta)=M C$，所以定价模型为
$ p=(M C)/(1-1/eta). $
（Ⅱ）由题设知 $M C=2Q,eta=-p/Q dif Q/dif p=p/(40-p)$. 由（Ⅰ）有 $p=(2(40-p))/(1-(40-p)/p)$，解得 $p=30$. 所以此商品的价格为 $p=30$.
]
]

#ezexam.question(label: n => [2015 数二 17])[
已知函数 $f(x,y)$ 满足 $f''_(x y)(x,y)=2(y+1)e^x,f'_x(x,0)=(x+1)e^x,f(0,y)=y^2+2y$，求 $f(x,y)$ 的极值.
#ezexam.solution(show-number: false)[
由 $f''_(x y)=2(y+1)e^x$，得 $f'_x=(y+1)^2 e^x+phi(x)$. 因为 $f'_x(x,0)=(x+1)e^x$，所以 $e^x+phi(x)=(x+1)e^x$，得 $phi(x)=x e^x$，从而 $f'_x=(y+1)^2 e^x+x e^x$. 对 $x$ 积分得 $f(x,y)=(y+1)^2 e^x+(x-1)e^x+psi(y)$，因为 $f(0,y)=y^2+2y$，所以 $psi(y)=0$，从而
$ f(x,y)=(x+y^2+2y)e^x. $
于是 $f'_y=(2y+2)e^x,f''_(x x)=(x+y^2+2y+2)e^x,f''_(y y)=2e^x$. 令 $f'_x=0,f'_y=0$，得驻点 $(0,-1)$，所以 $A=f''_(x x)(0,-1)=1,B=f''_(x y)(0,-1)=0,C=f''_(y y)(0,-1)=2$. 由 $A C-B^2>0,A>0$，则极小值为 $f(0,-1)=-1$.
]
]

#ezexam.question(label: n => [2016 数三 1])[
设函数 $y=f(x)$ 在 $(-infinity,+infinity)$ 内连续，其导函数的图形如图所示，则（　）.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 line((-0.7,0),(4.3,0),mark:(end: ">")); line((0,-2),(0,2.1),mark:(end: ">"))
 content((4.3,-0.2),$x$); content((-0.2,2.1),$y$); content((-0.2,-0.2),$O$)
 line((0.8,-1.8),(0.8,1.8),stroke:(dash:"dashed"))
 bezier((-0.5,1.5),(0.68,-1.7),(0.4,1.5),(0.5,0.8))
 bezier((0.95,-1.7),(2.1,1),(1.25,0),(1.55,1))
 bezier((2.1,1),(3.2,0),(2.6,1),(2.7,0))
 bezier((3.2,0),(4,1.1),(3.6,0),(3.8,0.5))
})
#choices([函数 $f(x)$ 有2个极值点，曲线 $y=f(x)$ 有2个拐点.],[函数 $f(x)$ 有2个极值点，曲线 $y=f(x)$ 有3个拐点.],[函数 $f(x)$ 有3个极值点，曲线 $y=f(x)$ 有1个拐点.],[函数 $f(x)$ 有3个极值点，曲线 $y=f(x)$ 有2个拐点.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2016 数三 16])[
设某商品的最大需求量为1200件，该商品的需求函数 $Q=Q(p)$，需求弹性 $eta=p/(120-p)$（$eta>0$），$p$ 为单价（万元）.

（Ⅰ）求需求函数的表达式；

（Ⅱ）求 $p=100$ 万元时的边际收益，并说明其经济意义.
#ezexam.solution(show-number: false)[
解　（Ⅰ）由题设 $-p/Q dot (dif Q)/(dif p)=p/(120-p)$. 所以 $integral (dif Q)/Q=-integral 1/(120-p)dif p$，可得 $ln Q=ln(120-p)+ln C$，即 $Q=C(120-p)$. 又最大需求量为1200，故 $C=10$，所以需求函数 $Q=1200-10p$.
（Ⅱ）由（Ⅰ）知，收益函数 $R=120Q-1/10 Q^2$，边际收益 $R'(Q)=120-1/5 Q$. 当 $p=100$ 时，$Q=200$，故当 $p=100$ 万元时的边际收益 $R'(200)=80$，其经济意义为：销售第201件商品所得的收益为80万元.
]
]

#ezexam.question(label: n => [2016 数二 4])[
函数 $f(x)$ 在 $(-infinity,+infinity)$ 内连续，其导函数的图形如图所示，则（　）.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 line((-0.7,0),(4.3,0),mark:(end: ">")); line((0,-2),(0,2.1),mark:(end: ">"))
 content((4.3,-0.2),$x$); content((-0.2,2.1),$y$); content((-0.2,-0.2),$O$)
 line((0.8,-1.8),(0.8,1.8),stroke:(dash:"dashed"))
 bezier((-0.5,1.5),(0.68,-1.7),(0.4,1.5),(0.5,0.8))
 bezier((0.95,-1.7),(2.1,1),(1.25,0),(1.55,1))
 bezier((2.1,1),(3.2,0),(2.6,1),(2.7,0))
 bezier((3.2,0),(4,1.1),(3.6,0),(3.8,0.5))
})
#choices([函数 $f(x)$ 有2个极值点，曲线 $y=f(x)$ 有2个拐点.],[函数 $f(x)$ 有2个极值点，曲线 $y=f(x)$ 有3个拐点.],[函数 $f(x)$ 有3个极值点，曲线 $y=f(x)$ 有1个拐点.],[函数 $f(x)$ 有3个极值点，曲线 $y=f(x)$ 有2个拐点.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2016 数二 17])[
已知函数 $z=z(x,y)$ 由方程 $(x^2+y^2)z+ln z+2(x+y+1)=0$ 确定，求 $z=z(x,y)$ 的极值.
#ezexam.solution(show-number: false)[
解　在 $(x^2+y^2)z+ln z+2(x+y+1)=0$ 两边分别对 $x$ 和 $y$ 求偏导数，得
$ cases(2x z+(x^2+y^2)(partial z)/(partial x)+1/z (partial z)/(partial x)+2=0,
2y z+(x^2+y^2)(partial z)/(partial y)+1/z (partial z)/(partial y)+2=0). quad "①" $
令 $(partial z)/(partial x)=0$，$(partial z)/(partial y)=0$，得 $x=-1/z$，$y=-1/z$. 将其代入原方程，得 $ln z-2/z+2=0$，可知 $z=1$，从而 $x=y=-1$. 对①中两式两边分别再对 $x,y$ 求偏导数，得
$ cases(2z+4x z_x'+(x^2+y^2)z_(x x)''-1/z^2(z_x')^2+1/z z_(x x)''=0,
2x z_y'+2y z_x'+(x^2+y^2)z_(x y)''-1/z^2 z_x' z_y'+1/z z_(x y)''=0,
2z+4y z_y'+(x^2+y^2)z_(y y)''-1/z^2(z_y')^2+1/z z_(y y)''=0). $
从而 $A=z_(x x)''(-1,-1)=-2/3$，$B=z_(x y)''(-1,-1)=0$，$C=z_(y y)''(-1,-1)=-2/3$. 由于 $A C-B^2>0$，$A<0$，所以 $z(-1,-1)=1$ 是 $z(x,y)$ 的极大值.
]
]

#ezexam.question(label: n => [2017 数一 17、数二 18])[
已知函数 $y(x)$ 由方程 $x^3+y^3-3x+3y-2=0$ 确定，求 $y(x)$ 的极值.
#ezexam.solution(show-number: false)[
解　由 $x^3+y^3-3x+3y-2=0$，得
$ 3x^2+3y^2 y'-3+3y'=0,quad "①" \
6x+6y(y')^2+3y^2 y''+3y''=0.quad "②" $
在①式中令 $y'=0$ 得 $x=-1$，$x=1$. 当 $x$ 分别取 $-1$ 和1时，由原方程得 $y(-1)=0$，$y(1)=1$. 将 $x=-1$，$y(-1)=0$ 及 $y'(-1)=0$ 代入②式得 $y''(-1)=2$. 因为 $y'(-1)=0$，$y''(-1)>0$，所以 $y(-1)=0$ 是 $y(x)$ 的极小值. 将 $x=1$，$y(1)=1$ 及 $y'(1)=0$ 代入②式得 $y''(1)=-1$. 因为 $y'(1)=0$，$y''(1)<0$，所以 $y(1)=1$ 是 $y(x)$ 的极大值.
]
]

#ezexam.question(label: n => [2017 数一 18、数二 19])[
设函数 $f(x)$ 在区间 $[0,1]$ 上具有2阶导数，且 $f(1)>0$，$lim_(x->0^+)f(x)/x<0$. 证明：

（Ⅰ）方程 $f(x)=0$ 在区间 $(0,1)$ 内至少存在一个实根；

（Ⅱ）方程 $f(x)f''(x)+(f'(x))^2=0$ 在区间 $(0,1)$ 内至少存在两个不同实根.
#ezexam.solution(show-number: false)[
解　（Ⅰ）由题设知 $f(x)$ 连续且 $lim_(x->0^+)f(x)/x$ 存在，所以 $f(0)=0$. 由 $lim_(x->0^+)f(x)/x<0$ 与极限的保号性可知，存在 $a in (0,1)$，使得 $f(a)/a<0$，即 $f(a)<0$. 又 $f(1)>0$，所以存在 $b in (a,1) subset (0,1)$，使得 $f(b)=0$，即方程 $f(x)=0$ 在区间 $(0,1)$ 内至少存在一个实根.
（Ⅱ）由（Ⅰ）知 $f(0)=f(b)=0$，根据罗尔定理，存在 $c in (0,b) subset (0,1)$，使得 $f'(c)=0$. 令 $F(x)=f(x)f'(x)$，由题设知 $F(x)$ 在区间 $[0,b]$ 可导，且 $F(0)=0$，$F(c)=0$，$F(b)=0$. 根据罗尔定理，存在 $xi in (0,c)$，$eta in (c,b)$，使得 $F'(xi)=F'(eta)=0$，即 $xi,eta$ 是方程 $f(x)f''(x)+(f'(x))^2=0$ 在区间 $(0,1)$ 内的两个不同实根.
]
]

#ezexam.question(label: n => [2017 数三 11])[
设生产某产品的平均成本 $overline(C)(Q)=1+e^(-Q)$，其中 $Q$ 为产量，则边际成本为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1+(1-Q)e^(-Q)$.
]
]

#ezexam.question(label: n => [2017 数三 18])[
已知方程 $1/ln(1+x)-1/x=k$ 在区间 $(0,1)$ 内有实根，确定常数 $k$ 的取值范围.
#ezexam.solution(show-number: false)[
解　记 $f(x)=1/ln(1+x)-1/x-k$，$x in (0,1]$，则
$ f'(x)=((1+x)ln^2(1+x)-x^2)/(x^2(1+x)ln^2(1+x)). $
记 $g(x)=(1+x)ln^2(1+x)-x^2$，则
$ g'(x)=ln^2(1+x)+2ln(1+x)-2x,quad g''(x)=(2[ln(1+x)-x])/(1+x). $
当 $x in (0,1]$ 时，$g''(x)<0$，所以 $g'(x)<g'(0)$. 又 $g'(0)=0$，所以当 $x in (0,1]$ 时，$g'(x)<0$，从而 $g(x)<g(0)=0$. 综上可知 $f'(x)<0$，即 $f(x)$ 单调递减. 由于 $lim_(x->0^+)f(x)=lim_(x->0^+)(1/ln(1+x)-1/x-k)=1/2-k$，$f(1)=1/ln 2-1-k$，
所以方程 $f(x)=0$ 在区间 $(0,1)$ 内有实根当且仅当 $cases(1/2-k>0,1/ln 2-1-k<0)$. 故常数 $k$ 的取值范围为 $(1/ln 2-1,1/2)$.
]
]

#ezexam.question(label: n => [2018 数一 16、数二 19、数三 17])[
将长为 2 m 的铁丝分成三段，依次围成圆、正方形与正三角形. 三个图形的面积之和是否存在最小值？若存在，求出最小值.
#ezexam.solution(show-number: false)[
解　设圆的半径为 $x$，正方形与正三角形的边长分别为 $y$ 和 $z$，则问题化为：函数 $f(x,y,z)=pi x^2+y^2+sqrt(3)/4 z^2$ 在条件 $2pi x+4y+3z=2$（$x>0,y>0,z>0$）下是否存在最小值. 令 $L(x,y,z,lambda)=pi x^2+y^2+sqrt(3)/4 z^2+lambda(2pi x+4y+3z-2)$. 考虑方程组
$ cases(
 (partial L)/(partial x)=2pi x+2pi lambda=0,
 (partial L)/(partial y)=2y+4lambda=0,
 (partial L)/(partial z)=sqrt(3)/2 z+3lambda=0,
 (partial L)/(partial lambda)=2pi x+4y+3z-2=0,
) $
解得
$ x_0=1/(pi+4+3sqrt(3)),quad y_0=2/(pi+4+3sqrt(3)),quad z_0=(2sqrt(3))/(pi+4+3sqrt(3)), \
 f(x_0,y_0,z_0)=1/(pi+4+3sqrt(3)). $
又当 $2pi x+4y+3z=2$ 且 $x y z=0$ 时，$f(x,y,z)$ 的最小值为
$ f(0,2/(4+3sqrt(3)),(2sqrt(3))/(4+3sqrt(3)))=1/(4+3sqrt(3)), $
所以三个图形的面积之和存在最小值，最小值为
$ f(x_0,y_0,z_0)=1/(pi+4+3sqrt(3)) quad ("单位：m"^2). $
]
]

#ezexam.question(label: n => [2018 数三 4])[
设某产品的成本函数 $C(Q)$ 可导，其中 $Q$ 为产量. 若产量为 $Q_0$ 时平均成本最小，则（　）.
#choices([$C'(Q_0)=0$], [$C'(Q_0)=C(Q_0)$], [$C'(Q_0)=Q_0 C(Q_0)$], [$Q_0 C'(Q_0)=C(Q_0)$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2018 数二 18])[
已知常数 $k>=ln 2-1$. 证明：$(x-1)(x-ln^2 x+2k ln x-1)>=0$.
#ezexam.solution(show-number: false)[
解　设 $f(x)=x-ln^2 x+2k ln x-1$. 只需证明：当 $0<x<1$ 时，$f(x)<0$；当 $x>1$ 时，$f(x)>0$.
$ f'(x)=1-(2ln x)/x+(2k)/x=1/x (x-2ln x+2k). $
设 $g(x)=x-2ln x+2k$，则 $g'(x)=1-2/x$. 令 $g'(x)=0$，得 $g(x)$ 的唯一驻点 $x=2$. 又 $g''(x)=2/x^2>0$，故 $x=2$ 为 $g(x)$ 的唯一极小值点，于是 $g(2)$ 为 $g(x)$ 的最小值. 因为 $k>=ln 2-1$，所以 $g(2)=2-2ln 2+2k>=0$，从而 $g(x)>0$（$x!=2$）. 综上可知 $f'(x)>0$（$x!=2$），所以 $f(x)$ 单调增加. 又 $f(1)=0$，故当 $0<x<1$ 时，$f(x)<0$，当 $x>1$ 时，$f(x)>0$.
]
]

#ezexam.question(label: n => [2019 数一 2])[
设函数 $f(x)=cases(x abs(x) & x<=0,x ln x & x>0)$，则 $x=0$ 是 $f(x)$ 的（　）.
#choices([可导点，极值点.],[不可导点，极值点.],[可导点，非极值点.],[不可导点，非极值点.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2019 数三 2])[
已知方程 $x^5-5x+k=0$ 有3个不同的实根，则 $k$ 的取值范围是（　）.
#choices([$(-infinity,-4)$.],[$(4,+infinity)$.],[${-4,4}$.],[$(-4,4)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2019 数三 10])[
曲线 $y=x sin x+2cos x$（$-pi/2<x<3pi/2$）的拐点坐标为#fillin[].
#ezexam.solution(show-number: false)[
$(pi,-2)$.
]
]

#ezexam.question(label: n => [2019 数二 15、数三 15])[
已知函数 $f(x)=cases(x^(2x) & x>0,x e^x+1 & x<=0)$，求 $f'(x)$，并求 $f(x)$ 的极值.
#ezexam.solution(show-number: false)[
当 $x>0$ 时，$f'(x)=2x^(2x)(ln x+1)$；当 $x<0$ 时，$f'(x)=e^x(x+1)$. 又
$ lim_(x->0^+)(x^(2x)-1)/x=lim_(x->0^+)2ln x=-infinity, $
故 $f'(0)$ 不存在. 驻点为 $x=-1,1/e$. 在 $x<-1$ 及 $0<x<1/e$ 时导数为负；在 $-1<x<0$ 及 $x>1/e$ 时导数为正. 因而极小值为 $f(-1)=1-1/e$、$f(1/e)=e^(-2/e)$；极大值为 $f(0)=1$.
]
]

#ezexam.question(label: n => [2019 数二 2])[
曲线 $y=x sin x+2cos x$（$-pi/2<x<2pi$）的拐点是（　）.
#choices([$(0,2)$.],[$(pi,-2)$.],[$(pi/2,pi/2)$.],[$(3pi/2,-3pi/2)$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2020 数一 15、数二 17、数三 16])[
求函数 $f(x,y)=x^3+8y^3-x y$ 的极值.
#ezexam.solution(show-number: false)[
由 $f_x=3x^2-y$、$f_y=24y^2-x$，解得驻点 $(0,0)$ 和 $(1/6,1/12)$. 记 $A=f_(x x)=6x,B=f_(x y)=-1,C=f_(y y)=48y$. 在 $(0,0)$ 处 $A C-B^2=-1<0$，不是极值点. 在 $(1/6,1/12)$ 处 $A C-B^2=3>0$ 且 $A>0$，故为极小值点，极小值为 $-1/216$.
]
]

#ezexam.question(label: n => [2020 数一 19、数三 19])[
设函数 $f(x)$ 在区间 $[0,2]$ 上具有连续导数，$f(0)=f(2)=0$，$M=max_(x in [0,2])abs(f(x))$. 证明：

（1）存在 $xi in (0,2)$，使得 $abs(f'(xi))>=M$；

（2）若对任意的 $x in (0,2)$，$abs(f'(x))<=M$，则 $M=0$.
#ezexam.solution(show-number: false)[
（1）$M=0$ 时结论显然成立. $M>0$ 时，设 $abs(f(x_0))=M$. 若 $0<x_0<1$，由中值定理存在 $xi in (0,x_0)$，使 $abs(f'(xi))=M/x_0>M$；若 $1<x_0<2$，在 $[x_0,2]$ 上应用中值定理得 $abs(f'(xi))=M/(2-x_0)>M$；若 $x_0=1$，在 $[0,1]$ 上应用中值定理得 $abs(f'(xi))=M$.

（2）若处处 $abs(f')<=M$，由（1）的证明知 $abs(f(1))=M$. 不妨设 $f(1)=M$. 令 $F(x)=f(x)-M x$，则在 $[0,1]$ 上 $F'(x)<=0$，且 $F(0)=F(1)=0$，故 $F(x)=0$，即 $f(x)=M x$. 因而 $f'(1)=M$. 又1为最大值点，$f'(1)=0$，所以 $M=0$.
]
]

#ezexam.question(label: n => [2020 数三 11])[
设某厂家生产某产品的产量为 $Q$，成本 $C(Q)=100+13Q$，该产品的单价为 $p$，需求量 $q(p)=800/(p+3)-2$，则该厂家获得最大利润时的产量为#fillin[].
#ezexam.solution(show-number: false)[
$8$.
]
]

#ezexam.question(label: n => [2021 数一 1、数二 2、数三 2])[
函数 $f(x)=cases((e^x-1)/x & x!=0,1 & x=0)$ 在 $x=0$ 处（　）.
#choices([连续且取得极大值.],[连续且取得极小值.],[可导且导数等于零.],[可导且导数不为零.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2021 数一 19])[
已知曲线 $C:cases(x^2+2y^2-z=6,4x+2y+z=30)$，求 $C$ 上的点到 $x O y$ 坐标面距离的最大值.
#ezexam.solution(show-number: false)[
距离的最大值转化为两约束下 $z$ 的极值. 设
$ L=z+lambda(4x+2y+z-30)+mu(x^2+2y^2-z-6). $
令各偏导为0，得
$ cases(4lambda+2x mu=0,2lambda+4y mu=0,1+lambda-mu=0,4x+2y+z=30,x^2+2y^2-z=6). $
解得 $(x,y,z)=(4,1,12)$ 或 $(-8,-2,66)$. 因此所求最大距离为66.
]
]

#ezexam.question(label: n => [2021 数三 18])[
求函数 $f(x,y)=2ln abs(x)+((x-1)^2+y^2)/(2x^2)$ 的极值.
#ezexam.solution(show-number: false)[
由 $f_x=(2x^2+x-1-y^2)/x^3$、$f_y=y/x^2$，得驻点 $(-1,0)$、$(1/2,0)$. 二阶偏导数为
$ f_(x x)=(-2x^2-2x+3+3y^2)/x^4, quad f_(x y)=-2y/x^3, quad f_(y y)=1/x^2. $
在 $(-1,0)$ 处，$A=3,B=0,C=1$，$A C-B^2>0$ 且 $A>0$，故极小值为 $f(-1,0)=2$. 在 $(1/2,0)$ 处，$A=24,B=0,C=4$，同理极小值为 $f(1/2,0)=1/2-2ln 2$.
]
]

#ezexam.question(label: n => [2021 数二 3])[
有一圆柱体底面半径与高随时间变化的速率分别为 $2$ cm/s、$-3$ cm/s. 当底面半径为10 cm、高为5 cm时，圆柱体的体积与表面积随时间变化的速率分别为（　）.
#choices([$125pi$ cm³/s、$40pi$ cm²/s.],[$125pi$ cm³/s、$-40pi$ cm²/s.],[$-100pi$ cm³/s、$40pi$ cm²/s.],[$-100pi$ cm³/s、$-40pi$ cm²/s.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2022 数三 2])[
已知 $a_n=root(n,n)-(-1)^n/n$（$n=1,2,dots$），则数列 $a_n$（　）.
#choices([有最大值，有最小值.],[有最大值，没有最小值.],[没有最大值，有最小值.],[没有最大值，没有最小值.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2022 数二 3])[
设函数 $f(x)$ 在 $x=x_0$ 处具有2阶导数，则（　）.
#choices([当 $f(x)$ 在 $x_0$ 的某邻域内单调增加时，$f'(x_0)>0$.],[当 $f'(x_0)>0$ 时，$f(x)$ 在 $x_0$ 的某邻域内单调增加.],[当 $f(x)$ 在 $x_0$ 的某邻域内是凹函数时，$f''(x_0)>0$.],[当 $f''(x_0)>0$ 时，$f(x)$ 在 $x_0$ 的某邻域内是凹函数.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2023 数一 18])[
求函数 $f(x,y)=(y-x^2)(y-x^3)$ 的极值.
#ezexam.solution(show-number: false)[
分析　本题考查二元函数极值的求解方法. 解　因为 $f(x,y)=x^5-x^3 y-x^2 y+y^2$，所以
$ f_x=5x^4-3x^2 y-2x y，quad f_y=2y-x^3-x^2， $
$ f_(x x)=20x^3-6x y-2y，quad f_(x y)=-3x^2-2x，quad f_(y y)=2. $
令 $f_x=f_y=0$，得驻点 $(0,0)$、$(1,1)$、$(2/3,10/27)$. 在原点附近，当 $y>x^2$ 时 $f>0$，而当 $x^3<y<x^2$ 时 $f<0$，故 $f(0,0)=0$ 不是极值. 在 $(1,1)$ 处，$A=12,B=-5,C=2$，$A C-B^2<0$，不是极值点. 在 $(2/3,10/27)$ 处，$A=100/27,B=-8/3,C=2$，$A C-B^2=8/27>0$ 且 $A>0$，故为极小值点，极小值为 $-4/729$. 典型错误　偏导数计算错误；漏解或错解驻点；当 $A C-B^2=0$ 时不会用极值定义判断；将极值判别条件弄错.
]
]

#ezexam.question(label: n => [2023 数一 20、数二 21、数三 20])[
设函数 $f(x)$ 在 $[-a,a]$ 上具有2阶连续导数. 证明：

（1）若 $f(0)=0$，则存在 $xi in (-a,a)$，使 $f''(xi)=(f(a)+f(-a))/a^2$；

（2）若 $f(x)$ 在 $(-a,a)$ 内取得极值，则存在 $eta in (-a,a)$，使 $abs(f''(eta))>=abs(f(a)-f(-a))/(2a^2)$.
#ezexam.solution(show-number: false)[
（1）由泰勒公式，存在 $x_1 in (-a,0),x_2 in (0,a)$，使
$ f(-a)=-a f'(0)+a^2 f''(x_1)/2, quad f(a)=a f'(0)+a^2 f''(x_2)/2. $
相加得 $f(a)+f(-a)=a^2(f''(x_1)+f''(x_2))/2$. 由 $f''$ 的连续性，存在 $xi in [x_1,x_2]$ 使其取二者平均值，故所求等式成立.

（2）设在 $x_0 in (-a,a)$ 处取极值，则 $f'(x_0)=0$. 在 $x_0$ 处向两端点作泰勒展开，存在 $b in (-a,x_0),c in (x_0,a)$，使
$ f(a)-f(-a)=1/2[f''(c)(a-x_0)^2-f''(b)(a+x_0)^2]. $
不妨设 $abs(f''(b))<=abs(f''(c))$，取 $eta=c$，则
$ abs(f(a)-f(-a))<=abs(f''(eta))[(a-x_0)^2+(a+x_0)^2]/2<=2a^2 abs(f''(eta)). $
整理即得结论.

（1）另证1　设
$ F(x)=f(x)-x^2/(2a^2)[f(a)+f(-a)]-x/(2a)[f(a)-f(-a)]. $
则 $F(-a)=F(0)=F(a)=0$. 连续两次用罗尔定理，得存在 $xi in (-a,a)$ 使 $F''(xi)=0$，即得结论. 另证2　设 $F(x)=f(x)-x^2/(2a^2)[f(a)+f(-a)]$，则 $F(a)=-F(-a)$，$F(0)=0$. 在 $[-a,0]$ 与 $[0,a]$ 上分别用拉格朗日中值定理，得 $F'(xi_1)=F'(xi_2)=F(a)/a$. 再用罗尔定理，存在 $xi in (xi_1,xi_2)$ 使 $F''(xi)=0$. 另证3　设 $g(x)=f(x)+f(-x)$，$h(x)=x^2$，则 $g(0)=h(0)=g'(0)=h'(0)=0$. 在 $[0,a]$ 上用柯西中值定理，存在 $eta in (0,a)$ 使
$ [f(a)+f(-a)]/a^2=g'(eta)/h'(eta). $
再用柯西中值定理，存在 $mu in (0,eta)$ 使
$ g'(eta)/h'(eta)=g''(mu)/h''(mu)=[f''(mu)+f''(-mu)]/2. $
由连续函数的介值性，存在 $xi in (-mu,mu)$ 使其等于 $f''(xi)$. 另证4　设 $g(x)=f(x+a)-f(x)$（$-a<=x<=0$），则 $g(0)=f(a)$，$g(-a)=-f(-a)$. 在 $[-a,0]$ 上用拉格朗日中值定理，存在 $c in (-a,0)$ 使
$ [g(0)-g(-a)]/a=g'(c)=f'(c+a)-f'(c)=a f''(xi) $，其中 $xi in (-a,a)$，即得结论. 另证5　设 $g(x)=f(x)+f(-x)$，则 $g(0)=g'(0)=0$. 在0处用泰勒公式并取 $x=a$，存在 $eta in (-a,a)$ 使
$ f(a)+f(-a)=a^2/2[f''(eta)+f''(-eta)]. $
由连续函数的介值性可得结论. 典型错误　不区分在两端点用泰勒公式所得的两个余项；在 $x=a$ 处展开而不能完成证明；只写一阶泰勒公式却没有对一阶导数继续用拉格朗日中值定理；余项漏写系数 $1/2$.
]
]

#ezexam.question(label: n => [2023 数三 17])[
已知可导函数 $y=y(x)$ 满足 $a e^x+y^2+y-ln(1+x)cos y+b=0$，且 $y(0)=0,y'(0)=0$.

（1）求 $a,b$ 的值；

（2）判断 $x=0$ 是否为 $y(x)$ 的极值点.
#ezexam.solution(show-number: false)[
分析　本题考查隐函数求导及用二阶导数判断极值的充分条件.

（1）由 $y(0)=0$ 得 $a+b=0$. 对原等式求导，得
$ a e^x+2y y'+y'-(cos y)/(1+x)+ln(1+x)y'sin y=0. $
代入 $x=0,y(0)=0,y'(0)=0$，得 $a=1,b=-1$.

（2）再对上式求导，得
$ e^x+2(y')^2+2y y''+y''+(cos y)/(1+x)^2+2y'sin y/(1+x)
+ln(1+x)(y')^2 cos y+ln(1+x)y''sin y=0. $
代入初值得 $y''(0)=-2$. 因 $y'(0)=0,y''(0)<0$，故0为极大值点. 典型错误　没有利用 $y(0)=0$ 的条件；求二阶导数前错误地先代入 $y'(0)=0$；误把题中的一元隐函数当作二元函数求偏导；不熟悉二阶导数极值判别法.
]
]

#ezexam.question(label: n => [2023 数二 7])[
设函数 $f(x)=(x^2+a)e^x$. 若 $f(x)$ 没有极值点，但曲线 $y=f(x)$ 有拐点，则 $a$ 的取值范围是（　）.
#choices([$[0,1)$.],[${a | a>=1}$.],[$[1,2)$.],[${a | a>=2}$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2023 数二 18])[
求函数 $f(x,y)=x e^(cos y)+x^2/2$ 的极值.
#ezexam.solution(show-number: false)[
分析　本题考查复合函数偏导数与多元函数极值. 由 $f_x=e^(cos y)+x$、$f_y=-x e^(cos y)sin y$，驻点为 $(-e,2k pi)$ 和 $(-1/e,(2k-1)pi)$，$k$ 为整数. 二阶偏导为 $f_(x x)=1$、$f_(x y)=-e^(cos y)sin y$、$f_(y y)=x e^(cos y)(sin^2 y-cos y)$. 在 $(-e,2k pi)$ 处，$A=1,B=0,C=e^2$，故为极小值点，极小值为 $-e^2/2$. 在 $(-1/e,(2k-1)pi)$ 处，$A=1,B=0,C=-1/e^2$，故不是极值点. 典型错误　偏导计算错误；没有求出所有驻点；不熟悉极值存在的充分条件.
]
]

#ezexam.question(label: n => [2024 数二 12、数三 13])[
函数 $f(x,y)=2x^3-9x^2-6y^4+12x+24y$ 的极值点是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(1,1)$.
]
]

#ezexam.question(label: n => [2024 数三 14])[
某产品的价格函数为 $p=cases(25-0.25Q&Q<=20,35-0.75Q&Q>20)$（$p$ 为单价，单位：万元；$Q$ 为产量，单位：件），总成本函数为 $C=150+5Q+0.25Q^2$（万元），则经营该产品可获得的最大利润为#fillin(len: 4em)[]（万元）.
#ezexam.solution(show-number: false)[
$50$.
]
]

#ezexam.question(label: n => [2024 数三 19])[
设 $t>0$，平面有界区域 $D$ 由曲线 $y=x e^(-2x)$ 与直线 $x=t$，$x=2t$ 及 $x$ 轴围成，$D$ 的面积为 $S(t)$，求 $S(t)$ 的最大值.
#ezexam.solution(show-number: false)[
解　$D$ 的面积为 $S(t)=integral_t^(2t) x e^(-2x) dif x$（$t>0$）. 则
$ S'(t)=(4t e^(-4t)-t e^(-2t))=-t e^(-4t)(e^(2t)-4). $
令 $S'(t)=0$，得 $t=ln 2$. 当 $0<t<ln 2$ 时，$S'(t)>0$；当 $t>ln 2$ 时，$S'(t)<0$. 所以 $S(t)$ 在 $(0,ln 2)$ 单调增加，在 $(ln 2,+infinity)$ 单调减少，故当 $t=ln 2$ 时 $S(t)$ 最大.
$S(t)$ 的最大值为
$ S(ln 2)=integral_(ln 2)^(2ln 2) x e^(-2x) dif x $
$ =-1/2 x e^(-2x)|_(ln 2)^(2ln 2)+1/2 integral_(ln 2)^(2ln 2) e^(-2x) dif x $
$ =(ln 2)/16-1/4 e^(-2x)|_(ln 2)^(2ln 2)=(ln 2)/16+3/64. $
]
]

#ezexam.question(label: n => [2025 数二 18、数三 18])[
设函数 $f(x)$ 在 $x=0$ 处连续，且 $lim_(x->0) (x f(x)-e^(2sin x)+1)/(ln(1+x)+ln(1-x))=-3$，证明 $f(x)$ 在 $x=0$ 处可导，并求 $f'(0)$.
#ezexam.solution(show-number: false)[
解　当 $x->0$ 时，$ln(1+x)+ln(1-x)=ln(1-x^2) tilde -x^2$，故由条件可得
$ lim_(x->0) (x f(x)-e^(2sin x)+1)/x^2=3， $
所以 $x f(x)-e^(2sin x)+1=3x^2+o(x^2)$，故
$ f(x)=(e^(2sin x)-1)/x+3x+o(x) $（$x!=0$）. 因为 $f(x)$ 在 $x=0$ 处连续，所以
$ f(0)=lim_(x->0) f(x)=lim_(x->0)[(e^(2sin x)-1)/x+3x+o(x)]=2. $
从而
$ lim_(x->0) (f(x)-f(0))/(x-0)=lim_(x->0) 1/x[(e^(2sin x)-1-2x)/x+3x+o(x)] $
$ =3+lim_(x->0) (e^(2sin x)-1-2x)/x^2 $
$ =3+lim_(x->0) (2e^(2sin x)cos x-2)/(2x) $
$ =3+lim_(x->0) (4e^(2sin x)cos^2 x-2e^(2sin x)sin x)/2=5， $
所以 $f(x)$ 在 $x=0$ 处可导，且 $f'(0)=5$.
]
]

#ezexam.question(label: n => [2026 数一 3、数二 5])[
设函数 $f(x)$ 在区间 $[-1,1]$ 上有定义，则（　）.
#choices([当 $f(x)$ 在 $(-1,0)$ 单调递减，在 $(0,1)$ 单调递增时，$f(0)$ 是极小值.],[当 $f(0)$ 是极小值时，$f(x)$ 在 $(-1,0)$ 单调递减，在 $(0,1)$ 单调递增.],[当 $f(x)$ 的图形在 $[-1,1]$ 是凹的时，$(f(x)-f(1))/(x-1)$ 在 $[-1,1)$ 单调递增.],[当 $(f(x)-f(1))/(x-1)$ 在 $[-1,1)$ 单调递增时，$f(x)$ 的图形在 $[-1,1]$ 是凹的.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2026 数一 17、数二 19、数三 19])[
求函数 $f(x,y)=(2x^2-y^2)e^x$ 的极值.
#ezexam.solution(show-number: false)[
解　$f_x=(4x+2x^2-y^2)e^x$，$f_y=-2y e^x$，令它们为零得驻点 $(0,0)$ 和 $(-2,0)$. 记 $A=f_(x x)=(2x^2-y^2+8x+4)e^x$，$B=f_(x y)=-2y e^x$，$C=f_(y y)=-2e^x$. 在 $(0,0)$ 处，$A=4,B=0,C=-2$，$A C-B^2<0$，所以不是极值点. 在 $(-2,0)$ 处，$A=-4/e^2,B=0,C=-2/e^2$，$A<0,A C-B^2>0$，所以是极大值点，极大值为 $f(-2,0)=8/e^2$.
]
]
