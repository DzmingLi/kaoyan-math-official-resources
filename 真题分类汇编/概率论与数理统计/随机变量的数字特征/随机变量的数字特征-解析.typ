#import "../../template.typ": collection
#show: collection.with(title: "随机变量的数字特征分类汇编", subject: "随机变量的数字特征")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：随机变量的数字特征

#ezexam.question(label: n => [1987 数一 9（3）])[
已知连续随机变量 $X$ 的概率密度函数为 $f(x)=1/sqrt(pi) e^(-x^2+2x-1)$，则 $X$ 的数学期望为 #fillin(len: 4em)[]，$X$ 的方差为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由
$ f(x)=frac(1,sqrt(pi))e^(-x^2+2x-1)=frac(1,sqrt(2pi)dot sqrt(frac(1,2)))e^(-frac((x-1)^2,2(sqrt(frac(1,2)))^2)), $
知 $X$ 服从正态分布 $N(1,frac(1,2))$，所以 $E(X)=1,D(X)=frac(1,2)$.
]
]

#ezexam.question(label: n => [1987 数三 十六])[
设 $X tilde f(x)=cases(x/a^2 e^(-x^2/(2a^2)) & x>0,0 & x<=0)$，求随机变量 $Y=1/X$ 的期望 $E(Y)$.
#ezexam.solution(show-number: false)[
解　$ E(Y)=E(1/X)=integral_(-infinity)^(+infinity) 1/x f(x)dif x=integral_0^(+infinity) 1/a^2 e^(-x^2/(2a^2))dif x $
$ =1/(2a^2)integral_(-infinity)^(+infinity)e^(-x^2/(2a^2))dif x $
$ =sqrt(2pi)a/(2a^2)integral_(-infinity)^(+infinity)1/(sqrt(2pi)a)e^(-x^2/(2a^2))dif x=sqrt(2pi)/(2a). $

注　此处用到泊松积分 $integral_0^(+infinity)e^(-x^2)dif x=1/2 sqrt(pi)$.
]
]

#ezexam.question(label: n => [1987 数四 十五])[
设随机变量 $X$ 概率分布为 $P(X=1)=0.2,P(X=2)=0.3,P(X=3)=0.5$.

（1）写出其分布函数；

（2）求 $X$ 的期望与方差.
#ezexam.solution(show-number: false)[
由题设，当 $x<1$ 时，$F(x)=P(X<=x)=0$；

$1<=x<2$ 时，$F(x)=P(X<=x)=P(X=1)=0.2$；

$2<=x<3$ 时，$F(x)=P(X<=x)=P(X=1)+P(X=2)=0.5$；

$x>=3$ 时，$F(x)=P(X<=x)=P(X=1)+P(X=2)+P(X=3)=1$. 故分布函数
$ F(x)=cases(0 & x<1,0.2 & 1<=x<2,0.5 & 2<=x<3,1 & x>=3). $

（2）
$ E X=1P(X=1)+2P(X=2)+3P(X=3)=1 times 0.2+2 times 0.3+3 times 0.5=2.3. $
而
$ E(X^2)=1^2 P(X=1)+2^2 P(X=2)+3^2 P(X=3)=1 times 0.2+4 times 0.3+9 times 0.5=5.9. $
从而 $D X=E(X^2)-(E X)^2=5.9-2.3^2=0.61$.
]
]

#ezexam.question(label: n => [1988 数一 11（3）])[
设随机变量 $X$ 服从均值为10，均方差为0.02的正态分布，已知
$ Phi(x)=integral_(-infinity)^x 1/sqrt(2pi)e^(-u^2/2)dif u, quad Phi(2.5)=0.9938, $
则 $X$ 落在区间 $(9.95,10.05)$ 内的概率为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由题设，$X tilde N(10,0.02^2)$，从而 $frac(X-10,0.02) tilde N(0,1)$. 因此所求概率为
$ P{9.95<X<10.05}&=P{frac(9.95-10,0.02)<frac(X-10,0.02)<frac(10.05-10,0.02)} \
&=P{-2.5<frac(X-10,0.02)<2.5} \
&=Phi(2.5)-Phi(-2.5) \
&=Phi(2.5)-[1-Phi(2.5)]=2Phi(2.5)-1=0.9876. $
]
]

#ezexam.question(label: n => [1988 数四 十五])[
设十只同种电器元件中有两只废品，装配仪器时，从这批元件中任取一只，若是废品，则扔掉重新任取一只，若仍是废品，则扔掉再取一只，求：在取到正品之前，已取出的废品数 $X$ 的概率分布、数学期望及方差.
#ezexam.solution(show-number: false)[
在求离散型随机变量的分布列时，考虑确定这个随机变量的可能取值和取这些值的概率. 设在取到正品之前，已取出 $X$ 只废品. 由题意知 $X$ 可能取的值为 $0,1,2$，可得
$ P(X=0)=frac(8,10)=frac(4,5),quad P(X=1)=frac(2,10)times frac(8,9)=frac(8,45), $
$ P(X=2)=frac(2,10)times frac(1,9)times frac(8,8)=frac(1,45). $
且
$ E X=0 dot P(X=0)+1 dot P(X=1)+2 dot P(X=2)=frac(8,45)+2times frac(1,45)=frac(2,9). $
而
$ E X^2=0^2 P(X=0)+1^2 P(X=1)+2^2 P(X=2)=frac(8,45)+4times frac(1,45)=frac(4,15). $
从而 $D X=E X^2-(E X)^2=frac(4,15)-(frac(2,9))^2=frac(88,405)$.
]
]

#ezexam.question(label: n => [1989 数一 11])[
设随机变量 $X$ 与 $Y$ 独立，且 $X$ 服从均值为1，标准差（均方差）为 $sqrt(2)$ 的正态分布，而 $Y$ 服从标准正态分布. 试求随机变量 $Z=2X-Y+3$ 的概率密度函数.
#ezexam.solution(show-number: false)[
独立正态随机变量的线性组合仍为正态随机变量. 由题设，
$ E Z=2E X-E Y+3=5, quad D Z=2^2 D X+D Y=9. $
故 $Z~N(5,9)$，其概率密度为
$ f_Z(z)=frac(1,3sqrt(2pi))e^(-(z-5)^2/18), quad -infinity<z<+infinity. $
]
]

#ezexam.question(label: n => [1989 数三 10])[
已知随机变量 $X$ 和 $Y$ 的联合密度为
$ f(x,y)=cases(e^(-(x+y)) & (0<x<+infinity,0<y<+infinity),0 & "其他"), $
试求：（1）$P{X<Y}$；（5分）

（2）$E(X Y)$.（2分）
#ezexam.solution(show-number: false)[
（1）
$ P{X<Y}&=integral integral_(x<y)f(x,y)dif x dif y \
&=integral_0^infinity dif y integral_0^y e^(-x-y)dif x \
&=integral_0^infinity e^(-y)(1-e^(-y))dif y=1/2. $
（2）
$ E(X Y)&=integral_(-infinity)^infinity integral_(-infinity)^infinity x y f(x,y)dif x dif y \
&=integral_0^infinity integral_0^infinity x y e^(-x-y)dif x dif y \
&=integral_0^infinity x e^(-x)dif x integral_0^infinity y e^(-y)dif y=1. $
]
]

#ezexam.question(label: n => [1989 数四 9])[
已知随机变量 $X$ 和 $Y$ 的联合概率分布为
#table(columns: (1.6fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), stroke: 0.4pt, [$(x,y)$], [$(0,0)$], [$(0,1)$], [$(1,0)$], [$(1,1)$], [$(2,0)$], [$(2,1)$], [$P{X=x,Y=y}$], [0.10], [0.15], [0.25], [0.20], [0.15], [0.15])

试求：（1）$X$ 的概率分布；（3分）

（2）$X+Y$ 的概率分布；（3分）

（3）$Z=sin(pi(X+Y)/2)$ 的数学期望.（2分）
#ezexam.solution(show-number: false)[
（1）$X$ 的可能值为 $0,1,2$，
$ P{X=0}=P{X=0,Y=0}+P{X=0,Y=1}=0.10+0.15=0.25, $
$ P{X=1}=P{X=1,Y=0}+P{X=1,Y=1}=0.25+0.20=0.45, $
$ P{X=2}=P{X=2,Y=0}+P{X=2,Y=1}=0.15+0.15=0.30. $
即 $X~mat(0,1,2;0.25,0.45,0.30)$.
（2）$X+Y$ 的可能值为 $0,1,2,3$，
$ P{X+Y=0}=P{X=0,Y=0}=0.10, $
$ P{X+Y=1}=P{X=0,Y=1}+P{X=1,Y=0}=0.15+0.25=0.40, $
$ P{X+Y=2}=P{X=1,Y=1}+P{X=2,Y=0}=0.20+0.15=0.35, $
$ P{X+Y=3}=P{X=2,Y=1}=0.15. $
即 $X+Y~mat(0,1,2,3;0.10,0.40,0.35,0.15)$.
（3）
$ E Z&=E[sin(frac(pi,2)(X+Y))] \
&=0.10sin 0+0.40sin(pi/2)+0.35sin pi+0.15sin(3pi/2) \
&=0.40-0.15=0.25. $
]
]

#ezexam.question(label: n => [1990 数一 10（3）])[
已知离散型随机变量 $X$ 服从参数为2的泊松（Poisson）分布，即 $P{X=k}=(2^k e^(-2))/(k!),k=0,1,2,dots$，则随机变量 $Z=3X-2$ 的数学期望 $E(Z)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$X$ 服从参数为 $lambda=2$ 的泊松分布，所以 $E(X)=2$. 因此
$ E(Z)=E(3X-2)=3E(X)-2=3times 2-2=4. $
]
]

#ezexam.question(label: n => [1990 数一 11])[
设二维随机变量 $(X,Y)$ 在区域：$0<x<1,abs(y)<x$ 内服从均匀分布，求关于 $X$ 的边缘概率密度函数及随机变量 $Z=2X+1$ 的方差 $D(Z)$.
#ezexam.solution(show-number: false)[
记 $D$ 为 $x O y$ 平面上以 $O(0,0),A(1,1),B(1,-1)$ 为顶点的三角形，如图.
#align(center)[#image("assets/1990-数一-1990-数学一-联合分布区域.svg",width:42mm)]
由均匀分布，联合密度为
$ f(x,y)=cases(1 & 0<x<1 quad |y|<x,0 & "其他"). $
当 $0<x<1$ 时，
$ f_X(x)=integral_(-infinity)^infinity f(x,y)dif y=integral_(-x)^x 1dif y=2x. $
因此
$ f_X(x)=cases(2x & 0<x<1,0 & "其他"). $
于是
$ D(Z)&=4D(X)=4[E(X^2)-E(X)^2] \
&=4[integral_(-infinity)^infinity x^2 f_X(x)dif x-(integral_(-infinity)^infinity x f_X(x)dif x)^2] \
&=4[integral_0^1 2x^3 dif x-(integral_0^1 2x^2 dif x)^2]=4(frac(1,2)-frac(4,9))=frac(2,9). $
]
]

#ezexam.question(label: n => [1990 数四 2（5）])[
已知随机变量 $X$ 服从二项分布，且 $E(X)=2.4,D(X)=1.44$，则二项分布的参数 $n,p$ 的值为（　）.
#choices([$n=4,p=0.6$],[$n=6,p=0.4$],[$n=8,p=0.3$],[$n=24,p=0.1$])
#ezexam.solution(show-number: false)[
根据公式 $E(X)=n p,D(X)=n p(1-p)$，可得方程组
$ cases(n p=2.4,n p(1-p)=1.44). $
解得 $n=6,p=0.4$，故选 B.
]
]

#ezexam.question(label: n => [1991 数五 十三])[
一汽车沿一街道行驶，需要通过三个均设有红绿信号灯的路口，每个信号灯为红或绿与其他信号灯为红或绿相互独立，且红绿两种信号显示的时间相等，以 $X$ 表示该汽车首次遇到红灯前已通过的路口的个数.

（1）求 $X$ 的概率分布.

（2）求 $E(1/(1+X))$.
#ezexam.solution(show-number: false)[
（1）由题意 $X$ 可能取0、1、2、3. 把各路口遇到红灯的事件记为 $A_i$（$i=1,2,3$），这些事件相互独立，且概率均为 $1/2$. 于是
$ P(X=0)=1/2, quad P(X=1)=1/4, quad P(X=2)=1/8, quad P(X=3)=1/8. $
最后一项表示三个路口全为绿灯.

（2）由离散随机变量函数的期望公式，
$ E(1/(1+X))=1/2+1/2 dot 1/4+1/3 dot 1/8+1/4 dot 1/8=67/96. $
]
]

#ezexam.question(label: n => [1991 数四 2（5）])[
对于任意两个随机变量 $X$ 和 $Y$，若 $E(X Y)=E X dot E Y$，则
#choices([$D(X Y)=D X dot D Y$.],[$D(X+Y)=D X+D Y$.],[$X$ 和 $Y$ 独立.],[$X$ 和 $Y$ 不独立.])
#ezexam.solution(show-number: false)[
*B.* 由条件知 $op("cov")(X,Y)=0$. 利用方差公式 $D(X+Y)=D X+D Y+2op("cov")(X,Y)$，得B项. 不相关本身不能判定是否独立（按题目通常约定，所涉及的矩存在）.
]
]

#ezexam.question(label: n => [1991 数四 十三])[
假设随机变量 $X$ 和 $Y$ 在圆域 $x^2+y^2<=r^2$ 上服从联合均匀分布.

（1）求 $X$ 和 $Y$ 的相关系数 $rho$；

（2）问 $X$ 和 $Y$ 是否独立？
#ezexam.solution(show-number: false)[
联合密度为 $p(x,y)=1/(pi r^2)$（圆域内），圆域外为0. 边缘密度分别为
$ p_1(x)=2/(pi r^2)sqrt(r^2-x^2) quad (abs(x)<=r), $
$ p_2(y)=2/(pi r^2)sqrt(r^2-y^2) quad (abs(y)<=r), $
在相应区间外为0. 由对称性 $E X=E Y=0$，且
$ op("cov")(X,Y)=E(X Y)=1/(pi r^2)integral.double_(x^2+y^2<=r^2)x y dif x dif y=0. $
所以 $rho=0$. 但是联合密度不等于边缘密度之积，例如在正方形内而圆外的区域，前者为0而后者为正，故 $X,Y$ 不独立.
]
]

#ezexam.question(label: n => [1992 数一 10（2）])[
设随机变量 $X$ 服从参数为1的指数分布，则数学期望 $E(X+e^(-2X))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由题意，$f(x)=cases(e^(-x) & x>0,0 & x<=0)$. 因此
$ E(X+e^(-2X))=E X+E(e^(-2X))=1+integral_0^(+infinity)e^(-2x)e^(-x)dif x=frac(4,3). $
]
]

#ezexam.question(label: n => [1992 数三 十三])[
一台设备由三大部分构成，在设备运转中各部件需要调整的概率相应为0.10，0.20和0.30. 假设各部件的状态相互独立，以 $X$ 表示同时需要调整的部件数，试求 $X$ 的数学期望 $E(X)$ 和方差 $D(X)$.
#ezexam.solution(show-number: false)[
解法一：设 $A_i$ 表示第 $i$ 部件需要调整，则概率依次为 $0.1,0.2,0.3$. $X$ 可取 $0,1,2,3$，由独立性，
$ P{X=0}&=0.9times 0.8times 0.7=0.504, \
P{X=1}&=0.1times 0.8times 0.7+0.9times 0.2times 0.7+0.9times 0.8times 0.3=0.398, \
P{X=2}&=0.1times 0.2times 0.7+0.1times 0.8times 0.3+0.9times 0.2times 0.3=0.092, \
P{X=3}&=0.1times 0.2times 0.3=0.006. $
于是
$ E X=0.398+2times 0.092+3times 0.006=0.6, $
$ D X=0.398+4times 0.092+9times 0.006-0.6^2=0.46. $
解法二：令 $X_i=cases(1 & "第" i "部件需要调整",0 & "否则")$，则 $X=X_1+X_2+X_3$，且三者相互独立、各服从 0—1 分布，故
$ E X_i=p_i, quad D X_i=p_i(1-p_i). $
所以 $E X=0.1+0.2+0.3=0.6$，$D X=0.09+0.16+0.21=0.46$. 注：先求分布再求期望、方差容易想到；分解随机变量并利用数字特征的性质计算比较简单.
]
]

#ezexam.question(label: n => [1992 数四 十四])[
一台设备由三大部分构成，在设备运转中各部件需要调整的概率相应为0.10，0.20和0.30. 假设各部件的状态相互独立，以 $X$ 表示同时需要调整的部件数，试求 $X$ 的概率分布、数学期望 $E(X)$ 和方差 $D(X)$.
#ezexam.solution(show-number: false)[
解法一：设 $A_i$ 表示第 $i$ 部件需要调整，则概率依次为 $0.1,0.2,0.3$. $X$ 可取 $0,1,2,3$，由独立性，
$ P{X=0}&=0.9times 0.8times 0.7=0.504, \
P{X=1}&=0.1times 0.8times 0.7+0.9times 0.2times 0.7+0.9times 0.8times 0.3=0.398, \
P{X=2}&=0.1times 0.2times 0.7+0.1times 0.8times 0.3+0.9times 0.2times 0.3=0.092, \
P{X=3}&=0.1times 0.2times 0.3=0.006. $
于是
$ E X=0.398+2times 0.092+3times 0.006=0.6, $
$ D X=0.398+4times 0.092+9times 0.006-0.6^2=0.46. $
解法二：令 $X_i=cases(1 & "第" i "部件需要调整",0 & "否则")$，则 $X=X_1+X_2+X_3$，且三者相互独立、各服从 0—1 分布，故
$ E X_i=p_i, quad D X_i=p_i(1-p_i). $
所以 $E X=0.1+0.2+0.3=0.6$，$D X=0.09+0.16+0.21=0.46$. 注：先求分布再求期望、方差容易想到；分解随机变量并利用数字特征的性质计算比较简单.
]
]

#ezexam.question(label: n => [1993 数一 11])[
设随机变量 $X$ 的概率分布密度为 $f(x)=1/2 e^(-abs(x))$，$-infinity<x<+infinity$.

（1）求 $X$ 的数学期望 $E X$ 和方差 $D X$.

（2）求 $X$ 与 $abs(X)$ 的协方差，并问 $X$ 与 $abs(X)$ 是否不相关？

（3）问 $X$ 与 $abs(X)$ 是否相互独立？为什么？
#ezexam.solution(show-number: false)[
（1）由对称性，$E X=0$，且 $D X=E X^2=integral_0^infinity x^2 e^(-x)dif x=2$.

（2）$op("Cov")(X,abs(X))=E(X abs(X))-E X dot E abs(X)=0$，因为 $x abs(x)f(x)$ 为奇函数. 因此二者不相关.

（3）不独立. 任取 $a>0$，事件 $abs(X)<a$ 包含于 $X<a$，且其概率为正，而 $P(X<a)<1$. 所以
$ P(X<a,abs(X)<a)=P(abs(X)<a)>P(X<a)P(abs(X)<a), $
不满足独立性条件.
]
]

#ezexam.question(label: n => [1993 数五 10])[
设随机变量 $X$ 和 $Y$ 独立，都在区间 $[1,3]$ 上服从均匀分布；引进事件 $A=\{X<=a\}$、$B=\{Y>a\}$.

（1）已知 $P(A∪B)=7/9$，求常数 $a$.

（2）求 $1/X$ 的数学期望.
#ezexam.solution(show-number: false)[
（1）记 $p=P(A)$，则 $P(B)=1-p$，由独立性得 $P(A∪B)=1-p(1-p)=7/9$，解得 $p=1/3$ 或 $2/3$. 又 $p=(a-1)/2$，所以 $a=5/3$ 或 $7/3$.

（2）$E(1/X)=1/2 integral_1^3 dif x/x=1/2 ln 3$.
]
]

#ezexam.question(label: n => [1993 数四 10])[
设随机变量 $X$ 和 $Y$ 同分布，$X$ 的概率密度为
$ f(x)=cases(3/8 x^2 & 0<x<2, 0 & "其他"). $
（1）已知事件 $A=\{X>a\}$ 和 $B=\{Y>a\}$ 独立，且 $P(A∪B)=3/4$，求常数 $a$；

（2）求 $1/X^2$ 的数学期望.
#ezexam.solution(show-number: false)[
（1）记 $p=P(A)=P(B)$，由独立性得 $2p-p^2=3/4$，取 $0<=p<=1$ 内的根 $p=1/2$. 于是
$ P(X>a)=integral_a^2 3/8 x^2 dif x=1-a^3/8=1/2, $
故 $a=root(3,4)$.

（2）$E(1/X^2)=integral_0^2 (1/x^2) dot (3/8 x^2)dif x=3/4$.
]
]

#ezexam.question(label: n => [1994 数一 11])[
已知随机变量 $(X,Y)$ 服从二维正态分布，且 $X$ 和 $Y$ 分别服从正态分布 $N(1,3^2)$ 和 $N(0,4^2)$，$X$ 与 $Y$ 的相关系数 $rho_(X Y)=-1/2$. 设 $Z=X/3+Y/2$.

（1）求 $Z$ 的数学期望 $E Z$ 和方差 $D Z$；

（2）求 $X$ 与 $Z$ 的相关系数 $rho_(X Z)$；

（3）问 $X$ 与 $Z$ 是否相互独立？为什么？
#ezexam.solution(show-number: false)[
（1）$E Z=1/3$.$op("Cov")(X,Y)=-6$，故 $D Z=9/9+16/4+2(-6)/6=3$.

（2）$op("Cov")(X,Z)=9/3-6/2=0$，故 $rho_(X Z)=0$.

（3）$(X,Z)$ 仍为二维正态随机变量，不相关即独立，故 $X$ 与 $Z$ 相互独立.
]
]

#ezexam.question(label: n => [1994 数四 12、数五 12])[
假设由自动线加工的某种零件的内径 $X$（毫米）服从正态分布 $N(mu,1)$，内径小于10或大于12的为不合格品，其余为合格品. 销售每件合格品获利，每件不合格品亏损. 销售利润 $T$（元）与内径 $X$ 的关系为
$ T=cases(-1 & quad X<10,20 & quad 10<=X<=12,-5 & quad X>12). $
问平均内径 $mu$ 取何值时，销售一个零件的平均利润最大？
#ezexam.solution(show-number: false)[
设标准正态分布函数及密度分别为 $Phi,phi$，则 $E T=25Phi(12-mu)-21Phi(10-mu)-5$. 求导得 $(dif E T)/(dif mu)=-25phi(12-mu)+21phi(10-mu)$. 令其为零，解得 $mu_0=11-1/2 ln(25/21)≈10.9$. 导数在此点左侧为正、右侧为负，故平均内径取该值时平均利润最大.
]
]

#ezexam.question(label: n => [1995 数MBA 1（7）])[
某射手独立地射击10次，每次命中的概率为0.60. 设命中次数为 $X$，则 $E X^2=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$X∼op("B")(10,0.6)$，故 $E X=6$、$D X=2.4$，从而 $E X^2=D X+(E X)^2=38.4$.
]
]

#ezexam.question(label: n => [1995 数五 1（5）])[
设随机变量 $X$ 的概率密度为 $f(x)=cases(1+x & quad -1<=x<=0,1-x & quad 0<x<=1,0 & quad "其他")$，则 $D X=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
密度为偶函数，故 $E X=0$，$D X=E X^2=2integral_0^1 x^2(1-x)dif x=1/6$.
]
]

#ezexam.question(label: n => [1995 数四 2（4）])[
设随机变量 $X,Y$ 独立同分布. 记 $U=X-Y$，$V=X+Y$，则随机变量 $U,V$ 必然（　）.
#choices[不独立][独立][相关系数不为零][相关系数为零]
#ezexam.solution(show-number: false)[
D. 由独立同分布，$op("Cov")(X-Y,X+Y)=D X-D Y=0$，所以相关系数为零.
]
]

#ezexam.question(label: n => [1996 数一 11])[
设 $xi,eta$ 相互独立且服从同一分布，已知 $P(xi=i)=1/3$（$i=1,2,3$）. 又设 $X=max(xi,eta)$，$Y=min(xi,eta)$.

（1）写出二维随机变量 $(X,Y)$ 的分布律；

#table(columns:4,[$Y ∖ X$],[1],[2],[3],[1],[],[],[],[2],[],[],[],[3],[],[],[])

（2）求 $E(X)$.
#ezexam.solution(show-number: false)[
（1）对角线事件概率为 $1/9$，$y<x$ 时由两个等可能的有序对组成，概率为 $2/9$；$y>x$ 时为0.
#table(columns:4,[$Y ∖ X$],[1],[2],[3],[1],[$1/9$],[$2/9$],[$2/9$],[2],[0],[$1/9$],[$2/9$],[3],[0],[0],[$1/9$])

（2）$X$ 的概率分别为 $1/9,3/9,5/9$，故 $E X=(1+6+15)/9=22/9$.
]
]

#ezexam.question(label: n => [1996 数四 11、数五 11])[
假设一部机器在一天内发生故障的概率为0.2，发生故障时全天停止工作. 若一周5个工作日里无故障，可获利润10万元；发生一次故障仍可获利润5万元；发生二次故障所获利润0元；发生三次或三次以上故障就要亏损2万元. 求一周内期望利润.
#ezexam.solution(show-number: false)[
按各日故障独立的二项分布模型，故障天数 $X∼B(5,0.2)$. 有 $P(X=0)=0.32768$、$P(X=1)=0.4096$、$P(X=2)=0.2048$、$P(X>=3)=0.05792$. 故以万元计，期望利润为
$ E Y=10 times 0.32768+5 times 0.4096-2 times 0.05792=5.20896. $
]
]

#ezexam.question(label: n => [1997 数一 2（5）])[
设两个相互独立的随机变量 $X$ 和 $Y$ 的方差分别为4和2，则随机变量 $3X-2Y$ 的方差是（　）.
#choices[8][16][28][44]
#ezexam.solution(show-number: false)[
D. 由独立性，$D(3X-2Y)=9D X+4D Y=36+8=44$.
]
]

#ezexam.question(label: n => [1997 数一 9])[
从学校乘汽车到火车站的途中有3个交通岗. 假设在各个交通岗遇到红灯的事件相互独立，且概率都是 $2/5$. 设 $X$ 为途中遇到红灯的次数，求随机变量 $X$ 的分布律、分布函数和数学期望.
#ezexam.solution(show-number: false)[
有 $X∼B(3,2/5)$，分布律为
$ mat(X,0,1,2,3;P,27/125,54/125,36/125,8/125). $
分布函数为
$ F(x)=cases(0 & quad x<0,27/125 & quad 0<=x<1,81/125 & quad 1<=x<2,117/125 & quad 2<=x<3,1 & quad x>=3). $
数学期望 $E X=3 times 2/5=6/5$.
]
]

#ezexam.question(label: n => [1997 数三 12])[
游客乘电梯从底层到电视塔顶层观光；电梯于每个整点的第5分钟、25分钟和55分钟从底层起行. 假设一游客在早八点的第 $X$ 分钟到达底层候梯处，且 $X$ 在 $[0,60]$ 上均匀分布. 求该游客等候时间的数学期望.
#ezexam.solution(show-number: false)[
记等候时间为 $Y$（分钟），有
$ Y=cases(5-X & quad 0<=X<=5,25-X & quad 5<X<=25,55-X & quad 25<X<=55,65-X & quad 55<X<=60). $
因此
$ E Y=1/60 [integral_0^5 (5-x)dif x+integral_5^25 (25-x)dif x $
$ +integral_25^55 (55-x)dif x+integral_55^60 (65-x)dif x]=35/3≈11.67. $
平均等候时间为 $35/3$ 分钟.
]
]

#ezexam.question(label: n => [1997 数三 十三])[
两台同样自动记录仪，每台无故障工作的时间服从参数为5的指数分布；首先开动其中一台，当其发生故障时停用，而另一台自行开动. 试求两台记录仪无故障工作的总时间 $T$ 的概率密度 $f(t)$、数学期望和方差.
#ezexam.solution(show-number: false)[
按两台记录仪寿命独立的模型，设 $T=X_1+X_2$，两寿命均服从参数为5的指数分布. 用卷积公式，$t>0$ 时
$ f(t)=integral_0^t 5e^(-5x)5e^(-5(t-x))dif x=25t e^(-5t). $
故 $f(t)=cases(25t e^(-5t) & quad t>0,0 & quad t<=0)$，且
$ E T=1/5+1/5=2/5, quad D T=1/25+1/25=2/25. $
]
]

#ezexam.question(label: n => [1997 数四 2（5）])[
设 $X$ 是一随机变量，$E X=mu$、$D X=sigma^2$（$mu,sigma>0$ 为常数），则对任意常数 $c$，必有（　）.
#choices[$E(X-c)^2=E X^2-c^2$][$E(X-c)^2=E(X-mu)^2$][$E(X-c)^2<E(X-mu)^2$][$E(X-c)^2>=E(X-mu)^2$]
#ezexam.solution(show-number: false)[
D. 展开并用 $E(X-mu)=0$，得 $E(X-c)^2=sigma^2+(mu-c)^2>=sigma^2=E(X-mu)^2$.
]
]

#ezexam.question(label: n => [1997 数四 12])[
假设随机变量 $Y$ 服从参数为 $lambda=1$ 的指数分布，随机变量
$ X_k=cases(0 & quad Y<=k,1 & quad Y>k), quad k=1,2. $
（1）求 $X_1$ 和 $X_2$ 的联合概率分布；

（2）求 $E(X_1+X_2)$.
#ezexam.solution(show-number: false)[
（1）$P(Y>y)=e^(-y)$（$y>=0$）. 按 $Y<=1$、$1<Y<=2$、$Y>2$ 分类，联合分布为
$ mat((X_1,X_2),(0,0),(0,1),(1,0),(1,1);P,1-e^(-1),0,e^(-1)-e^(-2),e^(-2)). $
（2）$E X_k=P(Y>k)=e^(-k)$，由期望的线性性，$E(X_1+X_2)=e^(-1)+e^(-2)$.
]
]

#ezexam.question(label: n => [1998 数一 十三])[
设两个随机变量 $X,Y$ 相互独立，且都服从均值为0、方差为 $frac(1,2)$ 的正态分布，求随机变量 $|X-Y|$ 的方差.
#ezexam.solution(show-number: false)[
令 $Z=X-Y$. 由于 $X tilde N(0,(frac(1,sqrt(2)))^2)$，$Y tilde N(0,(frac(1,sqrt(2)))^2)$，且 $X$ 和 $Y$ 相互独立，故 $Z tilde N(0,1)$. （2分）

因为
$ D(|X-Y|)=D(|Z|)=E(|Z|^2)-[E(|Z|)]^2=E(Z^2)-[E(|Z|)]^2, quad "（3分）" $
而
$ E(Z^2)&=D(Z)=1, \
E(|Z|)&=integral_(-infinity)^(+infinity) |z|frac(1,sqrt(2 pi))e^(-frac(z^2,2)) dif z=frac(2,sqrt(2 pi))integral_0^(+infinity) z e^(-frac(z^2,2)) dif z=sqrt(frac(2,pi)), $
所以
$ D(|X-Y|)=1-frac(2,pi). quad "（6分）" $
]
]

#ezexam.question(label: n => [1998 数三 11])[
一商店经销某种商品，每周进货的数量 $X$ 与顾客对该种商品的需求量 $Y$ 是相互独立的随机变量，且都服从区间 $[10,20]$ 上的均匀分布. 商店每售出一单位商品可得利润1000元；若需求量超过了进货量，商店可从其他商店调剂供应，这时每单位商品获利润为500元. 试计算此商店经销该种商品每周所得利润的期望值.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 set-style(stroke: 0.6pt)
 line((-0.3,0),(3,0),mark:(end:">")); line((0,-0.2),(0,2.8),mark:(end:">"))
 line((0,0),(2.5,2.5))
 rect((1,1),(2,2))
 line((0,1),(1,1),stroke:(dash:"dashed")); line((0,2),(1,2),stroke:(dash:"dashed"))
 line((1,0),(1,1),stroke:(dash:"dashed")); line((2,0),(2,1),stroke:(dash:"dashed"))
 content((3.1,0),$x$); content((0,2.9),$y$); content((-0.15,-0.12),$O$)
 content((1,-0.17),$10$); content((2,-0.17),$20$)
 content((-0.22,1),$10$); content((-0.22,2),$20$)
 content((1.7,1.3),$D_1$); content((1.3,1.7),$D_2$)
})
#ezexam.solution(show-number: false)[
设 $Z$ 表示商店每周所得的利润，则
$ Z=cases(1000Y & quad Y<=X,1000X+500(Y-X)=500(X+Y) & quad Y>X). quad "（3分）" $
由于 $X$ 与 $Y$ 的联合概率密度为：
$ phi(x,y)=cases(frac(1,100) & quad 10<=x<=20 quad 10<=y<=20,0 & quad "其他"), quad "（5分）" $
所以
$ E Z&=integral.double_(D_1) 1000y times frac(1,100) dif x dif y+integral.double_(D_2) 500(x+y)times frac(1,100) dif x dif y quad "（7分）" \
&=10integral_10^20 dif y integral_y^20 y dif x+5integral_10^20 dif y integral_10^y (x+y) dif x quad "（8分）" \
&=10integral_10^20 y(20-y) dif y+5integral_10^20 (frac(3,2)y^2-10y-50) dif y quad "（9分）" \
&=frac(20000,3)+5times 1500 approx 14166.67 quad "（元）". quad "（10分）" $
]
]

#ezexam.question(label: n => [1998 数四 11])[
设某种商品每周的需求量 $X$ 是服从区间 $[10,30]$ 上均匀分布的随机变量，而经销商店进货数量为区间 $[10,30]$ 中的某一整数，商店每销售一单位商品可获利500元；若供大于求则削价处理，每处理1单位商品亏损100元；若供不应求，则可从外部调剂供应，此时每1单位商品仅获利300元. 为使商店所获利润期望值不少于9280元，试确定最少进货量.
#ezexam.solution(show-number: false)[
设进货数量为 $a$，则利润为
$ M_a&=cases(500a+(X-a)300 & quad a<X<=30,500X-(a-X)100 & quad 10<=X<=a) \
&=cases(300X+200a & quad a<X<=30,600X-100a & quad 10<=X<=a). quad "（3分）" $
期望利润
$ E M_a&=integral_10^30 frac(1,20)dot M_a dif x \
&=frac(1,20)integral_10^a (600x-100a) dif x+frac(1,20)integral_a^30 (300x+200a) dif x \
&=frac(1,20)(600dot frac(x^2,2)-100a x)|_10^a+frac(1,20)(300dot frac(x^2,2)+200a x)|_a^30 \
&=-7.5a^2+350a+5250. quad "（6分）" $
依题意，有
$ -7.5a^2+350a+5250>=9280, quad "（7分）" $
即 $7.5a^2-350a+4030<=0$，解得
$ 20frac(2,3)<=a<=26. quad "（8分）" $
故利润期望值不少于9280元的最少进货量为21单位. （9分）
]
]

#ezexam.question(label: n => [1998 数四 12])[
某箱装有100件产品，其一、二和三等品分别为80、10和10件，现在从中随机抽取一件，记
$ X_i=cases(1 & quad "若抽到" i "等品",0 & quad "其他") quad (i=1,2,3). $
试求：（1）随机变量 $X_1$ 与 $X_2$ 的联合分布；

（2）随机变量 $X_1$ 与 $X_2$ 的相关系数 $rho$.
#ezexam.solution(show-number: false)[
（1）设事件 $A_i=$“抽到 $i$ 等品”（$i=1,2,3$）. 由题意知 $A_1,A_2,A_3$ 两两互不相容，
$ P(A_1)=0.8, quad P(A_2)=P(A_3)=0.1. quad "（1分）" $
易见，
$ P{X_1=0,X_2=0}&=P(A_3)=0.1, \
P{X_1=0,X_2=1}&=P(A_2)=0.1; \
P{X_1=1,X_2=0}&=P(A_1)=0.8, \
P{X_1=1,X_2=1}&=P(emptyset)=0. quad "（3分）" $
（2）$E X_1=0.8$，$E X_2=0.1$.
$ D X_1=0.8times 0.2=0.16, quad D X_2=0.1times 0.9=0.09. quad "（4分）" $
$ E X_1 X_2=0times 0times 0.1+0times 1times 0.1+1times 0times 0.8+1times 1times 0=0. quad "（5分）" $
$ "COV"(X_1,X_2)=E X_1 X_2-E X_1 dot E X_2=0-0.8times 0.1=-0.08. quad "（6分）" $
$ rho=frac("COV"(X_1,X_2),sqrt(D X_1 dot D X_2))=frac(-0.08,sqrt(0.16times 0.09))=-frac(2,3). quad "（7分）" $
]
]

#ezexam.question(label: n => [1999 数三 1（5）])[
设随机变量 $X_(i j)$（$i,j=1,2,dots,n;n>=2$）独立同分布，$E X_(i j)=2$，则行列式
$ Y=mat(delim:"|",X_(11),X_(12),dots,X_(1n);X_(21),X_(22),dots,X_(2n);dots.v,dots.v,,dots.v;X_(n 1),X_(n 2),dots,X_(n n)) $
的数学期望 $E Y=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
0.
]
]

#ezexam.question(label: n => [1999 数三 11])[
假设二维随机变量 $(X,Y)$ 在矩形 $G={(x,y)|0<=x<=2,0<=y<=1}$ 上服从均匀分布. 记
$ U=cases(0 quad "若" X<=Y,1 quad "若" X>Y),quad V=cases(0 quad "若" X<=2Y,1 quad "若" X>2Y). $
（1）求 $U$ 和 $V$ 的联合分布；

（2）求 $U$ 和 $V$ 的相关系数 $r$.
#ezexam.solution(show-number: false)[
由题设可得
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 set-style(stroke:0.6pt)
 line((-0.2,0),(3.4,0),mark:(end:">"));line((0,-0.2),(0,2.4),mark:(end:">"))
 line((0,1),(2,1),(2,0));line((1,0),(1,1),stroke:(dash:"dashed"))
 line((-0.15,-0.15),(2.1,2.1));line((-0.15,-0.075),(3.1,1.55))
 content((3.4,-0.16),$x$);content((-0.16,2.4),$y$);content((-0.16,-0.16),$O$)
 content((1,-0.17),$1$);content((2,-0.17),$2$);content((-0.16,1),$1$)
 content((2,2.3),$x=y$);content((3.1,1.8),$x=2y$)
 content((0.7,1.55),$x<y$);content((1.9,1.4),$y<x<2y$);content((2.75,0.75),$x>2y$)
})
$ P{X<=Y}=frac(1,4),quad P{X>2Y}=frac(1,2),quad P{Y<X<=2Y}=frac(1,4). quad "（2分）" $
（1）$(U,V)$ 有四个可能值：$(0,0),(0,1),(1,0),(1,1)$.
$ P{U=0,V=0}&=P{X<=Y,X<=2Y}=P{X<=Y}=frac(1,4); \
P{U=0,V=1}&=P{X<=Y,X>2Y}=0; \
P{U=1,V=0}&=P{X>Y,X<=2Y}=P{Y<X<=2Y}=frac(1,4); \
P{U=1,V=1}&=1-(frac(1,4)+frac(1,4))=frac(1,2). quad "（5分）" $
（2）由以上可见 $U V$ 以及 $U$ 和 $V$ 的分布为
$ U V tilde mat(0,1;frac(1,2),frac(1,2));quad U tilde mat(0,1;frac(1,4),frac(3,4)),quad V tilde mat(0,1;frac(1,2),frac(1,2)). quad "（7分）" $
于是，有
$ E U=frac(3,4),quad D U=frac(3,16);quad E V=frac(1,2),quad D V=frac(1,4);quad E(U V)=frac(1,2); $
$ op("COV")(U,V)=E(U V)-E U dot E V=frac(1,8), $
$ r=frac(op("COV")(U,V),sqrt(D U dot D V))=frac(1,sqrt(3)). quad "（9分）" $
]
]

#ezexam.question(label: n => [2000 数一 2（5）])[
设二维随机变量 $(X,Y)$ 服从二维正态分布，则随机变量 $xi=X+Y$ 与 $eta=X-Y$ 不相关的充分必要条件为（　）.
#choices[$E(X)=E(Y)$.][$E(X^2)-[E(X)]^2=E(Y^2)-[E(Y)]^2$.][$E(X^2)=E(Y^2)$.][$E(X^2)+[E(X)]^2=E(Y^2)+[E(Y)]^2$.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2000 数一 12])[
某流水生产线上每个产品不合格的概率为 $p$（$0<p<1$），各产品合格与否相互独立，当出现一个不合格产品时即停机检修. 设开机后第一次停机时已生产了的产品个数为 $X$，求 $X$ 的数学期望 $E(X)$ 和方差 $D(X)$.
#ezexam.solution(show-number: false)[
记 $q=1-p$，$X$ 的概率分布为
$ P{X=i}=q^(i-1)p,quad i=1,2,dots. quad "（3分）" $
$X$ 的数学期望为
$ E(X)&=sum_(i=1)^infinity i q^(i-1)p=p sum_(i=1)^infinity (q^i)' \
&=p(sum_(i=1)^infinity q^i)'=p(frac(q,1-q))'=frac(1,p). quad "（5分）" $
因为
$ E(X^2)&=sum_(i=1)^infinity i^2 q^(i-1)p=p[q(sum_(i=1)^infinity q^i)']' \
&=p[frac(q,(1-q)^2)]'=frac(2-p,p^2), quad "（7分）" $
所以 $X$ 的方差为
$ D(X)=E(X^2)-[E(X)]^2=frac(2-p,p^2)-frac(1,p^2)=frac(1-p,p^2). quad "（8分）" $
]
]

#ezexam.question(label: n => [2000 数三 1（5）])[
设随机变量 $X$ 在区间 $[-1,2]$ 上服从均匀分布；随机变量
$ Y=cases(1 quad "若" X>0,0 quad "若" X=0,-1 quad "若" X<0), $
则方差 $D Y=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$frac(8,9)$.
]
]

#ezexam.question(label: n => [2001 数一 2（5）])[
将一枚硬币重复掷 $n$ 次，以 $X$ 和 $Y$ 分别表示正面向上和反面向上的次数，则 $X$ 和 $Y$ 的相关系数等于（　）.
#choices[$-1$.][$0$.][$frac(1,2)$.][$1$.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2001 数三 2（5）、数四 2（5）])[
将一枚硬币重复掷 $n$ 次，以 $X$ 和 $Y$ 分别表示正面向上和反面向上的次数，则 $X$ 和 $Y$ 的相关系数等于（　）.
#choices[$-1$.][$0$.][$1/2$.][$1$.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2001 数四 12])[
设随机变量 $X$ 和 $Y$ 的联合分布在以点 $(0,1),(1,0),(1,1)$ 为顶点的三角形区域上服从均匀分布，试求随机变量 $U=X+Y$ 的方差.
#ezexam.solution(show-number: false)[
*解法1* 三角形区域为 $G={(x,y):0<=x<=1,0<=y<=1,x+y>=1}$；随机变量 $X$ 和 $Y$ 的联合密度为：
$ f(x,y)=cases(2 & #text[若] (x,y) in G,0 & #text[若] (x,y) in.not G). $
以 $f_1(x)$ 表示 $X$ 的概率密度，则当 $x<=0$ 或 $x>=1$ 时，$f_1(x)=0$；当 $0<x<1$ 时，有
$ f_1(x)=integral_(-infinity)^infinity f(x,y) dif y=integral_(1-x)^1 2dif y=2x. $
因此
$ E X=integral_0^1 2x^2 dif x=2/3; quad E X^2=integral_0^1 2x^3 dif x=1/2; \
D X=E X^2-(E X)^2=1/2-4/9=1/18. $
同理可得 $E Y=2/3$；$D Y=1/18$. 现在求 $X$ 和 $Y$ 的协方差.
$ E X Y=integral.double_G 2x y dif x dif y=2integral_0^1 x dif x integral_(1-x)^1 y dif y=5/12; \
op("cov")(X,Y)=E X Y-E X dot E Y=5/12-4/9=-1/36. $
于是
$ D U=D(X+Y)=D X+D Y+2op("cov")(X,Y)=1/18+1/18-2/36=1/18. $
*解法2* 三角形区域为 $G={(x,y):0<=x<=1,0<=y<=1,x+y>=1}$；随机变量 $X$ 和 $Y$ 的联合密度为：
$ f(x,y)=cases(2 & #text[若] (x,y) in G,0 & #text[若] (x,y) in.not G). $
以 $f(u)$ 表示 $U=X+Y$ 的概率密度. 当 $u<1$ 或 $u>2$ 时，显然 $f(u)=0$. 设 $1<=u<=2$，当 $0<=x<=1$ 且 $0<=u-x<=1$ 时，$f(x,u-x)=2$，否则 $f(x,u-x)=0$. 由随机变量之和的概率密度公式，有
$ f(u)=integral_(-infinity)^infinity f(x,u-x) dif x=integral_(u-1)^1 2dif x=2(2-u). $
因此
$ E(X+Y)=E U &= integral_(-infinity)^infinity u f(u) dif u=2integral_1^2 u(2-u) dif u=4/3; \
E(X+Y)^2=E U^2 &= integral_(-infinity)^infinity u^2 f(u) dif u=2integral_1^2 u^2(2-u) dif u=11/6; \
D U=D(X+Y) &= E(X+Y)^2-[E(X+Y)]^2 \
&=11/6-16/9=1/18. $
]
]

#ezexam.question(label: n => [2002 数一 11])[
设随机变量 $X$ 的概率密度为
$ f(x)=cases(1/2 cos(x/2) & 0<=x<=pi,0 & #text[其他]), $
对 $X$ 独立地重复观察4次，用 $Y$ 表示观察值大于 $pi/3$ 的次数，求 $Y^2$ 的数学期望.
#ezexam.solution(show-number: false)[
*解法1* 由于
$ P{X>pi/3}=integral_(pi/3)^pi 1/2 cos(x/2) dif x=1/2, quad Y~B(4,1/2), $
因此 $E Y=4times 1/2=2$，$D Y=4times 1/2 times (1-1/2)=1$，所以 $E Y^2=D Y+(E Y)^2=1+2^2=5$.

*解法2* 由于
$ P{X>pi/3}=integral_(pi/3)^pi 1/2 cos(x/2) dif x=1/2, quad Y~B(4,1/2), $
因此，$Y$ 的概率分布为
#table(columns:6,[$Y$],[0],[1],[2],[3],[4],[$P$],[$1/16$],[$4/16$],[$6/16$],[$4/16$],[$1/16$])
所以，$E Y^2=1/16 (0times 1+1times 4+2^2 times 6+3^2 times 4+4^2 times 1)=5$.
]
]

#ezexam.question(label: n => [2002 数三 1（4）])[
设随机变量 $X$ 和 $Y$ 的联合概率分布为
#table(columns:4,[$X \ Y$],[$-1$],[0],[1],[0],[0.07],[0.18],[0.15],[1],[0.08],[0.32],[0.20])
则 $X^2$ 和 $Y^2$ 的协方差 $op("cov")(X^2,Y^2)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-0.02$.
]
]

#ezexam.question(label: n => [2002 数三 11])[
假设随机变量 $U$ 在区间 $[-2,2]$ 上服从均匀分布，随机变量
$ X=cases(-1 & U<=-1,1 & U>-1), quad Y=cases(-1 & U<=1,1 & U>1), $
试求（1）$X$ 和 $Y$ 的联合概率分布；（2）$D(X+Y)$.
#ezexam.solution(show-number: false)[
*解* （1）随机向量 $(X,Y)$ 有四个可能值：$(-1,-1),(-1,1),(1,-1),(1,1)$.
$ P{X=-1,Y=-1}=P{U<=-1,U<=1}=1/4; \
P{X=-1,Y=1}=P{U<=-1,U>1}=0; \
P{X=1,Y=-1}=P{U>-1,U<=1}=1/2; \
P{X=1,Y=1}=P{U>-1,U>1}=1/4. $
于是，得 $X$ 和 $Y$ 的联合概率分布为
$ (X,Y)~mat((-1,-1),(-1,1),(1,-1),(1,1);1/4,0,1/2,1/4). $
（2）$X+Y$ 和 $(X+Y)^2$ 的概率分布相应为
$ X+Y~mat(-2,0,2;1/4,1/2,1/4), quad (X+Y)^2~mat(0,4;1/2,1/2). $
由此可见
$ E(X+Y)=-2/4+2/4=0; quad D(X+Y)=E(X+Y)^2=2. $
]
]

#ezexam.question(label: n => [2002 数三 12、数四 12])[
假设一设备开机后无故障工作的时间 $X$ 服从指数分布，平均无故障工作的时间（$E X$）为5小时. 设备定时开机，出现故障时自动关机，而在无故障的情况下工作2小时便关机. 试求该设备每次开机无故障工作的时间 $Y$ 的分布函数 $F(y)$.
#ezexam.solution(show-number: false)[
*解* 设 $X$ 的分布参数为 $lambda$. 由于 $E X=1/lambda=5$，可见 $lambda=1/5$. 显然，$Y=min{X,2}$. 对于 $y<0,F(y)=0$；对于 $y>=2,F(y)=1$. 设 $0<=y<2$，有
$ F(y)=P{Y<=y}=P{min{X,2}<=y}=P{X<=y}=1-e^(-y/5). $
于是，$Y$ 的分布函数为
$ F(y)=cases(0 & y<0,1-e^(-y/5) & 0<=y<2,1 & y>=2). $
]
]

#ezexam.question(label: n => [2002 数四 1（5）])[
设随机变量 $X$ 和 $Y$ 的联合概率分布为
#table(columns:4,[$X \ Y$],[$-1$],[0],[1],[0],[0.07],[0.18],[0.15],[1],[0.08],[0.32],[0.20])
则 $X$ 和 $Y$ 的相关系数 $rho=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
0.
]
]

#ezexam.question(label: n => [2003 数一 11])[
已知甲、乙两箱中装有同种产品，其中甲箱中装有3件合格品和3件次品，乙箱中仅装有3件合格品. 从甲箱中任取3件产品放入乙箱后，求：

（1）乙箱中次品件数 $X$ 的数学期望；

（2）从乙箱中任取一件产品是次品的概率.
#ezexam.solution(show-number: false)[
*解法1* （1）$X$ 的可能取值为0，1，2，3，$X$ 的概率分布为
$ P{X=k}=(C_3^k C_3^(3-k))/C_6^3, quad k=0,1,2,3, $
即
#table(columns:5,[$X$],[0],[1],[2],[3],[$P$],[$1/20$],[$9/20$],[$9/20$],[$1/20$])
因此 $E X=0times 1/20+1times 9/20+2times 9/20+3times 1/20=3/2$.

（2）设 $A$ 表示事件“从乙箱中任意取出的一件产品是次品”，根据全概率公式，有
$ P(A)=sum_(k=0)^3 P{X=k}P{A|X=k}=1/20 times 0+9/20 times 1/6+9/20 times 2/6+1/20 times 3/6=1/4. $
*解法2* （1）设
$ X_i=cases(0 & #text[从甲箱中取出的第] i #text[件产品是合格品],1 & #text[从甲箱中取出的第] i #text[件产品是次品]), $
从 $X_i$ 的概率分布为
#table(columns:3,[$X_i$],[0],[1],[$P$],[$1/2$],[$1/2$])
$i=1,2,3$，且 $E X_i=1/2 (i=1,2,3)$. 因为 $X=X_1+X_2+X_3$，所以
$ E X=E(X_1+X_2+X_3)=E X_1+E X_2+E X_3=3/2. $
（2）设 $A$ 表示事件“从乙箱中任意取出的一件产品是次品”，由于 $ {X=0},{X=1},{X=2} $ 和 $ {X=3} $ 构成完全事件组，因此根据全概率公式，有
$ P(A)&=sum_(k=0)^3 P{X=k}P{A|X=k}=sum_(k=0)^3 P{X=k}dot k/6 \
&=1/6 sum_(k=0)^3 k P{X=k}=1/6 E X=1/6 dot 3/2=1/4. $
]
]

#ezexam.question(label: n => [2003 数三 1（5）])[
设随机变量 $X$ 和 $Y$ 的相关系数为0.9，若 $Z=X-0.4$，则 $Y$ 与 $Z$ 的相关系数为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
0.9.
]
]

#ezexam.question(label: n => [2003 数四 1（6）])[
设随机变量 $X$ 和 $Y$ 的相关系数为0.5，$E X=E Y=0,E X^2=E Y^2=2$，则 $E(X+Y)^2=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
6.
]
]

#ezexam.question(label: n => [2003 数四 12])[
对于任意二事件 $A$ 和 $B$，$0<P(A)<1,0<P(B)<1$，
$ rho=(P(A B)-P(A)P(B))/sqrt(P(A)P(B)P(overline(A))P(overline(B))) $
称做事件 $A$ 和 $B$ 的相关系数.

（1）证明事件 $A$ 和 $B$ 独立的充分必要条件是其相关系数等于零；

（2）利用随机变量相关系数的基本性质，证明 $|rho|<=1$.
#ezexam.solution(show-number: false)[
证明 （1）由 $rho$ 的定义，可见 $rho=0$ 当且仅当
$ P(A B)-P(A)P(B)=0, $
而这恰好是二事件 $A$ 和 $B$ 独立的定义，即 $rho=0$ 是 $A$ 和 $B$ 独立的充分必要条件.

（2）考虑随机变量 $X$ 和 $Y$：
$ X=cases(1 & #text[若] A #text[出现],0 & #text[若] A #text[不出现]); quad Y=cases(1 & #text[若] B #text[出现],0 & #text[若] B #text[不出现]). $
由条件知，$X$ 和 $Y$ 都服从0—1分布：
$ X tilde mat(0,1;1-P(A),P(A)),Y tilde mat(0,1;1-P(B),P(B)). $
易见
$ E X=P(A),E Y=P(B); \
 D X=P(A)P(overline(A)),D Y=P(B)P(overline(B)); \
 op("cov")(X,Y)=P(A B)-P(A)P(B). $
因此，事件 $A$ 和 $B$ 的相关系数就是随机变量 $X$ 和 $Y$ 的相关系数. 于是由二维随机变量相关系数的基本性质，可见 $|rho|<=1$.
]
]

#ezexam.question(label: n => [2004 数一 6、数三 5、数四 6])[
设随机变量 $X$ 服从参数为 $lambda$ 的指数分布，则 $P{X>sqrt(D X)}=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/e$.
]
]

#ezexam.question(label: n => [2004 数一 14])[
设随机变量 $X_1,X_2,dots,X_n (n>1)$ 独立同分布，且其方差为 $sigma^2>0$. 令 $Y=1/n sum_(i=1)^n X_i$，则
#choices([$op("Cov")(X_1,Y)=sigma^2/n$.],[$op("Cov")(X_1,Y)=sigma^2$.],[$D(X_1+Y)=(n+2)/n sigma^2$.],[$D(X_1-Y)=(n+1)/n sigma^2$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2004 数一 22])[
设 $A,B$ 为随机事件，且 $P(A)=1/4,P(B|A)=1/3,P(A|B)=1/2$，令
$ X=cases(1 & A #text[发生],0 & A #text[不发生]),quad Y=cases(1 & B #text[发生],0 & B #text[不发生]). $
求：（Ⅰ）二维随机变量 $(X,Y)$ 的概率分布；

（Ⅱ）$X$ 与 $Y$ 的相关系数 $rho_(X Y)$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）由于 $P(A B)=P(A)P(B|A)=1/12$，$P(B)=(P(A B))/(P(A|B))=1/6$，所以
$ P{X=1,Y=1}&=P(A B)=1/12, \
P{X=1,Y=0}&=P(A overline(B))=P(A)-P(A B)=1/6, \
P{X=0,Y=1}&=P(overline(A)B)=P(B)-P(A B)=1/12, \
P{X=0,Y=0}&=P(overline(A) overline(B))=P(overline(A union B)) \
&=1-P(A union B)=1-[P(A)+P(B)-P(A B)]=2/3, $
（或 $P{X=0,Y=0}=1-1/12-1/6-1/12=2/3$），故 $(X,Y)$ 的概率分布为
#table(columns:3,[$X \ Y$],[0],[1],[0],[$2/3$],[$1/12$],[1],[$1/6$],[$1/12$])
（Ⅱ）$X,Y$ 的概率分布分别为
#table(columns:3,[$X$],[0],[1],[$P$],[$3/4$],[$1/4$])
#table(columns:3,[$Y$],[0],[1],[$P$],[$5/6$],[$1/6$])
则 $E X=1/4,E Y=1/6,D X=3/16,D Y=5/36,E(X Y)=1/12$，故
$ op("Cov")(X,Y)=E(X Y)-(E X)(E Y)=1/24, $
从而 $rho_(X Y)=(op("Cov")(X,Y))/(sqrt(D X)sqrt(D Y))=sqrt(15)/15$.
]
]

#ezexam.question(label: n => [2004 数三 22、数四 22])[
设 $A,B$ 为两个随机事件，且 $P(A)=1/4,P(B|A)=1/3,P(A|B)=1/2$，令
$ X=cases(1 & A #text[发生],0 & A #text[不发生]),quad Y=cases(1 & B #text[发生],0 & B #text[不发生]). $
求：（Ⅰ）二维随机变量 $(X,Y)$ 的概率分布；

（Ⅱ）$X$ 与 $Y$ 的相关系数 $rho_(X Y)$；

（Ⅲ）$Z=X^2+Y^2$ 的概率分布.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$P(A B)=P(A)P(B|A)=1/12$，$P(B)=(P(A B))/(P(A|B))=1/6$，则
$ P{X=1,Y=1}&=P(A B)=1/12, \
P{X=1,Y=0}&=P(A overline(B))=P(A)-P(A B)=1/6, \
P{X=0,Y=1}&=P(overline(A)B)=P(B)-P(A B)=1/12, \
P{X=0,Y=0}&=P(overline(A) overline(B))=1-P(A union B) \
&=1-[P(A)+P(B)-P(A B)]=2/3, $
（或 $P{X=0,Y=0}=1-1/12-1/6-1/12=2/3$），即 $(X,Y)$ 的概率分布为
#table(columns:3,[$X \ Y$],[0],[1],[0],[$2/3$],[$1/12$],[1],[$1/6$],[$1/12$])
（Ⅱ）方法1
$ E X=P(A)=1/4,E Y=P(B)=1/6,E(X Y)=1/12, $
则 $op("Cov")(X,Y)=E(X Y)-E X dot E Y=1/24$，
$ E X^2=P(A)=1/4,E Y^2=P(B)=1/6, \
D X=E X^2-(E X)^2=3/16,D Y=E Y^2-(E Y)^2=5/36, \
rho_(X Y)=(op("Cov")(X,Y))/sqrt(D X dot D Y)=1/sqrt(15). $
方法2　$X,Y$ 的概率分布分别为
#table(columns:3,[$X$],[0],[1],[$P$],[$3/4$],[$1/4$])
#table(columns:3,[$Y$],[0],[1],[$P$],[$5/6$],[$1/6$])
则 $E X=1/4,E Y=1/6$，而 $E(X Y)=1/12$，故
$ op("Cov")(X,Y)=E(X Y)-E X dot E Y=1/24, \
E X^2=1/4,quad E Y^2=1/6, \
D X=E X^2-(E X)^2=3/16,quad D Y=E Y^2-(E Y)^2=5/36, \
rho_(X Y)=(op("Cov")(X,Y))/sqrt(D X dot D Y)=1/sqrt(15). $
（Ⅲ）$Z$ 的可能取值为0，1，2.
$ P{Z=0}&=P{X=0,Y=0}=2/3, \
P{Z=1}&=P{X=0,Y=1}+P{X=1,Y=0}=1/4, \
P{Z=2}&=P{X=1,Y=1}=1/12, $
即 $Z$ 的概率分布为
#table(columns:4,[$Z$],[0],[1],[2],[$P$],[$2/3$],[$1/4$],[$1/12$])
]
]

#ezexam.question(label: n => [2004 数四 14])[
设随机变量 $X_1,X_2,dots,X_n (n>1)$ 独立同分布，且其方差为 $sigma^2>0$. 令随机变量 $Y=1/n sum_(i=1)^n X_i$，则
#choices([$D(X_1+Y)=(n+2)/n sigma^2$.],[$D(X_1-Y)=(n+1)/n sigma^2$.],[$op("Cov")(X_1,Y)=sigma^2/n$.],[$op("Cov")(X_1,Y)=sigma^2$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2005 数四 23])[
设 $X_1,X_2,dots,X_n (n>2)$ 为独立同分布的随机变量，且均服从 $N(0,1)$. 记 $overline(X)=1/n sum_(i=1)^n X_i,Y_i=X_i-overline(X),i=1,2,dots,n$，求：

（Ⅰ）$Y_i$ 的方差 $D Y_i,i=1,2,dots,n$；

（Ⅱ）$Y_1$ 与 $Y_n$ 的协方差 $op("Cov")(Y_1,Y_n)$；

（Ⅲ）$P{Y_1+Y_n<=0}$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）
$ D Y_i=D(X_i-overline(X))=D[(1-1/n)X_i-1/n sum_(k=1,k!=i)^n X_k]=(n-1)/n quad (i=1,2,dots,n). $
（Ⅱ）
$ op("Cov")(Y_1,Y_n)&=E(Y_1-E Y_1)(Y_n-E Y_n) \
&=E(X_1-overline(X))(X_n-overline(X)) \
&=E(X_1 X_n)+E(overline(X)^2)-E(X_1 overline(X))-E(X_n overline(X)) \
&=E X_1 E X_n+D overline(X)-1/n E(X_1^2)-1/n sum_(k=2)^n E(X_1 X_k) \
&quad-1/n E(X_n^2)-1/n sum_(k=1)^(n-1)E(X_k X_n)=-1/n. $
（Ⅲ）$Y_1+Y_n=X_1-overline(X)+X_n-overline(X)=(n-2)/n X_1-2/n sum_(i=2)^(n-1)X_i+(n-2)/n X_n$. 上式是相互独立的正态随机变量的线性组合，所以 $Y_1+Y_n$ 服从正态分布. 由于 $E(Y_1+Y_n)=0$，故 $P{Y_1+Y_n<=0}=1/2$.
]
]

#ezexam.question(label: n => [2006 数三 22、数四 23])[
设随机变量 $X$ 的概率密度为
$ f_X(x)=cases(1/2 & -1<x<0,1/4 & 0<=x<2,0 & #text[其他]), $
令 $Y=X^2$，$F(x,y)$ 为二维随机变量 $(X,Y)$ 的分布函数. 求：

（Ⅰ）$Y$ 的概率密度 $f_Y(y)$；

（Ⅱ）$op("Cov")(X,Y)$；

（Ⅲ）$F(-1/2,4)$.
#ezexam.solution(show-number: false)[
（Ⅰ）$Y$ 的分布函数为 $F_Y(y)=P{Y<=y}=P{X^2<=y}$. 当 $y<=0$ 时，$F_Y(y)=0,f_Y(y)=0$；当 $0<y<1$ 时，
$ F_Y(y)=P{-sqrt(y)<=X<=sqrt(y)} \
=P{-sqrt(y)<=X<0}+P{0<=X<=sqrt(y)} \
=1/2 sqrt(y)+1/4 sqrt(y)=3/4 sqrt(y), $
$f_Y(y)=3/(8sqrt(y))$；当 $1<=y<4$ 时，
$ F_Y(y)=P{-1<=X<0}+P{0<=X<=sqrt(y)}=1/2+1/4 sqrt(y), $
$f_Y(y)=1/(8sqrt(y))$；当 $y>=4$ 时，$F_Y(y)=1,f_Y(y)=0$. 故 $Y$ 的概率密度为
$ f_Y(y)=cases(3/(8sqrt(y)) & 0<y<1,1/(8sqrt(y)) & 1<=y<4,0 & #text[其他]). $
（Ⅱ）
$ E X=integral_(-infinity)^(+infinity)x f_X(x)dif x=integral_(-1)^0 1/2 x dif x+integral_0^2 1/4 x dif x=1/4, $
$ E Y=E X^2=integral_(-infinity)^(+infinity)x^2 f_X(x)dif x=integral_(-1)^0 1/2 x^2 dif x+integral_0^2 1/4 x^2 dif x=5/6, $
$ E(X Y)=E X^3=integral_(-infinity)^(+infinity)x^3 f_X(x)dif x=integral_(-1)^0 1/2 x^3 dif x+integral_0^2 1/4 x^3 dif x=7/8, $
故 $op("Cov")(X,Y)=E(X Y)-E X dot E Y=2/3$.

（Ⅲ）
$ F(-1/2,4)=P{X<=-1/2,Y<=4}=P{X<=-1/2,X^2<=4} \
=P{X<=-1/2,-2<=X<=2}=P{-2<=X<=-1/2} \
=P{-1<X<=-1/2}=1/4. $
]
]

#ezexam.question(label: n => [2006 数四 22])[
设二维随机变量 $(X,Y)$ 的概率分布为
#table(columns: 4, [$X slash Y$], [$-1$], [0], [1], [$-1$], [$a$], [0], [0.2], [0], [0.1], [$b$], [0.2], [1], [0], [0.1], [$c$])
其中 $a,b,c$ 为常数，且 $X$ 的数学期望 $E X=-0.2$，$P{Y<=0|X<=0}=0.5$. 记 $Z=X+Y$，求：

（Ⅰ）$a,b,c$ 的值；

（Ⅱ）$Z$ 的概率分布；

（Ⅲ）$P{X=Z}$.
#ezexam.solution(show-number: false)[
（Ⅰ）由概率分布的性质知，
$ a+b+c+0.6=1, $
即 $a+b+c=0.4$. 由 $E X=-0.2$，可得
$ -a+c=-0.1. $
再由
$ P{Y<=0|X<=0}=(P{X<=0,Y<=0})/(P{X<=0}) \
=(a+b+0.1)/(a+b+0.5)=0.5, $
得 $a+b=0.3$. 解以上关于 $a,b,c$ 的三个方程，得
$ a=0.2,b=0.1,c=0.1. $
（Ⅱ）$Z$ 的可能取值为 $-2,-1,0,1,2$，
$ P{Z=-2}=P{X=-1,Y=-1}=0.2, $
$ P{Z=-1}=P{X=-1,Y=0}+P{X=0,Y=-1}=0.1, $
$ P{Z=0}=P{X=-1,Y=1}+P{X=0,Y=0} \
+P{X=1,Y=-1}=0.3, $
$ P{Z=1}=P{X=1,Y=0}+P{X=0,Y=1}=0.3, $
$ P{Z=2}=P{X=1,Y=1}=0.1. $
即 $Z$ 的概率分布为
#table(columns: 6, [$Z$], [$-2$], [$-1$], [0], [1], [2], [$P$], [0.2], [0.1], [0.3], [0.3], [0.1])
（Ⅲ）
$ P{X=Z}=P{Y=0} \
=0+b+0.1=0.1+0.1=0.2. $
]
]

#ezexam.question(label: n => [2007 数四 24])[
设随机变量 $X$ 与 $Y$ 独立同分布，且 $X$ 的概率分布为
#table(columns: 3, [$X$], [1], [2], [$P$], [$2/3$], [$1/3$])
记 $U=max{X,Y}$，$V=min{X,Y}$，求：

（Ⅰ）$(U,V)$ 的概率分布；

（Ⅱ）$U$ 与 $V$ 的协方差 $op("Cov")(U,V)$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$(U,V)$ 有三个可能值：$(1,1)$，$(2,1)$，$(2,2)$，而
$ P{U=1,V=1}=P{X=1,Y=1}=P{X=1} dot P{Y=1}=4/9, $
$ P{U=2,V=1}=P{X=1,Y=2}+P{X=2,Y=1}=4/9, $
$ P{U=2,V=2}=P{X=2,Y=2}=P{X=2} dot P{Y=2}=1/9, $
故 $(U,V)$ 的概率分布为
#table(columns: 3, [$U backslash V$], [1], [2], [1], [$4/9$], [0], [2], [$4/9$], [$1/9$])
（Ⅱ）因为
$ E U=14/9, quad E V=10/9, quad E(U V)=16/9, $
所以
$ op("Cov")(U,V)=E(U V)-E U dot E V=4/81. $
]
]

#ezexam.question(label: n => [2008 数一 8、数三 8、数四 8])[
设随机变量 $X tilde N(0,1)$，$Y tilde N(1,4)$，相关系数 $rho_(X Y)=1$，则（　）.
#choices([$P{Y=-2X-1}=1$], [$P{Y=2X-1}=1$], [$P{Y=-2X+1}=1$], [$P{Y=2X+1}=1$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2008 数一 14、数三 14、数四 14])[
设随机变量 $X$ 服从参数为1的泊松分布，则 $P{X=E X^2}=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/(2e)$.
]
]

#ezexam.question(label: n => [2008 数四 23])[
设某企业生产线上产品的合格率为0.96，不合格产品中只有 $3/4$ 的产品可进行再加工，且再加工的合格率为0.8，其余均为废品. 已知每件合格产品可获利80元，每件废品亏损20元，为保证该企业每天平均利润不低于2万元，问该企业每天至少应生产多少件产品？
#ezexam.solution(show-number: false)[
解　进行再加工后，产品的合格率
$ p=0.96+0.04 times 0.75 times 0.8=0.984. $
记 $X$ 为 $n$ 件产品中的合格产品数，$T(n)$ 为 $n$ 件产品的利润，则
$ X tilde B(n,p), quad E X=n p=0.984n, $
$ T(n)=80X-20(n-X), $
$ E T(n)=80E X-20n+20E X=100E X-20n=78.4n. $
要 $E T(n)>=20000$，则 $n>=256$，即该企业每天至少应生产256件产品.
]
]

#ezexam.question(label: n => [2009 数一 7])[
设随机变量 $X$ 的分布函数为 $F(x)=0.3Phi(x)+0.7Phi((x-1)/2)$，其中 $Phi(x)$ 为标准正态分布的分布函数，则 $E X=$ #fillin(len: 4em)[].
#choices([0.],[0.3.],[0.7.],[1.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2010 数一 14])[
设随机变量 $X$ 的概率分布为 $P{X=k}=C/(k!),k=0,1,2,dots$，则 $E X^2=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2010 数三 23])[
箱中装有6个球，其中红、白、黑球的个数分别为1，2，3个. 现从箱中随机地取出2个球. 记 $X$ 为取出的红球个数，$Y$ 为取出的白球个数.

（Ⅰ）求随机变量 $(X,Y)$ 的概率分布；

（Ⅱ）求 $"Cov"(X,Y)$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）随机变量 $(X,Y)$ 的概率分布为
#table(columns:4,[$X slash Y$],[0],[1],[2],[0],[$1/5$],[$2/5$],[$1/15$],[1],[$1/5$],[$2/15$],[0])
（Ⅱ）因为 $P{X=0}=2/3,P{X=1}=1/3$，所以 $E X=0 times 2/3+1 times 1/3=1/3$. 因为 $P{Y=0}=2/5,P{Y=1}=8/15,P{Y=2}=1/15$，所以 $E Y=0 times 2/5+1 times 8/15+2 times 1/15=2/3$. 又 $E(X Y)=1 times 1 times 2/15=2/15$，所以 $"Cov"(X,Y)=E(X Y)-E X dot E Y=2/15-1/3 times 2/3=-4/45$.
]
]

#ezexam.question(label: n => [2011 数一 8])[
设随机变量 $X$ 与 $Y$ 相互独立，且 $E X$ 与 $E Y$ 存在，记 $U=max{X,Y},V=min{X,Y}$，则 $E(U V)=$
#choices([$E U dot E V$.],[$E X dot E Y$.],[$E U dot E Y$.],[$E X dot E V$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2011 数一 14、数三 14])[
设二维随机变量 $(X,Y)$ 服从正态分布 $N(mu,mu;sigma^2,sigma^2;0)$，则 $E(X Y^2)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$mu sigma^2+mu^3$.
]
]

#ezexam.question(label: n => [2011 数一 22、数三 22])[
设随机变量 $X$ 与 $Y$ 的概率分布分别为
#table(columns:3,[$X$],[0],[1],[$P$],[$1/3$],[$2/3$])
#table(columns:4,[$Y$],[−1],[0],[1],[$P$],[$1/3$],[$1/3$],[$1/3$])
且 $P{X^2=Y^2}=1$.
（Ⅰ）求二维随机变量 $(X,Y)$ 的概率分布；
（Ⅱ）求 $Z=X Y$ 的概率分布；
（Ⅲ）求 $X$ 与 $Y$ 的相关系数 $rho_(X Y)$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）由 $P{X^2=Y^2}=1$ 得 $P{X^2!=Y^2}=0$，所以
$ P{X=0,Y=-1}=P{X=0,Y=1}=P{X=1,Y=0}=0, $
故 $(X,Y)$ 的概率分布为
#table(columns:4,[$X$ / $Y$],[−1],[0],[1],[0],[0],[$1/3$],[0],[1],[$1/3$],[0],[$1/3$])
（Ⅱ）$Z=X Y$ 的可能取值为 −1，0，1. 由 $(X,Y)$ 的概率分布可得 $Z$ 的概率分布为
#table(columns:4,[$Z$],[−1],[0],[1],[$P$],[$1/3$],[$1/3$],[$1/3$])
（Ⅲ）由 $X,Y$ 及 $Z$ 的概率分布得
$ E X=2/3,quad D X=2/9, $
$ E Y=0,quad D Y=2/3, $
$ E Z=E(X Y)=0, $
所以 $op("Cov")(X,Y)=0,rho_(X Y)=0$.
]
]

#ezexam.question(label: n => [2012 数一 8])[
将长度为1 m的木棒随机地截成两段，则两段长度的相关系数为
#choices([1.],[$1/2$.],[$-1/2$.],[$-1$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2012 数一 22、数三 22])[
设二维离散型随机变量 $(X,Y)$ 的概率分布为
#table(columns:4,[$X$ / $Y$],[0],[1],[2],[0],[$1/4$],[0],[$1/4$],[1],[0],[$1/3$],[0],[2],[$1/12$],[0],[$1/12$])
（Ⅰ）求 $P{X=2Y}$；

（Ⅱ）求 $op("Cov")(X-Y,Y)$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$P{X=2Y}=P{X=0,Y=0}+P{X=2,Y=1}=1/4$.

（Ⅱ）由 $(X,Y)$ 的概率分布可得，$X,Y,X Y$ 的概率分布分别为
#table(columns:4,[$X$],[0],[1],[2],[$P$],[$1/2$],[$1/3$],[$1/6$])
#table(columns:4,[$Y$],[0],[1],[2],[$P$],[$1/3$],[$1/3$],[$1/3$])
#table(columns:4,[$X Y$],[0],[1],[4],[$P$],[$7/12$],[$1/3$],[$1/12$])
所以
$ E X=2/3,E Y=1,E(Y^2)=5/3,D Y=2/3,quad E(X Y)=2/3,op("Cov")(X,Y)=E(X Y)-E X dot E Y=0, $
故 $op("Cov")(X-Y,Y)=op("Cov")(X,Y)-D Y=-2/3$.
]
]

#ezexam.question(label: n => [2013 数三 14])[
设随机变量 $X$ 服从标准正态分布 $N(0,1)$，则 $E(X e^(2X))=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2e^2$.
]
]

#ezexam.question(label: n => [2014 数一 8])[
设连续型随机变量 $X_1$ 与 $X_2$ 相互独立且方差均存在，$X_1$ 与 $X_2$ 的概率密度分别为 $f_1(x)$ 与 $f_2(x)$，随机变量 $Y_1$ 的概率密度为 $f_(Y_1)(y)=1/2[f_1(y)+f_2(y)]$，随机变量 $Y_2=1/2(X_1+X_2)$，则
#choices([$E Y_1>E Y_2,D Y_1>D Y_2$.],[$E Y_1=E Y_2,D Y_1=D Y_2$.],[$E Y_1=E Y_2,D Y_1<D Y_2$.],[$E Y_1=E Y_2,D Y_1>D Y_2$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2014 数三 23])[
设随机变量 $X,Y$ 的概率分布相同，$X$ 的概率分布为 $P{X=0}=1/3,P{X=1}=2/3$，且 $X$ 与 $Y$ 的相关系数 $rho_(X Y)=1/2$.

（Ⅰ）求 $(X,Y)$ 的概率分布；

（Ⅱ）求 $P{X+Y<=1}$.
#ezexam.solution(show-number: false)[
（Ⅰ）设 $(X,Y)$ 的概率分布为
#table(columns:3,[$X$ / $Y$],[0],[1],[0],[$a$],[$b$],[1],[$c$],[$d$])
由题设条件知
$ E X=E Y=2/3,quad D X=D Y=2/3(1-2/3)=2/9, $
$ "Cov"(X,Y)=E(X Y)-E X dot E Y=P{X=1,Y=1}-4/9. $
由
$ rho_(X Y)=("Cov"(X,Y))/sqrt(D X dot D Y)=(P{X=1,Y=1}-4/9)/(2/9)=1/2, $
解得 $d=P{X=1,Y=1}=1/9+4/9=5/9$. 由此可得 $c=b=2/3-d=1/9,a=1/3-b=2/9$. 所以 $(X,Y)$ 的概率分布为
#table(columns:3,[$X$ / $Y$],[0],[1],[0],[$2/9$],[$1/9$],[1],[$1/9$],[$5/9$])
（Ⅱ）$P{X+Y<=1}=1-P{X+Y>1}=1-P{X=1,Y=1}=4/9$.
]
]

#ezexam.question(label: n => [2015 数一 8])[
设随机变量 $X,Y$ 不相关，且 $E X=2,E Y=1,D X=3$，则 $E[X(X+Y-2)]=$
#choices([$-3$.], [$3$.], [$-5$.], [$5$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2016 数一 8])[
随机试验 $E$ 有三种两两不相容的结果 $A_1,A_2,A_3$，且三种结果发生的概率均为 $1/3$. 将试验 $E$ 独立重复做 2 次，$X$ 表示 2 次试验中结果 $A_1$ 发生的次数，$Y$ 表示 2 次试验中结果 $A_2$ 发生的次数，则 $X$ 与 $Y$ 的相关系数为
#choices([$-1/2$.], [$-1/3$.], [$1/3$.], [$1/2$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2016 数三 8])[
设随机变量 $X$ 与 $Y$ 相互独立，且 $X tilde.op N(1,2)$，$Y tilde.op N(1,4)$，则 $D(X Y)=$（　）.
#choices([6.],[8.],[14.],[15.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2017 数一 14])[
设随机变量 $X$ 的分布函数为 $F(x)=0.5Phi(x)+0.5Phi((x-4)/2)$，其中 $Phi(x)$ 为标准正态分布函数，则 $E X=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2017 数三 14])[
设随机变量 $X$ 的概率分布为 $P{X=-2}=1/2$，$P{X=1}=a$，$P{X=3}=b$. 若 $E X=0$，则 $D X=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$9/2$.
]
]

#ezexam.question(label: n => [2018 数一 22、数三 22])[
设随机变量 $X$ 与 $Y$ 相互独立，$X$ 的概率分布为 $P{X=1}=P{X=-1}=1/2$，$Y$ 服从参数为 $lambda$ 的泊松分布. 令 $Z=X Y$.

（Ⅰ）求 $op("Cov")(X,Z)$；

（Ⅱ）求 $Z$ 的概率分布.
#ezexam.solution(show-number: false)[
解　（Ⅰ）由题设可得
$ E X=(-1)times 1/2+1times 1/2=0, \
 E(X Z)=E(X^2 Y)=E X^2 dot E Y=lambda. $
所以 $op("Cov")(X,Z)=E(X Z)-E X dot E Z=lambda$.

（Ⅱ）$Z$ 的所有可能取值为全体整数值，且
$ P{Z=0}=P{Y=0}=e^(-lambda). $
对于 $n=plus.minus 1,plus.minus 2,dots$，有
$ P{Z=n}=P{X Y=n} \
 =P{X=n/abs(n),Y=abs(n)} \
 =P{X=n/abs(n)}P{Y=abs(n)} \
 =e^(-lambda) lambda^abs(n)/(2 dot abs(n)!). $
]
]

#ezexam.question(label: n => [2019 数一 14、数三 14])[
设随机变量 $X$ 的概率密度为 $f(x)=cases(x/2 & 0<x<2,0 & "其他")$，$F(x)$ 为 $X$ 的分布函数，$E X$ 为 $X$ 的数学期望，则 $P{F(X)>E X-1}=$#fillin[].
#ezexam.solution(show-number: false)[
$2/3$.
]
]

#ezexam.question(label: n => [2020 数一 14])[
设 $X$ 服从区间 $(-pi/2,pi/2)$ 上的均匀分布，$Y=sin X$，则 $op("Cov")(X,Y)=$#fillin[].
#ezexam.solution(show-number: false)[
$2/pi$.
]
]

#ezexam.question(label: n => [2020 数三 22])[
设二维随机变量 $(X,Y)$ 在区域 $D={(x,y) | 0<y<sqrt(1-x^2)}$ 上服从均匀分布，令 $Z_1=cases(1 & X-Y>0,0 & X-Y<=0)$，$Z_2=cases(1 & X+Y>0,0 & X+Y<=0)$.

（1）求二维随机变量 $(Z_1,Z_2)$ 的概率分布；

（2）求 $Z_1$ 与 $Z_2$ 的相关系数.
#ezexam.solution(show-number: false)[
（1）所有可能取值为 $(0,0),(0,1),(1,1)$. 由区域面积之比，概率分别为 $1/4,1/2,1/4$，而 $(1,0)$ 的概率为0. 分布表为
#table(columns:3,[$Z_1 backslash Z_2$],[0],[1],[0],[$1/4$],[$1/2$],[1],[0],[$1/4$])

（2）$E Z_1=1/4,D Z_1=3/16,E Z_2=3/4,D Z_2=3/16,E(Z_1 Z_2)=1/4$. 因而协方差为 $1/16$，相关系数为
$ rho=(1/16)/(sqrt(3/16)sqrt(3/16))=1/3. $
]
]

#ezexam.question(label: n => [2021 数一 16、数三 16])[
甲、乙两个盒子中各装有2个红球和2个白球，先从甲盒中任取一球，观察颜色后放入乙盒中，再从乙盒中任取一球. 令 $X,Y$ 分别表示从甲盒和乙盒中取到的红球个数，则 $X$ 与 $Y$ 的相关系数为#fillin[].
#ezexam.solution(show-number: false)[
$1/5$.
]
]

#ezexam.question(label: n => [2021 数一 22、数三 22])[
在区间 $(0,2)$ 上随机取一点，将该区间分成两段，较短一段的长度记为 $X$，较长一段的长度记为 $Y$. 令 $Z=Y/X$.

（1）求 $X$ 的概率密度；

（2）求 $Z$ 的概率密度；

（3）求 $E(X/Y)$.
#ezexam.solution(show-number: false)[
（1）记随机点坐标为 $V$，则 $V~U(0,2)$、$X=min{V,2-V}$. 当 $0<=x<1$ 时，$F_X(x)=1-P{x<V<2-x}=x$. 因此
$ f_X(x)=cases(1 & 0<x<1,0 & "其他"). $
（2）$Z=(2-X)/X$，在 $0<X<1$ 上严格单调，反函数为 $x=2/(1+z)$，故
$ f_Z(z)=cases(2/(1+z)^2 & z>1,0 & "其他"). $
（3）$E(X/Y)=integral_0^1 x/(2-x)dif x=2ln 2-1$.
]
]

#ezexam.question(label: n => [2022 数一 8])[
设随机变量 $X~U(0,3)$，随机变量 $Y$ 服从参数为2的泊松分布，且 $X$ 与 $Y$ 的协方差为−1，则 $D(2X-Y+1)=$（　）.
#choices([$1$.],[$5$.],[$9$.],[$12$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2022 数一 10])[
设随机变量 $X~N(0,1)$，在 $X=x$ 条件下随机变量 $Y~N(x,1)$，则 $X$ 与 $Y$ 的相关系数为（　）.
#choices([$1/4$.],[$1/2$.],[$sqrt(3)/3$.],[$sqrt(2)/2$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2022 数三 8])[
设随机变量 $X~N(0,4)$，随机变量 $Y~B(3,1/3)$，且 $X$ 与 $Y$ 不相关，则 $D(X-3Y+1)=$（　）.
#choices([$2$.],[$4$.],[$6$.],[$10$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2022 数三 10])[
设二维随机变量 $(X,Y)$ 的概率分布为
#table(columns:4,[$X backslash Y$],[0],[1],[2],[$-1$],[$0.1$],[$0.1$],[$b$],[1],[$a$],[$0.1$],[$0.1$])
若事件 ${max{X,Y}=2}$ 与事件 ${min{X,Y}=1}$ 相互独立，则 $op("Cov")(X,Y)=$（　）.
#choices([$-0.6$.],[$-0.36$.],[$0$.],[$0.48$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2023 数一 8、数三 8])[
设随机变量 $X$ 服从参数为1的泊松分布，则 $E(abs(X-E X))=$（　）.
#choices([$1/e$.],[$1/2$.],[$2/e$.],[$1$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2023 数一 22])[
设二维随机变量 $(X,Y)$ 的概率密度为 $f(x,y)=cases(2/pi(x^2+y^2) & x^2+y^2<=1,0 & "其他")$.

（1）求 $X$ 与 $Y$ 的协方差；

（2）$X$ 与 $Y$ 是否相互独立？

（3）求 $Z=X^2+Y^2$ 的概率密度.
#ezexam.solution(show-number: false)[
（1）由圆盘的对称性，$E X=E Y=E(X Y)=0$，故 $op("Cov")(X,Y)=0$.

（2）当 $-1<x<1$ 时，
$ f_X(x)=integral_(-sqrt(1-x^2))^(sqrt(1-x^2))2/pi(x^2+y^2)dif y=4/(3pi)(1+2x^2)sqrt(1-x^2), $
其他处为0. 同理 $f_Y(y)=4/(3pi)(1+2y^2)sqrt(1-y^2)$（$-1<y<1$），其他处为0. 联合密度不等于边缘密度之积，故不独立.

（3）当 $0<=z<1$ 时，
$ F_Z(z)=integral.double_(x^2+y^2<=z)2/pi(x^2+y^2)dif x dif y
=integral_0^(2pi)dif theta integral_0^(sqrt(z))2/pi r^3 dif r=z^2. $
因此 $f_Z(z)=cases(2z & 0<z<1,0 & "其他")$.

（1）另解　先求边缘密度
$ f_X(x)=cases(4/(3pi)(1+2x^2)sqrt(1-x^2) & -1<x<1,0 & "其他")， $
再由 $E X=integral_(-1)^1 x f_X(x)dif x=0$，同理 $E Y=0$，故协方差等于 $E(X Y)=0$.

（2）另解1　由于
$ P{X<=-sqrt(2)/2,Y<=-sqrt(2)/2}=0， $
但两个边缘事件的概率均大于零，因此联合概率不等于边缘概率的乘积，故不独立. 注　只要找到两个事件 $X in I$、$Y in J$，使 $P{X in I,Y in J}!=P{X in I}P{Y in J}$，就能说明不独立. 另解2　对于 $x^2+y^2>1,abs(x)<1,abs(y)<1$，$f(x,y)=0$，但 $f_X(x)>0,f_Y(y)>0$，故联合密度不等于边缘密度之积，不独立. 典型错误　不会求协方差，或重积分计算错误；将不相关误当成独立；选择 $P{X<=0,Y<=0}$ 判断独立，而此处恰等于边缘概率乘积，不能说明不独立；求 $Z$ 的分布函数时积分上限错误；密度函数分段范围错误.
]
]

#ezexam.question(label: n => [2023 数三 16])[
设随机变量 $X$ 与 $Y$ 相互独立，且 $X~B(1,p)$，$Y~B(2,p)$，$p in (0,1)$，则 $X+Y$ 与 $X-Y$ 的相关系数为#fillin[].
#ezexam.solution(show-number: false)[
$-1/3$. 分析　本题考查独立性、二项分布、协方差与相关系数的概念和计算. 解　记 $q=1-p$，由独立性，
$ D(X+Y)=D X+D Y=3p q，quad D(X-Y)=D X+D Y=3p q， $
$ op("Cov")(X+Y,X-Y)=D X-D Y=-p q. $
因此相关系数为 $-p q/(3p q)=-1/3$. 典型错误　不会利用协方差的运算性质；方差计算错误；把协方差当作相关系数.
]
]

#ezexam.question(label: n => [2023 数三 22])[
设随机变量 $X$ 的概率密度为 $f(x)=e^x/(1+e^x)^2$，$-infinity<x<+infinity$，令 $Y=e^X$.

（1）求 $X$ 的分布函数；

（2）求 $Y$ 的概率密度；

（3）$Y$ 的期望是否存在？
#ezexam.solution(show-number: false)[
分析　本题考查分布函数、随机变量函数的分布及数学期望存在的概念.

（1）$F_X(x)=integral_(-infinity)^x e^t/(1+e^t)^2 dif t=e^x/(1+e^x)$.

（2）$y=e^x$ 单调，反函数为 $x=ln y$（$y>0$），故
$ f_Y(y)=cases(1/y f_X(ln y)=1/(1+y)^2 & y>0,0 & "其他"). $
（3）$integral_0^infinity y/(1+y)^2 dif y=+infinity$，故 $Y$ 的期望不存在.

（2）另解　记 $Y$ 的分布函数为 $F_Y(y)$. 当 $y<=0$ 时为0；当 $y>0$ 时，
$ F_Y(y)=P{e^X<=y}=P{X<=ln y}=F_X(ln y)=1-1/(1+y). $
求导得 $f_Y(y)=1/(1+y)^2$（$y>0$），其他处为0.

（3）另解　直接用随机变量函数的期望公式，
$ integral_(-infinity)^(+infinity)e^x e^x/(1+e^x)^2 dif x=+infinity， $
故数学期望不存在. 也可用比较判别法证明 $integral_0^infinity y/(1+y)^2 dif y$ 发散. 典型错误　不清楚分布函数与密度的概念，积分下限错误或计算错误；密度函数的分段错误，或漏乘反函数导数；不熟悉数学期望存在性的概念及反常积分判敛方法.
]
]

#ezexam.question(label: n => [2024 数一 9])[
设随机变量 $X$ 的概率密度为 $f(x)=cases(2(1-x)&0<x<1,0&"其他.")$. 在 $X=x$（$0<x<1$）条件下，随机变量 $Y$ 服从区间 $(x,1)$ 上的均匀分布，则 $"Cov"(X,Y)=$（　）.
#choices([$-1/36$],[$-1/72$],[$1/72$],[$1/36$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2024 数三 8])[
设随机变量 $X$ 的概率密度为 $f(x)=cases(6x(1-x)&0<x<1,0&"其他，")$，则 $X$ 的三阶中心矩 $E(X-E X)^3=$（　）.
#choices([$-1/32$],[$0$],[$1/16$],[$1/2$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2025 数三 8])[
设随机变量 $X$ 服从正态分布 $N(-1,1)$，$Y$ 服从正态分布 $N(1,2)$. 若 $X$ 与 $X+2Y$ 不相关，则 $X$ 与 $X-Y$ 的相关系数为（　）.
#choices([$1/3$],[$1/2$],[$2/3$],[$3/4$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2026 数一 9])[
设连续型随机变量 $X$ 的分布函数为 $F(x)$，随机变量 $Y$ 的分布函数为 $F(a y+b)$，$X$ 的数学期望为 $mu$，方差为 $sigma^2$（$sigma>0$）. 若 $Y$ 的数学期望和方差分别为0和1，则（　）.
#choices([$a=sigma,b=mu$.],[$a=sigma,b=-mu$.],[$a=1/sigma,b=mu$.],[$a=1/sigma,b=-mu$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2026 数一 16、数三 16])[
设随机变量 $X$ 服从参数为1的泊松分布，随机变量 $Y$ 服从参数为3的泊松分布，$X$ 与 $Y-X$ 相互独立，则 $E(X Y)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$4$.
]
]

#ezexam.question(label: n => [2026 数三 9])[
设随机变量 $X tilde N(0,1)$，随机变量 $Y tilde B(2,1/2)$，且 $X$ 与 $Y$ 独立，则 $X Y$ 与 $X+Y$ 的相关系数为（　）.
#choices([$sqrt(6)/3$],[$sqrt(2)/2$],[$2/3$],[$1/2$])
#ezexam.solution(show-number: false)[
C.
]
]
