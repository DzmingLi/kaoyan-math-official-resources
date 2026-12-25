#import "../../template.typ": collection
#show: collection.with(title: "导数的应用分类汇编", subject: "导数的应用")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：导数的应用

#ezexam.question(label: n => [1987 数一 1（1）])[
当 $x=$ #fillin(len: 4em)[] 时，函数 $y=x dot 2^x$ 取得极小值.
]

#ezexam.question(label: n => [1987 数一 2（1）])[
设 $lim_(x->a)(f(x)-f(a))/(x-a)^2=-1$，则在 $x=a$ 处（　）.
#choices([$f(x)$ 的导数存在，且 $f'(a)!=0$.],[$f(x)$ 取得极大值.],[$f(x)$ 取得极小值.],[$f(x)$ 的导数不存在.])
]

#ezexam.question(label: n => [1987 数三 6])[
设 $y=sin x,0<=x<=pi/2$，问：$t$ 取何值，图中阴影部分的面积 $S_1$ 与 $S_2$ 之和 $S$ 最小？最大？
#align(center)[#image("assets/1987-数三-1987-数学三-面积.svg", width: 48mm)]
]

#ezexam.question(label: n => [1987 数三 10])[
某商品的需求量 $x$ 对价格 $p$ 的弹性 $eta=-3p^3$，市场对该产品的最大需求量为1（万件），求需求函数.
]

#ezexam.question(label: n => [1987 数二 5])[
（1）设 $f(x)$ 在 $(a,b)$ 内可导，且 $f'(x)>0$，则 $f(x)$ 在 $(a,b)$ 内单调增加.

（2）设 $g(x)$ 在 $x=c$ 处二阶可导，且 $g'(c)=0,g''(c)<0$，则 $g(c)$ 为 $g(x)$ 的一个极大值.
]

#ezexam.question(label: n => [1987 数四 7])[
设总成本 $C$ 关于产量 $x$ 的函数为 $C(x)=400+3x+1/2 x^2$，需求量 $x$ 关于价格 $P$ 的函数为 $P=100/sqrt(x)$，求：（1）边际成本；（2）边际收益；（3）边际利润；（4）收益对价格的弹性.
]

#ezexam.question(label: n => [1987 数四 8])[
设 $y=x^2,x in [0,1]$，问：$t$ 取何值，图中阴影部分的面积 $S_1$ 与 $S_2$ 之和 $S$ 最小？最大？
#align(center)[#image("assets/1987-数四-1987-数学四-面积.svg", width: 48mm)]
]

#ezexam.question(label: n => [1988 数三 1（2）、数四 1（2）])[
若函数 $f(x)$ 的极值点是 $x_0$，则必有 $f'(x_0)=0$.（　）
]

#ezexam.question(label: n => [1988 数二 5])[
将长为 $a$ 的一段铁丝截成两段，用一段围成正方形，另一段围成圆，为使正方形与圆的面积之和最小，问两段铁丝的长为多少？
]

#ezexam.question(label: n => [1988 数四 5])[
将长为 $a$ 的一段铁丝截成两段，用一段围成正方形，另一段围成圆，为使正方形与圆的面积之和最小，问两段铁丝的长各为多少？
]

#ezexam.question(label: n => [1989 数二 2（2）])[
若 $3a^2-5b<0$，则方程 $x^5+2a x^3+3b x+4c=0$（　）.
#choices([无实根.],[有唯一实根.],[有三个不同实根.],[有五个不同实根.])
]

#ezexam.question(label: n => [1989 数二 2（4）])[
设两函数 $f(x)$ 及 $g(x)$ 都在 $x=a$ 处取得极大值，则函数 $F(x)=f(x)g(x)$ 在 $x=a$ 处（　）.
#choices([必取极大值.],[必取极小值.],[不可能取极值.],[是否取极值不能确定.])
]

#ezexam.question(label: n => [1989 数四 1（2）])[
某商品的需求量 $Q$ 与价格 $p$ 的函数关系为 $Q=a p^b$，其中 $a$ 和 $b$ 为常数，且 $a!=0$，则需求量对价格 $p$ 的弹性是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数四 4])[
已知某企业的总收入函数为 $R=26x-2x^2-4x^3$，总成本函数为 $C=8x+x^2$，其中 $x$ 表示产品的产量. 求利润函数、边际收入函数、边际成本函数以及企业获得最大利润时的产量和最大利润.
]

#ezexam.question(label: n => [1990 数一 2（4）])[
已知 $f(x)$ 在 $x=0$ 的某个邻域内连续，且 $f(0)=0,lim_(x->0)f(x)/(1-cos x)=2$，则在点 $x=0$ 处 $f(x)$（　）.
#choices([不可导.],[可导，且 $f'(0)!=0$.],[取得极大值.],[取得极小值.])
]

#ezexam.question(label: n => [1990 数一 6])[
设不恒为常数的函数 $f(x)$ 在闭区间 $[a,b]$ 上连续，在开区间 $(a,b)$ 内可导，且 $f(a)=f(b)$. 证明在 $(a,b)$ 内至少存在一点 $xi$，使得 $f'(xi)>0$.
]

#ezexam.question(label: n => [1990 数二 3（3）])[
求曲线 $y=1/(1+x^2) (x>0)$ 的拐点.
]

#ezexam.question(label: n => [1990 数二 5])[
证明：当 $x>0$，有不等式 $arctan x+1/x>pi/2$.
]

#ezexam.question(label: n => [1990 数四 5])[
证明不等式 $1+x ln(x+sqrt(1+x^2))>=sqrt(1+x^2) (-infinity<x<+infinity)$.
]

#ezexam.question(label: n => [1991 数三 1（2）])[
曲线 $y=e^(-x^2)$ 的向上凸区间是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1991 数三 4])[
利用导数证明：当 $x>1$ 时，有不等式 $(ln(1+x))/(ln x)>x/(1+x)$.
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
]

#ezexam.question(label: n => [1991 数四 1（3）、数五 1（3）])[
设 $f(x)=x e^x$，则 $f^((n))(x)$ 在点 $x=$ #fillin(len: 4em)[] 处取极小值 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1991 数四 7、数五 8])[
某厂家生产的一种产品同时在两个市场销售，售价分别为 $p_1$ 和 $p_2$，销售量分别为 $q_1$ 和 $q_2$；需求函数分别为
$ q_1=24-0.2p_1, quad q_2=10-0.05p_2, $
总成本函数为 $C=35+40(q_1+q_2)$. 试问：厂家如何确定两个市场的售价，能使其获得的总利润最大？最大总利润为多少？
]

#ezexam.question(label: n => [1991 数五 9])[
证明不等式 $ln(1+1/x)>1/(1+x)$（$0<x<+infinity$）.
]

#ezexam.question(label: n => [1992 数三 1（1）、数四 1（2）])[
设商品的需求函数为 $Q=100-5P$，其中 $Q,P$ 分别表示需求量和价格，如果商品需求弹性的绝对值大于1，则商品价格的取值范围是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数三 7])[
求证：当 $x>=1$ 时，$arctan x-1/2 arccos((2x)/(1+x^2))=pi/4$.
]

#ezexam.question(label: n => [1992 数二 1（2）])[
函数 $y=x+2cos x$ 在 $[0,pi/2]$ 上的最大值为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数四 7])[
设生产某产品的固定成本为10，而当产量为 $x$ 时的边际成本函数为
$ M C=40-20x+3x^2 $
边际收入函数为
$ M R=32-10x. $
试求：（1）总利润函数；

（2）使总利润最大的产量.
]

#ezexam.question(label: n => [1992 数四 8])[
求证：方程 $x+p+q cos x=0$ 恰有一个实根，其中 $p,q$ 为常数，且 $0<q<1$.
]

#ezexam.question(label: n => [1993 数一 6（1）、数二 6（1）])[
设在 $[0,+infinity)$ 上函数 $f(x)$ 有连续导数，且 $f'(x)>=k>0$，$f(0)<0$，证明 $f(x)$ 在 $(0,+infinity)$ 内有且仅有一个零点.
]

#ezexam.question(label: n => [1993 数一 6（2）、数二 6（2）])[
设 $b>a>e$，证明 $a^b>b^a$.
]

#ezexam.question(label: n => [1993 数三 2（4）])[
设常数 $k>0$，函数 $f(x)=ln x-x/e+k$ 在 $(0,+infinity)$ 内零点个数为（　）.
#choices[3][2][1][0]
]

#ezexam.question(label: n => [1993 数三 6])[
作半径为 $r$ 的球的外切正圆锥，问此圆锥的高 $h$ 为何值时，其体积 $V$ 最小，并求出该最小值.
]

#ezexam.question(label: n => [1993 数三 7])[
设 $x>0$，常数 $a>e$，证明 $(a+x)^a<a^(a+x)$.
]

#ezexam.question(label: n => [1993 数五 5])[
已知某厂生产 $x$ 件产品的成本为 $C=25000+200x+1/40 x^2$（元）. 问：

（1）要使平均成本最小，应生产多少件产品？

（2）若产品以每件500元售出，要使利润最大，应生产多少件产品？
]

#ezexam.question(label: n => [1993 数五 6])[
设 $p,q$ 是大于1的常数，且 $1/p+1/q=1$. 证明：对于任意 $x>0$，有 $1/p x^p+1/q>=x$.
]

#ezexam.question(label: n => [1993 数四 5])[
设某产品的成本函数为 $C=a q^2+b q+c$，需求函数为 $q=(d-p)/e$. 其中 $C$ 为成本，$q$ 为需求量（即产量），$p$ 为单价；$a,b,c,d,e$ 都是正的常数，且 $d>b$. 求：

（1）利润最大时的产量及最大利润；

（2）需求对价格的弹性；

（3）需求对价格弹性的绝对值为1时的产量.
]

#ezexam.question(label: n => [1993 数四 7])[
假设函数 $f(x)$ 在 $[0,1]$ 上连续，在 $(0,1)$ 内二阶可导. 过点 $A(0,f(0))$ 与 $B(1,f(1))$ 的直线与曲线 $y=f(x)$ 相交于点 $C(c,f(c))$，其中 $0<c<1$. 证明：在 $(0,1)$ 内至少存在一点 $xi$ 使 $f''(xi)=0$.
]

#ezexam.question(label: n => [1994 数三 4])[
设当 $x>0$ 时，方程 $k x+1/x^2=1$ 有且仅有一个解，求 $k$ 的取值范围.
]

#ezexam.question(label: n => [1995 数MBA 6])[
已知某企业生产某种产品的需求函数为 $P=26-2Q-4Q^2$，总成本 $C=8Q+Q^2$，其中 $Q$ 表示该产品的产量（需求量），$P$ 表示产品价格. 求利润函数、边际收入函数、边际成本函数，以及企业获得最大利润时的产量和最大利润.
]

#ezexam.question(label: n => [1995 数MBA 7])[
设 $f(x),g(x)$ 在 $[a,b]$ 上连续，且满足 $f(a)>g(a)$，$f(b)<g(b)$. 证明至少存在一点 $xi in (a,b)$，使 $f(xi)=g(xi)$.
]

#ezexam.question(label: n => [1995 数一 7、数二 7])[
假设函数 $f(x)$ 和 $g(x)$ 在 $[a,b]$ 上存在二阶导数，并且 $g''(x)≠0$，$f(a)=f(b)=g(a)=g(b)=0$. 试证：

（1）在开区间 $(a,b)$ 内 $g(x)≠0$；

（2）在开区间 $(a,b)$ 内至少存在一点 $xi$，使 $f(xi)/g(xi)=(f''(xi))/g''(xi)$.
]

#ezexam.question(label: n => [1995 数三 8])[
设 $lim_(x arrow 0)f(x)/x=1$，且 $f''(x)>0$，证明 $f(x)>=x$.
]

#ezexam.question(label: n => [1995 数四 7、数五 6])[
设某产品的需求函数为 $Q=Q(P)$，收益函数为 $R=P Q$，其中 $P$ 为产品价格，$Q$ 为需求量（产品产量），$Q(P)$ 是单调减函数. 如果当价格为 $P_0$、对应产量为 $Q_0$ 时，边际收益 $((dif R)/(dif Q))|_(Q=Q_0)=a>0$，收益对价格的边际效应 $((dif R)/(dif P))|_(P=P_0)=c<0$，需求对价格的弹性为 $E_P=b>1$. 求 $P_0,Q_0$.
]

#ezexam.question(label: n => [1995 数五 7])[
设 $f(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内可导. 证明至少存在一点 $xi in (a,b)$，使 $(b f(b)-a f(a))/(b-a)=f(xi)+xi f'(xi)$.
]

#ezexam.question(label: n => [1995 数五 8])[
求函数 $z=f(x,y)=x^2 y(4-x-y)$ 在区域 $D={(x,y) | x>=0, y>=0, x+y<=6}$ 内的极值以及最大值、最小值.
]

#ezexam.question(label: n => [1996 数一 2（2）])[
$f(x)$ 有二阶连续导数，且 $f'(0)=0$，$lim_(x arrow 0)(f''(x))/abs(x)=1$，则（　）.
#choices[$f(0)$ 是 $f(x)$ 的极大值][$f(0)$ 是 $f(x)$ 的极小值][$(0,f(0))$ 是曲线 $y=f(x)$ 的拐点][$f(0)$ 不是极值，$(0,f(0))$ 也不是拐点]
]

#ezexam.question(label: n => [1996 数一 7])[
设 $f(x)$ 在 $[0,1]$ 上具有二阶导数，且满足 $abs(f(x))<=a$、$abs(f''(x))<=b$，其中 $a,b$ 都是非负常数，$c$ 是 $(0,1)$ 内任意一点. 证明 $abs(f'(c))<=2a+b/2$.
]

#ezexam.question(label: n => [1996 数三 2（4）])[
在区间 $(-infinity,+infinity)$ 内，方程 $abs(x)^(1/4)+abs(x)^(1/2)-cos x=0$（　）.
#choices[无实根][有且仅有一个实根][有且仅有两个实根][有无穷多个实根]
]

#ezexam.question(label: n => [1996 数三 7])[
设 $f(x)$ 在 $[a,b]$ 上具有二阶导数，且 $f(a)=f(b)=0$、$f'(a)f'(b)>0$. 证明存在 $xi,eta in (a,b)$，使 $f(xi)=0$ 及 $f''(eta)=0$.
]

#ezexam.question(label: n => [1996 数五 2（1）])[
若 $f'(x_0)=f''(x_0)=0$，$f'''(x_0)>0$，则（　）.
#choices[$f'(x_0)$ 是 $f'(x)$ 的极大值][$f(x_0)$ 是 $f(x)$ 的极大值][$f(x_0)$ 是 $f(x)$ 的极小值][$(x_0,f(x_0))$ 是曲线 $y=f(x)$ 的拐点]
]

#ezexam.question(label: n => [1996 数四 7、数五 6])[
设某商品单价为 $p$ 时，售出数量 $Q=a/(p+b)-c$，其中 $a,b,c>0$，且 $a>b c$.

（1）求 $p$ 在何范围变化时，使相应销售额增加或减少；

（2）要使销售额最大，单价 $p$ 应取何值？最大销售额是多少？
]

#ezexam.question(label: n => [1997 数三 5])[
一商家销售某种商品的价格满足关系 $p=7-0.2x$（万元/吨），$x$ 为销售量（单位：吨），商品的成本函数是 $C=3x+1$（万元）.

（1）若每销售一吨商品，政府要征税 $t$（万元），求该商家获最大利润时的销售量；

（2）$t$ 为何值时，政府税收总额最大？
]

#ezexam.question(label: n => [1997 数二 2（3）])[
已知函数 $y=f(x)$ 对一切 $x$ 满足 $x f''(x)+3x[f'(x)]^2=1-e^(-x)$，若 $f'(x_0)=0$（$x_0≠0$），则（　）.
#choices[$f(x_0)$ 是 $f(x)$ 的极大值][$f(x_0)$ 是 $f(x)$ 的极小值][$(x_0,f(x_0))$ 是曲线 $y=f(x)$ 的拐点][$f(x_0)$ 不是 $f(x)$ 的极值，$(x_0,f(x_0))$ 也不是曲线 $y=f(x)$ 的拐点]
]

#ezexam.question(label: n => [1997 数二 8])[
就 $k$ 的不同取值情况，确定方程 $x-pi/2 sin x=k$ 在开区间 $(0,pi/2)$ 内根的个数，并证明你的结论.
]

#ezexam.question(label: n => [1997 数四 5])[
假设某种商品的需求量 $Q$ 是单价 $p$（单位：元）的函数：$Q=12000-80p$；商品的总成本 $C$ 是需求量 $Q$ 的函数：$C=25000+50Q$；每单位商品需要纳税2元. 试求使销售利润最大的商品单价和最大利润额.
]

#ezexam.question(label: n => [1998 数三 6])[
设函数 $f(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内可导，且 $f'(x)!=0$. 试证存在 $xi,eta in (a,b)$，使得
$ frac(f'(xi),f'(eta))=frac(e^b-e^a,b-a)dot e^(-eta). $
]

#ezexam.question(label: n => [1998 数二 2（4）])[
设函数 $f(x)$ 在 $x=a$ 的某个邻域内连续，且 $f(a)$ 为其极大值，则存在 $delta>0$，当 $x in (a-delta,a+delta)$ 时，必有（　）.
#choices[$(x-a)[f(x)-f(a)]>=0$.][$(x-a)[f(x)-f(a)]<=0$.][$lim_(t -> a) frac(f(t)-f(x),(t-x)^2)>=0$（$x!=a$）.][$lim_(t -> a) frac(f(t)-f(x),(t-x)^2)<=0$（$x!=a$）.]
]

#ezexam.question(label: n => [1998 数二 11])[
设 $x in (0,1)$，证明

（1）$(1+x)ln^2(1+x)<x^2$；

（2）$frac(1,ln 2)-1<frac(1,ln(1+x))-frac(1,x)<frac(1,2)$.
]

#ezexam.question(label: n => [1998 数四 7])[
设 $f(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内可导，且 $f(a)=f(b)=1$，试证存在 $xi,eta in (a,b)$，使得
$ e^(eta-xi)[f(eta)+f'(eta)]=1. $
]

#ezexam.question(label: n => [1999 数一 6])[
试证：当 $x>0$ 时，$(x^2-1)ln x>=(x-1)^2$.
]

#ezexam.question(label: n => [1999 数三 8])[
设函数 $f(x)$ 在区间 $[0,1]$ 上连续，在 $(0,1)$ 内可导，且 $f(0)=f(1)=0$，$f(frac(1,2))=1$. 试证：（1）存在 $eta in (frac(1,2),1)$ 使 $f(eta)=eta$；

（2）对任意实数 $lambda$，必存在 $xi in (0,eta)$ 使得 $f'(xi)-lambda[f(xi)-xi]=1$.
]

#ezexam.question(label: n => [1999 数二 8])[
设函数 $f(x)$ 在闭区间 $[-1,1]$ 上具有三阶连续导数，且 $f(-1)=0,f(1)=1,f'(0)=0$，证明：在开区间 $(-1,1)$ 内至少存在一点 $xi$，使 $f'''(xi)=3$.
]

#ezexam.question(label: n => [1999 数四 8])[
证明：当 $0<x<pi$ 时，有 $sin frac(x,2)>frac(x,pi)$.
]

#ezexam.question(label: n => [2000 数三 5])[
假设某企业在两个相互分割的市场上出售同一种产品，两个市场的需求函数分别是
$ p_1=18-2Q_1,quad p_2=12-Q_2, $
其中 $p_1$ 和 $p_2$ 分别表示该产品在两个市场的价格（单位：万元/吨），$Q_1$ 和 $Q_2$ 分别表示该产品在两个市场的销售量（即需求量，单位：吨），并且该企业生产这种产品的总成本函数是
$ C=2Q+5, $
其中 $Q$ 表示该产品在两个市场的销售总量，即 $Q=Q_1+Q_2$.

（1）如果该企业实行价格差别策略，试确定两个市场上该产品的销售量和价格，使该企业获得最大利润；

（2）如果该企业实行价格无差别策略，试确定两个市场上该产品的销售量及其统一的价格，使该企业的总利润最大化；并比较两种价格策略下的总利润大小.
]

#ezexam.question(label: n => [2000 数二 2（2）])[
设函数 $f(x)$ 满足关系式 $f''(x)+[f'(x)]^2=x$，且 $f'(0)=0$，则（　）.
#choices[$f(0)$ 是 $f(x)$ 的极大值.][$f(0)$ 是 $f(x)$ 的极小值.][点 $(0,f(0))$ 是曲线 $y=f(x)$ 的拐点.][$f(0)$ 不是 $f(x)$ 的极值，点 $(0,f(0))$ 也不是曲线 $y=f(x)$ 的拐点.]
]

#ezexam.question(label: n => [2001 数三 2（1）、数四 2（1）])[
设 $f(x)$ 的导数在 $x=a$ 处连续，又 $lim_(x->a) f'(x)/(x-a)=-1$，则（　）.
#choices[$x=a$ 是 $f(x)$ 的极小值点.][$x=a$ 是 $f(x)$ 的极大值点.][$(a,f(a))$ 是曲线 $y=f(x)$ 的拐点.][$x=a$ 不是 $f(x)$ 的极值点，$(a,f(a))$ 也不是曲线 $y=f(x)$ 的拐点.]
]

#ezexam.question(label: n => [2001 数二 2（3）])[
曲线 $y=(x-1)^2(x-3)^2$ 的拐点个数为（　）.
#choices[0.][1.][2.][3.]
]

#ezexam.question(label: n => [2001 数二 2（4）])[
已知函数 $f(x)$ 在区间 $(1-delta,1+delta)$ 内具有二阶导数，$f'(x)$ 严格单调减少，且 $f(1)=f'(1)=1$，则（　）.
#choices[在 $(1-delta,1)$ 和 $(1,1+delta)$ 内均有 $f(x)<x$.][在 $(1-delta,1)$ 和 $(1,1+delta)$ 内均有 $f(x)>x$.][在 $(1-delta,1)$ 内，$f(x)<x$，在 $(1,1+delta)$ 内，$f(x)>x$.][在 $(1-delta,1)$ 内，$f(x)>x$，在 $(1,1+delta)$ 内，$f(x)<x$.]
]

#ezexam.question(label: n => [2001 数四 6])[
某商品进价为 $a$（元/件），根据以往经验，当销售价为 $b$（元/件）时，销售量为 $c$ 件（$a,b,c$ 均为正常数，且 $b>=4/3 a$），市场调查表明，销售价每下降10%，销售量可增加40%. 现决定一次性降价. 试问，当销售价定为多少时，可获得最大利润？并求出最大利润.
]

#ezexam.question(label: n => [2002 数二 9])[
设 $0<a<b$，证明不等式
$ (2a)/(a^2+b^2)<(ln b-ln a)/(b-a)<1/sqrt(a b). $
]

#ezexam.question(label: n => [2002 数四 7])[
设某商品需求量 $Q$ 是价格 $p$ 的单调减少函数：$Q=Q(p)$，其需求弹性 $eta=(2p^2)/(192-p^2)>0$.

（1）设 $R$ 为总收益函数，证明 $(dif R)/(dif p)=Q(1-eta)$.

（2）求 $p=6$ 时，总收益对价格的弹性，并说明其经济意义.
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
]

#ezexam.question(label: n => [2003 数三 8])[
设函数 $f(x)$ 在 $[0,3]$ 上连续，在 $(0,3)$ 内可导，且 $f(0)+f(1)+f(2)=3,f(3)=1$. 试证必存在 $xi in (0,3)$，使 $f'(xi)=0$.
]

#ezexam.question(label: n => [2003 数二 7])[
讨论曲线 $y=4 ln x+k$ 与曲线 $y=4x+ln^4 x$ 交点的个数，其中 $k$ 为常数.
]

#ezexam.question(label: n => [2004 数一 15、数二 19])[
设 $e<a<b<e^2$，证明 $ln^2 b-ln^2 a>4/e^2 (b-a)$.
]

#ezexam.question(label: n => [2004 数二 8、数三 9、数四 9])[
设 $f(x)=|x(1-x)|$，则
#choices([$x=0$ 是 $f(x)$ 的极值点，但 $(0,0)$ 不是曲线 $y=f(x)$ 的拐点.],[$x=0$ 不是 $f(x)$ 的极值点，但 $(0,0)$ 是曲线 $y=f(x)$ 的拐点.],[$x=0$ 是 $f(x)$ 的极值点，且 $(0,0)$ 是曲线 $y=f(x)$ 的拐点.],[$x=0$ 不是 $f(x)$ 的极值点，$(0,0)$ 也不是曲线 $y=f(x)$ 的拐点.])
]

#ezexam.question(label: n => [2004 数三 18、数四 18])[
设某商品的需求函数为 $Q=100-5P$，其中价格 $P in (0,20)$，$Q$ 为需求量.

（Ⅰ）求需求量对价格的弹性 $E_d (E_d>0)$；

（Ⅱ）推导 $(dif R)/(dif P)=Q(1-E_d)$（其中 $R$ 为收益），并用弹性 $E_d$ 说明价格在何范围内变化时，降低价格反而使收益增加.
]

#ezexam.question(label: n => [2004 数四 19])[
设 $F(x)=cases(e^(2x) & x<=0,e^(-2x) & x>0)$，$S$ 表示夹在 $x$ 轴与曲线 $y=F(x)$ 之间的面积. 对任何 $t>0$，$S_1(t)$ 表示矩形 $-t<=x<=t,0<=y<=F(t)$ 的面积. 求：

（Ⅰ）$S(t)=S-S_1(t)$ 的表达式；

（Ⅱ）$S(t)$ 的最小值.
]

#ezexam.question(label: n => [2005 数一 18、数二 19])[
已知函数 $f(x)$ 在 $[0,1]$ 上连续，在 $(0,1)$ 内可导，且 $f(0)=0,f(1)=1$. 证明：

（Ⅰ）存在 $xi in (0,1)$，使得 $f(xi)=1-xi$；

（Ⅱ）存在两个不同的点 $eta,zeta in (0,1)$，使得 $f'(eta)f'(zeta)=1$.
]

#ezexam.question(label: n => [2005 数三 10、数四 10])[
设 $f(x)=x sin x+cos x$，下列命题中正确的是
#choices([$f(0)$ 是极大值，$f(pi/2)$ 是极小值.],[$f(0)$ 是极小值，$f(pi/2)$ 是极大值.],[$f(0)$ 是极大值，$f(pi/2)$ 也是极大值.],[$f(0)$ 是极小值，$f(pi/2)$ 也是极小值.])
]

#ezexam.question(label: n => [2005 数四 18])[
求 $f(x,y)=x^2-y^2+2$ 在椭圆域 $D={(x,y)|x^2+y^2/4<=1}$ 上的最大值和最小值.
]

#ezexam.question(label: n => [2006 数二 19、数三 17、数四 17])[
证明：当 $0<a<b<pi$ 时，$b sin b+2cos b+pi b>a sin a+2cos a+pi a$.
]

#ezexam.question(label: n => [2007 数一 17])[
求函数 $f(x,y)=x^2+2y^2-x^2 y^2$ 在区域 $D={(x,y)|x^2+y^2<=4,y>=0}$ 上的最大值和最小值.
]

#ezexam.question(label: n => [2007 数一 19、数二 21])[
设函数 $f(x),g(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内具有二阶导数且存在相等的最大值，$f(a)=g(a),f(b)=g(b)$，证明：存在 $xi in (a,b)$，使得 $f''(xi)=g''(xi)$.
]

#ezexam.question(label: n => [2007 数三 5、数四 5])[
设某商品的需求函数为 $Q=160-2p$，其中 $Q,p$ 分别表示需求量和价格. 如果该商品需求弹性的绝对值等于1，则商品的价格是
#choices[10.][20.][30.][40.]
]

#ezexam.question(label: n => [2007 数三 17、数四 17])[
设函数 $y=y(x)$ 由方程 $y ln y-x+y=0$ 确定，试判断曲线 $y=y(x)$ 在点 $(1,1)$ 附近的凹凸性.
]

#ezexam.question(label: n => [2007 数三 19、数四 19])[
设函数 $f(x),g(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内二阶可导且存在相等的最大值，又 $f(a)=g(a),f(b)=g(b)$. 证明：

（Ⅰ）存在 $eta in (a,b)$，使得 $f(eta)=g(eta)$；

（Ⅱ）存在 $xi in (a,b)$，使得 $f''(xi)=g''(xi)$.
]

#ezexam.question(label: n => [2008 数二 12])[
曲线 $y=(x-5)x^(2/3)$ 的拐点坐标为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2008 数二 21、数四 17])[
求函数 $u=x^2+y^2+z^2$ 在约束条件 $z=x^2+y^2$ 和 $x+y+z=4$ 下的最大值与最小值.
]

#ezexam.question(label: n => [2009 数三 12])[
设某产品的需求函数为 $Q=Q(p)$，其对价格 $p$ 的弹性 $epsilon_p=0.2$，则当需求量为10000件时，价格增加1元会使产品收益增加 #fillin(len: 4em)[] 元.
]

#ezexam.question(label: n => [2009 数二 13])[
函数 $y=x^(2x)$ 在区间 $(0,1]$ 上的最小值为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2010 数三 3])[
设函数 $f(x),g(x)$ 具有二阶导数，且 $g''(x)<0$. 若 $g(x_0)=a$ 是 $g(x)$ 的极值，则 $f(g(x))$ 在 $x_0$ 取极大值的一个充分条件是
#choices([$f'(a)<0$.],[$f'(a)>0$.],[$f''(a)<0$.],[$f''(a)>0$.])
]

#ezexam.question(label: n => [2010 数三 11])[
设某商品的收益函数为 $R(p)$，收益弹性为 $1+p^3$，其中 $p$ 为价格，且 $R(1)=1$，则 $R(p)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2010 数三 12])[
若曲线 $y=x^3+a x^2+b x+1$ 有拐点 $(-1,0)$，则 $b=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2010 数三 17])[
求函数 $u=x y+2y z$ 在约束条件 $x^2+y^2+z^2=10$ 下的最大值和最小值.
]

#ezexam.question(label: n => [2010 数二 13])[
已知一个长方形的长 $l$ 以2 cm/s的速率增加，宽 $w$ 以3 cm/s的速率增加，则当 $l=12$ cm，$w=5$ cm时，它的对角线增加的速率为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2010 数二 21])[
设函数 $f(x)$ 在闭区间 $[0,1]$ 上连续，在开区间 $(0,1)$ 内可导，且 $f(0)=0,f(1)=1/3$. 证明：存在 $xi in(0,1/2),eta in(1/2,1)$，使得 $f'(xi)+f'(eta)=xi^2+eta^2$.
]

#ezexam.question(label: n => [2011 数一 1])[
曲线 $y=(x-1)(x-2)^2(x-3)^3(x-4)^4$ 的拐点是
#choices([$(1,0)$.],[$(2,0)$.],[$(3,0)$.],[$(4,0)$.])
]

#ezexam.question(label: n => [2011 数一 3])[
设函数 $f(x)$ 具有二阶连续导数，且 $f(x)>0,f'(0)=0$，则函数 $z=f(x)ln f(y)$ 在点 $(0,0)$ 处取得极小值的一个充分条件是
#choices([$f(0)>1,f''(0)>0$.],[$f(0)>1,f''(0)<0$.],[$f(0)<1,f''(0)>0$.],[$f(0)<1,f''(0)<0$.])
]

#ezexam.question(label: n => [2011 数一 17])[
求方程 $k arctan x-x=0$ 不同实根的个数，其中 $k$ 为参数.
]

#ezexam.question(label: n => [2011 数一 18、数二 19])[
（Ⅰ）证明：对任意的正整数 $n$，都有 $1/(n+1)<ln(1+1/n)<1/n$ 成立.
（Ⅱ）设 $a_n=1+1/2+dots+1/n-ln n(n=1,2,dots)$，证明数列 ${a_n}$ 收敛.
]

#ezexam.question(label: n => [2011 数三 18])[
证明方程 $4arctan x-x+(4pi)/3-sqrt(3)=0$ 恰有两个实根.
]

#ezexam.question(label: n => [2011 数二 5])[
设函数 $f(x),g(x)$ 均有二阶连续导数，满足 $f(0)>0,g(0)<0$，且 $f'(0)=g'(0)=0$，则函数 $z=f(x)g(y)$ 在点 $(0,0)$ 处取得极小值的一个充分条件是
#choices([$f''(0)<0,g''(0)>0$.],[$f''(0)<0,g''(0)<0$.],[$f''(0)>0,g''(0)>0$.],[$f''(0)>0,g''(0)<0$.])
]

#ezexam.question(label: n => [2011 数二 16])[
设函数 $y=y(x)$ 由参数方程
$ cases(x=1/3 t^3+t+1/3,y=1/3 t^3-t+1/3) $
确定，求 $y=y(x)$ 的极值和曲线 $y=y(x)$ 的凹凸区间及拐点.
]

#ezexam.question(label: n => [2012 数一 15、数二 20、数三 18])[
证明：$x ln((1+x)/(1-x))+cos x>=1+x^2/2 (-1<x<1)$.
]

#ezexam.question(label: n => [2012 数一 16、数二 16])[
求函数 $f(x,y)=x e^(-(x^2+y^2)/2)$ 的极值.
]

#ezexam.question(label: n => [2012 数三 17])[
某企业为生产甲、乙两种型号的产品投入的固定成本为10 000（万元）. 设该企业生产甲、乙两种产品的产量分别为 $x$（件）和 $y$（件），且这两种产品的边际成本分别为 $20+x/2$（万元/件）与 $6+y$（万元/件）.

（Ⅰ）求生产甲、乙两种产品的总成本函数 $C(x,y)$（万元）；

（Ⅱ）当总产量为50件时，甲、乙两种产品的产量各为多少时可使总成本最小？求最小成本；

（Ⅲ）求总产量为50件且总成本最小时甲产品的边际成本，并解释其经济意义.
]

#ezexam.question(label: n => [2013 数一 17])[
求函数 $f(x,y)=(y+x^3/3)e^(x+y)$ 的极值.
]

#ezexam.question(label: n => [2013 数一 18、数二 18])[
设 $f(x)$ 是区间 $[-1,1]$ 上具有二阶导数的奇函数，且 $f(1)=1$. 证明：

（Ⅰ）存在 $xi in (0,1)$，使得 $f'(xi)=1$；

（Ⅱ）存在 $eta in (-1,1)$，使得 $f''(eta)+f'(eta)=1$.
]

#ezexam.question(label: n => [2013 数三 18])[
设生产某商品的固定成本为60 000元，可变成本为20元/件，价格函数为 $p=60-Q/1000$（$p$ 是单价，单位：元；$Q$ 是销量，单位：件）. 已知产销平衡，求：

（Ⅰ）该商品的边际利润；

（Ⅱ）当 $p=50$ 时的边际利润，并解释其经济意义；

（Ⅲ）使得利润最大的定价 $p$.
]

#ezexam.question(label: n => [2013 数三 19])[
设函数 $f(x)$ 在 $[0,+infinity)$ 上可导，$f(0)=0$，且 $lim_(x->+infinity)f(x)=2$. 证明：

（Ⅰ）存在 $a>0$，使得 $f(a)=1$；

（Ⅱ）对（Ⅰ）中的 $a$，存在 $xi in (0,a)$，使得 $f'(xi)=1/a$.
]

#ezexam.question(label: n => [2014 数一 16])[
设函数 $y=f(x)$ 由方程 $y^3+x y^2+x^2 y+6=0$ 确定，求 $f(x)$ 的极值.
]

#ezexam.question(label: n => [2014 数三 9])[
设某商品的需求函数为 $Q=40-2P$（$P$ 为商品的价格），则该商品的边际收益为#fillin(len: 4em)[].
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
]

#ezexam.question(label: n => [2015 数三 17])[
为了实现利润最大化，厂商需要对某商品确定其定价模型. 设 $Q$ 为该商品的需求量，$p$ 为价格，$M C$ 为边际成本，$eta$ 为需求弹性（$eta>0$）.

（Ⅰ）证明定价模型为 $p=(M C)/(1-1/eta)$；

（Ⅱ）若该商品的成本函数为 $C(Q)=1600+Q^2$，需求函数为 $Q=40-p$，试由（Ⅰ）中的定价模型确定此商品的价格.
]

#ezexam.question(label: n => [2015 数二 17])[
已知函数 $f(x,y)$ 满足 $f''_(x y)(x,y)=2(y+1)e^x,f'_x(x,0)=(x+1)e^x,f(0,y)=y^2+2y$，求 $f(x,y)$ 的极值.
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
]

#ezexam.question(label: n => [2016 数三 16])[
设某商品的最大需求量为1200件，该商品的需求函数 $Q=Q(p)$，需求弹性 $eta=p/(120-p)$（$eta>0$），$p$ 为单价（万元）.

（Ⅰ）求需求函数的表达式；

（Ⅱ）求 $p=100$ 万元时的边际收益，并说明其经济意义.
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
]

#ezexam.question(label: n => [2016 数二 17])[
已知函数 $z=z(x,y)$ 由方程 $(x^2+y^2)z+ln z+2(x+y+1)=0$ 确定，求 $z=z(x,y)$ 的极值.
]

#ezexam.question(label: n => [2017 数一 17、数二 18])[
已知函数 $y(x)$ 由方程 $x^3+y^3-3x+3y-2=0$ 确定，求 $y(x)$ 的极值.
]

#ezexam.question(label: n => [2017 数一 18、数二 19])[
设函数 $f(x)$ 在区间 $[0,1]$ 上具有2阶导数，且 $f(1)>0$，$lim_(x->0^+)f(x)/x<0$. 证明：

（Ⅰ）方程 $f(x)=0$ 在区间 $(0,1)$ 内至少存在一个实根；

（Ⅱ）方程 $f(x)f''(x)+(f'(x))^2=0$ 在区间 $(0,1)$ 内至少存在两个不同实根.
]

#ezexam.question(label: n => [2017 数三 11])[
设生产某产品的平均成本 $overline(C)(Q)=1+e^(-Q)$，其中 $Q$ 为产量，则边际成本为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2017 数三 18])[
已知方程 $1/ln(1+x)-1/x=k$ 在区间 $(0,1)$ 内有实根，确定常数 $k$ 的取值范围.
]

#ezexam.question(label: n => [2018 数一 16、数二 19、数三 17])[
将长为 2 m 的铁丝分成三段，依次围成圆、正方形与正三角形. 三个图形的面积之和是否存在最小值？若存在，求出最小值.
]

#ezexam.question(label: n => [2018 数三 4])[
设某产品的成本函数 $C(Q)$ 可导，其中 $Q$ 为产量. 若产量为 $Q_0$ 时平均成本最小，则（　）.
#choices([$C'(Q_0)=0$], [$C'(Q_0)=C(Q_0)$], [$C'(Q_0)=Q_0 C(Q_0)$], [$Q_0 C'(Q_0)=C(Q_0)$])
]

#ezexam.question(label: n => [2018 数二 18])[
已知常数 $k>=ln 2-1$. 证明：$(x-1)(x-ln^2 x+2k ln x-1)>=0$.
]

#ezexam.question(label: n => [2019 数一 2])[
设函数 $f(x)=cases(x abs(x) & x<=0,x ln x & x>0)$，则 $x=0$ 是 $f(x)$ 的（　）.
#choices([可导点，极值点.],[不可导点，极值点.],[可导点，非极值点.],[不可导点，非极值点.])
]

#ezexam.question(label: n => [2019 数三 2])[
已知方程 $x^5-5x+k=0$ 有3个不同的实根，则 $k$ 的取值范围是（　）.
#choices([$(-infinity,-4)$.],[$(4,+infinity)$.],[${-4,4}$.],[$(-4,4)$.])
]

#ezexam.question(label: n => [2019 数三 10])[
曲线 $y=x sin x+2cos x$（$-pi/2<x<3pi/2$）的拐点坐标为#fillin[].
]

#ezexam.question(label: n => [2019 数二 15、数三 15])[
已知函数 $f(x)=cases(x^(2x) & x>0,x e^x+1 & x<=0)$，求 $f'(x)$，并求 $f(x)$ 的极值.
]

#ezexam.question(label: n => [2019 数二 2])[
曲线 $y=x sin x+2cos x$（$-pi/2<x<2pi$）的拐点是（　）.
#choices([$(0,2)$.],[$(pi,-2)$.],[$(pi/2,pi/2)$.],[$(3pi/2,-3pi/2)$.])
]

#ezexam.question(label: n => [2020 数一 15、数二 17、数三 16])[
求函数 $f(x,y)=x^3+8y^3-x y$ 的极值.
]

#ezexam.question(label: n => [2020 数一 19、数三 19])[
设函数 $f(x)$ 在区间 $[0,2]$ 上具有连续导数，$f(0)=f(2)=0$，$M=max_(x in [0,2])abs(f(x))$. 证明：

（1）存在 $xi in (0,2)$，使得 $abs(f'(xi))>=M$；

（2）若对任意的 $x in (0,2)$，$abs(f'(x))<=M$，则 $M=0$.
]

#ezexam.question(label: n => [2020 数三 11])[
设某厂家生产某产品的产量为 $Q$，成本 $C(Q)=100+13Q$，该产品的单价为 $p$，需求量 $q(p)=800/(p+3)-2$，则该厂家获得最大利润时的产量为#fillin[].
]

#ezexam.question(label: n => [2021 数一 1、数二 2、数三 2])[
函数 $f(x)=cases((e^x-1)/x & x!=0,1 & x=0)$ 在 $x=0$ 处（　）.
#choices([连续且取得极大值.],[连续且取得极小值.],[可导且导数等于零.],[可导且导数不为零.])
]

#ezexam.question(label: n => [2021 数一 19])[
已知曲线 $C:cases(x^2+2y^2-z=6,4x+2y+z=30)$，求 $C$ 上的点到 $x O y$ 坐标面距离的最大值.
]

#ezexam.question(label: n => [2021 数三 18])[
求函数 $f(x,y)=2ln abs(x)+((x-1)^2+y^2)/(2x^2)$ 的极值.
]

#ezexam.question(label: n => [2021 数二 3])[
有一圆柱体底面半径与高随时间变化的速率分别为 $2$ cm/s、$-3$ cm/s. 当底面半径为10 cm、高为5 cm时，圆柱体的体积与表面积随时间变化的速率分别为（　）.
#choices([$125pi$ cm³/s、$40pi$ cm²/s.],[$125pi$ cm³/s、$-40pi$ cm²/s.],[$-100pi$ cm³/s、$40pi$ cm²/s.],[$-100pi$ cm³/s、$-40pi$ cm²/s.])
]

#ezexam.question(label: n => [2022 数三 2])[
已知 $a_n=root(n,n)-(-1)^n/n$（$n=1,2,dots$），则数列 $a_n$（　）.
#choices([有最大值，有最小值.],[有最大值，没有最小值.],[没有最大值，有最小值.],[没有最大值，没有最小值.])
]

#ezexam.question(label: n => [2022 数二 3])[
设函数 $f(x)$ 在 $x=x_0$ 处具有2阶导数，则（　）.
#choices([当 $f(x)$ 在 $x_0$ 的某邻域内单调增加时，$f'(x_0)>0$.],[当 $f'(x_0)>0$ 时，$f(x)$ 在 $x_0$ 的某邻域内单调增加.],[当 $f(x)$ 在 $x_0$ 的某邻域内是凹函数时，$f''(x_0)>0$.],[当 $f''(x_0)>0$ 时，$f(x)$ 在 $x_0$ 的某邻域内是凹函数.])
]

#ezexam.question(label: n => [2023 数一 18])[
求函数 $f(x,y)=(y-x^2)(y-x^3)$ 的极值.
]

#ezexam.question(label: n => [2023 数一 20、数二 21、数三 20])[
设函数 $f(x)$ 在 $[-a,a]$ 上具有2阶连续导数. 证明：

（1）若 $f(0)=0$，则存在 $xi in (-a,a)$，使 $f''(xi)=(f(a)+f(-a))/a^2$；

（2）若 $f(x)$ 在 $(-a,a)$ 内取得极值，则存在 $eta in (-a,a)$，使 $abs(f''(eta))>=abs(f(a)-f(-a))/(2a^2)$.
]

#ezexam.question(label: n => [2023 数三 17])[
已知可导函数 $y=y(x)$ 满足 $a e^x+y^2+y-ln(1+x)cos y+b=0$，且 $y(0)=0,y'(0)=0$.

（1）求 $a,b$ 的值；

（2）判断 $x=0$ 是否为 $y(x)$ 的极值点.
]

#ezexam.question(label: n => [2023 数二 7])[
设函数 $f(x)=(x^2+a)e^x$. 若 $f(x)$ 没有极值点，但曲线 $y=f(x)$ 有拐点，则 $a$ 的取值范围是（　）.
#choices([$[0,1)$.],[${a | a>=1}$.],[$[1,2)$.],[${a | a>=2}$.])
]

#ezexam.question(label: n => [2023 数二 18])[
求函数 $f(x,y)=x e^(cos y)+x^2/2$ 的极值.
]

#ezexam.question(label: n => [2024 数二 12、数三 13])[
函数 $f(x,y)=2x^3-9x^2-6y^4+12x+24y$ 的极值点是#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2024 数三 14])[
某产品的价格函数为 $p=cases(25-0.25Q&Q<=20,35-0.75Q&Q>20)$（$p$ 为单价，单位：万元；$Q$ 为产量，单位：件），总成本函数为 $C=150+5Q+0.25Q^2$（万元），则经营该产品可获得的最大利润为#fillin(len: 4em)[]（万元）.
]

#ezexam.question(label: n => [2024 数三 19])[
设 $t>0$，平面有界区域 $D$ 由曲线 $y=x e^(-2x)$ 与直线 $x=t$，$x=2t$ 及 $x$ 轴围成，$D$ 的面积为 $S(t)$，求 $S(t)$ 的最大值.
]

#ezexam.question(label: n => [2025 数二 18、数三 18])[
设函数 $f(x)$ 在 $x=0$ 处连续，且 $lim_(x->0) (x f(x)-e^(2sin x)+1)/(ln(1+x)+ln(1-x))=-3$，证明 $f(x)$ 在 $x=0$ 处可导，并求 $f'(0)$.
]

#ezexam.question(label: n => [2026 数一 3、数二 5])[
设函数 $f(x)$ 在区间 $[-1,1]$ 上有定义，则（　）.
#choices([当 $f(x)$ 在 $(-1,0)$ 单调递减，在 $(0,1)$ 单调递增时，$f(0)$ 是极小值.],[当 $f(0)$ 是极小值时，$f(x)$ 在 $(-1,0)$ 单调递减，在 $(0,1)$ 单调递增.],[当 $f(x)$ 的图形在 $[-1,1]$ 是凹的时，$(f(x)-f(1))/(x-1)$ 在 $[-1,1)$ 单调递增.],[当 $(f(x)-f(1))/(x-1)$ 在 $[-1,1)$ 单调递增时，$f(x)$ 的图形在 $[-1,1]$ 是凹的.])
]

#ezexam.question(label: n => [2026 数一 17、数二 19、数三 19])[
求函数 $f(x,y)=(2x^2-y^2)e^x$ 的极值.
]
