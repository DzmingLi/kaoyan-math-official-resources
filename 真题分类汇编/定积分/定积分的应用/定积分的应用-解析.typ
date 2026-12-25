#import "../../template.typ": collection
#show: collection.with(title: "定积分的应用分类汇编", subject: "定积分的应用")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：定积分的应用

#ezexam.question(label: n => [1987 数二 9])[
求由曲线 $y=1+sin x$ 与直线 $y=0,x=0,x=pi$ 围成的曲边梯形绕 $x$ 轴旋转而成的旋转体体积 $V$.
#ezexam.solution(show-number: false)[
$ dif V=pi y^2 dif x=pi(1+sin x)^2 dif x, $
$ V=2pi integral_0^(pi/2)(1+sin x)^2 dif x quad ("图形关于" x=pi/2 "对称") $
$ =2pi integral_0^(pi/2)(1+2sin x+sin^2 x)dif x $
$ =2pi(pi/2+2dot 1+1/2 dot pi/2)=3/2 pi^2+4pi. $
#align(center)[#image("assets/1987-数二-1987-数学二-旋转体.svg", width: 45%)]
]
]

#ezexam.question(label: n => [1988 数一 7])[
设位于点 $(0,1)$ 的质点 $A$ 对质点 $M$ 的引力大小为 $k/r^2$（$k>0$ 为常数，$r$ 为质点 $A$ 与 $M$ 之间的距离），质点 $M$ 沿曲线 $y=sqrt(2x-x^2)$ 自 $B(2,0)$ 运动到 $O(0,0)$，求在此运动过程中质点 $A$ 对质点 $M$ 的引力所作的功.
#ezexam.solution(show-number: false)[
由题意，引力 $F$ 的大小 $|F|=k/r^2$，而方向为 $arrow(M A)=(0-x,1-y)$，因此
$ F^0=(-x/r,(1-y)/r),quad r=|arrow(M A)|=sqrt(x^2+(1-y)^2). $
引力 $F=|F|F^0=frac(k,r^3)(-x,1-y)$. 于是引力所作的功
$ W=k integral_(B O)frac(-x dif x+(1-y)dif y,[x^2+(1-y)^2]^(3/2)). $
记 $P=frac(-k x,[x^2+(1-y)^2]^(3/2)),Q=frac(k(1-y),[x^2+(1-y)^2]^(3/2))$. 由 $frac(partial Q,partial x)=frac(-3k x(1-y),[x^2+(1-y)^2]^(5/2))=frac(partial P,partial y)$，积分与路径无关，故
$ W&=k integral_(B O)frac(-x dif x+(1-y)dif y,[x^2+(1-y)^2]^(3/2)) \
&=k integral_2^0 frac(-x dif x,(x^2+1)^(3/2))=k(1-frac(1,sqrt(5))). $
注：注意到 $dif r=frac(1,r)[x dif x-(1-y)dif y]$，则有
$ W=-k integral_(B O)frac(dif r,r^2)=k frac(1,r)|_(sqrt(5))^1=k(1-frac(1,sqrt(5))). $
]
]

#ezexam.question(label: n => [1988 数二 2（4）])[
由曲线 $y=sin^(3/2)x (0<=x<=pi)$ 与 $x$ 轴围成的平面图形绕 $x$ 轴旋转而成的旋转体体积为（　）.
#choices([$4/3$],[$4/3 pi$],[$2/3 pi^2$],[$2/3 pi$])
#ezexam.solution(show-number: false)[
$ V=integral_0^pi pi y^2 dif x=pi integral_0^pi sin^3 x dif x $
$ =2pi integral_0^(pi/2)sin^3 x dif x=2pi dot 2/3 dot 1=4/3 pi. $
应选 B.
]
]

#ezexam.question(label: n => [1989 数二 2（3）])[
由曲线 $y=cos x (-pi/2<=x<=pi/2)$ 与 $x$ 轴所围成的图形，绕 $x$ 轴旋转一周所成的旋转体的体积为（　）.
#choices([$pi/2$],[$pi$],[$pi^2/2$],[$pi^2$])
#ezexam.solution(show-number: false)[
$ V=pi integral_(-pi/2)^(pi/2)y^2 dif x=pi integral_(-pi/2)^(pi/2)cos^2 x dif x $
$ =2pi integral_0^(pi/2)cos^2 x dif x=2pi dot 1/2 dot pi/2=pi^2/2. $
应选 C.
]
]

#ezexam.question(label: n => [1989 数二 8])[
设抛物线 $y=a x^2+b x+c$ 过原点，当 $0<=x<=1$ 时 $y>=0$，又已知该抛物线与 $x$ 轴及直线 $x=1$ 所围成的面积为 $1/3$，试确定 $a,b,c$，使此图形绕 $x$ 轴旋转一周而成的旋转体的体积 $V$ 最小.
#ezexam.solution(show-number: false)[
由曲线过 $(0,0)$，$c=0$. 由面积
$ integral_0^1 y dif x=integral_0^1(a x^2+b x)dif x=1/3, $
有 $a/3+b/2=1/3$. 旋转体体积
$ V=pi integral_0^1(a x^2+b x)^2 dif x=pi(a^2/5+(a b)/2+b^2/3), $
以 $b=2/3(1-a)$ 代入消去 $b$，得
$ V=pi[1/5 a^2+1/3 a(1-a)+4/27(1-a)^2]. $
$ (dif V)/(dif a)=pi[2/5 a+1/3(1-a)-1/3 a-8/27(1-a)] $
$ =pi 4/27(1/5 a+1). $
由 $(dif V)/(dif a)=0$ 解得唯一驻点 $a=-5/4$，又 $(dif^2 V)/(dif a^2)=4/135 pi>0$，$a=-5/4$ 为极小点也是最小点；这时 $b=3/2$. 故当 $a=-5/4,b=3/2,c=0$ 时体积 $V$ 最小.
]
]

#ezexam.question(label: n => [1990 数一 9])[
质点 $P$ 沿着以 $A B$ 为直径的半圆周，从点 $A(1,2)$ 运动到点 $B(3,4)$ 过程中受变力 $bold(F)$ 作用（见图）.$bold(F)$ 的大小等于点 $P$ 与原点 $O$ 之间的距离，其方向垂直于线段 $O P$ 且与 $y$ 轴正向的夹角小于 $pi/2$. 求变力 $bold(F)$ 对质点 $P$ 所作的功.
#align(center)[#image("assets/1990-数一-1990-数学一-变力.svg", width: 48mm)]
#ezexam.solution(show-number: false)[
变力为 $bold(F)=(-y,x)$. 圆弧中心在 $(2,3)$，半径为 $sqrt(2)$，参数方程为
$ cases(x=2+sqrt(2)cos t,y=3+sqrt(2)sin t), quad -frac(3pi,4)<=t<=frac(pi,4). $
#align(center)[#image("assets/1990-数一-1990-数学一-变力.svg",width:48mm)]
所求功为
$ W&=integral_(A B)-y dif x+x dif y \
&=integral_(-3pi/4)^(pi/4)[sqrt(2)(3+sqrt(2)sin t)sin t+sqrt(2)(2+sqrt(2)cos t)cos t]dif t \
&=sqrt(2)integral_(-3pi/4)^(pi/4)(3sin t+2cos t+sqrt(2))dif t=2(pi-1). $
注：也可添加辅助线 $B A$（从 $B$ 到 $A$），再利用格林公式计算.
]
]

#ezexam.question(label: n => [1991 数三 1（4）])[
质点以速度 $t sin(t^2)$ 米/秒作直线运动，则从时刻 $t_1=sqrt(pi/2)$ 秒到 $t_2=sqrt(pi)$ 秒内质点所经过的路程等于 #fillin(len: 4em)[] 米.
#ezexam.solution(show-number: false)[
该时间段内速度非负，路程为
$ integral_sqrt(pi/2)^sqrt(pi)t sin(t^2)dif t=1/2 integral_(pi/2)^pi sin u dif u=1/2. $
]
]

#ezexam.question(label: n => [1991 数三 2（5）])[
如图，$x$ 轴上有一线密度为常数 $mu$、长度为 $l$ 的细杆，有一质量为 $m$ 的质点到杆右端的距离为 $a$，已知引力系数为 $k$，则质点和细杆之间引力的大小为
#cetz.canvas({
  import cetz.draw: *
  line((-4.4, 0), (3.3, 0), mark: (end: ">"))
  line((-4, 0), (0, 0), stroke: 2pt)
  for x in (-4, 0, 2.3) { line((x, -0.1), (x, 0.9)) }
  line((-4, 0.7), (0, 0.7), mark: (start: "<", end: ">"))
  line((0, 0.7), (2.3, 0.7), mark: (start: "<", end: ">"))
  circle((2.3, 0), radius: 0.05, fill: black)
  content((-2, 1), $l$)
  content((1.15, 1), $a$)
  content((0, -0.3), $O$)
  content((2.3, -0.3), $m$)
  content((3.4, -0.2), $x$)
})
#choices([$integral_(-l)^0 (k m mu)/(a-x)^2 dif x$.],[$integral_0^l (k m mu)/(a-x)^2 dif x$.],[$2 integral_(-l/2)^0 (k m mu)/(a+x)^2 dif x$.],[$2 integral_0^(l/2) (k m mu)/(a+x)^2 dif x$.])
#ezexam.solution(show-number: false)[
*A.* 细杆位于 $[-l,0]$，质点位于 $x=a$. 坐标为 $x$ 的质量元为 $mu dif x$，距质点 $a-x$，其引力为 $(k m mu)/(a-x)^2 dif x$，沿细杆积分即得A项.
]
]

#ezexam.question(label: n => [1991 数三 6])[
曲线 $y=(x-1)(x-2)$ 和 $x$ 轴围成一平面图形，求此平面图形绕 $y$ 轴旋转一周所成的旋转体的体积.
#ezexam.solution(show-number: false)[
在 $[1,2]$ 上，$y<=0$. 用柱壳法，
$ V=2pi integral_1^2 x abs(y)dif x=-2pi integral_1^2 x(x-1)(x-2)dif x=pi/2. $
]
]

#ezexam.question(label: n => [1991 数四 6、数五 7])[
假设曲线 $L_1:y=1-x^2$（$0<=x<=1$）、$x$ 轴和 $y$ 轴所围区域被曲线 $L_2:y=a x^2$ 分为面积相等的两部分，其中 $a$ 是大于零的常数. 试确定 $a$ 的值.
#ezexam.solution(show-number: false)[
两曲线交点为 $P(1/sqrt(1+a),a/(1+a))$. 两曲线之间的面积为
$ S_1=integral_0^(1/sqrt(1+a))[1-(1+a)x^2]dif x=2/(3sqrt(1+a)). $
总面积为 $integral_0^1(1-x^2)dif x=2/3$，故 $S_1=1/3$，于是 $a=3$.
#cetz.canvas({
  import cetz.draw: *
  let p(x, y) = (5 * x, 3.5 * y)
  let top = range(121).map(i => { let x = i / 120; p(x, 1 - x*x) })
  let left-top = range(61).map(i => { let x = i / 120; p(x, 1 - x*x) })
  let left-bottom = range(60, -1, step: -1).map(i => { let x = i / 120; p(x, 3*x*x) })
  line(p(0, 0), ..top, close: true, fill: luma(248))
  line(..left-top, ..left-bottom, close: true, fill: luma(225))
  line(..range(76).map(i => { let x = i / 120; p(x, 3*x*x) }))
  line((-0.2, 0), (5.6, 0), mark: (end: ">"))
  line((0, -0.2), (0, 4.3), mark: (end: ">"))
  content((-0.2, -0.25), $O$)
  content((5.7, -0.1), $x$)
  content((-0.15, 4.4), $y$)
  content((5, -0.25), $1$)
  content((-0.25, 3.5), $1$)
  content(p(0.55, 0.79), $P$)
  content(p(1.03, 0.3), $L_1$)
  content(p(0.65, 1.18), $L_2$)
  content(p(0.2, 0.6), $S_1$)
  content(p(0.76, 0.18), $S_2$)
})
]
]

#ezexam.question(label: n => [1992 数二 1（5）])[
由曲线 $y=x e^x$ 与直线 $y=e x$ 所围成的图形的面积 $S=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
令 $e x-x e^x=x(e-e^x)=0$，解得 $x=0,1$. 两曲线在 $x=0$ 与 $x=1$ 处相交，而当 $x in [0,1]$ 时，$e>=e^x,e x>=x e^x$，故面积
$ S=integral_0^1(e x-x e^x)dif x=1/2 e-1. $
]
]

#ezexam.question(label: n => [1992 数二 6])[
计算曲线 $y=ln(1-x^2)$ 上相应于 $0<=x<=1/2$ 的一段弧的长度.
#ezexam.solution(show-number: false)[
$ y'=(-2x)/(1-x^2), quad 1+(y')^2=((1+x^2)^2)/((1-x^2)^2), $
$ dif s=sqrt(1+(y')^2)dif x=(1+x^2)/(1-x^2)dif x quad (0<=x<=1/2), $
$ s=integral_0^(1/2)(1+x^2)/(1-x^2)dif x=integral_0^(1/2)(2-(1-x^2))/(1-x^2)dif x $
$ =integral_0^(1/2)(2/(1-x^2)-1)dif x=ln abs((1+x)/(1-x))|_0^(1/2)-1/2 $
$ =ln 3-1/2. $
]
]

#ezexam.question(label: n => [1993 数一 2（2）、数二 2（2）])[
双纽线 $(x^2+y^2)^2=x^2-y^2$ 所围成的区域面积可用定积分表示为（　）.
#choices[$2integral_0^(pi/4) cos 2theta dif theta$][$4integral_0^(pi/4) cos 2theta dif theta$][$2integral_0^(pi/4) sqrt(cos 2theta)dif theta$][$1/2 integral_0^(pi/4)(cos 2theta)^2 dif theta$]
#ezexam.solution(show-number: false)[
A. 极坐标方程为 $r^2=cos 2theta$，由四象限对称性，面积为 $4 dot 1/2 integral_0^(pi/4)cos 2theta dif theta$.
]
]

#ezexam.question(label: n => [1993 数三 5])[
设平面图形 $A$ 由 $x^2+y^2<=2x$ 与 $y>=x$ 所确定，求图形 $A$ 绕直线 $x=2$ 旋转一周所得旋转体的体积.
#ezexam.solution(show-number: false)[
#cetz.canvas({
  import cetz.draw: *
  let pts = range(81).map(i => { let a = 90deg + i * 90deg / 80; (2 + 2 * calc.cos(a), 2 * calc.sin(a)) })
  line((0,0), (2,2), ..pts, close: true, fill: luma(235))
  circle((2,0), radius: 2)
  line((-0.4,0), (4.8,0), mark: (end: ">"))
  line((0,-2.3), (0,2.6), mark: (end: ">"))
  line((-0.3,-0.3),(2.5,2.5))
  line((4,-2.3),(4,2.5))
  content((4.4,2.3), $x=2$)
  content((-0.2,-0.2), $O$)
  content((4.9,0), $x$)
  content((-0.2,2.7), $y$)
  content((2,-0.2), $1$)
  content((0.7,1.3), $A$)
})
取 $y$ 为积分变量，$0<=y<=1$，区域左右边界为 $x=1-sqrt(1-y^2)$ 与 $x=y$. 旋转后圆环的外、内半径分别为 $1+sqrt(1-y^2)$、$2-y$，所以
$ V=pi integral_0^1[(1+sqrt(1-y^2))^2-(2-y)^2]dif y $
$ =2pi integral_0^1[sqrt(1-y^2)-(1-y)^2]dif y=2pi(pi/4-1/3)=pi^2/2-(2pi)/3. $
]
]

#ezexam.question(label: n => [1993 数四 6])[
假设：（1）函数 $y=f(x)$（$0<=x<infinity$）满足条件 $f(0)=0$ 和 $0<=f(x)<=e^x-1$；（2）平行于 $y$ 轴的动直线 $M N$ 与曲线 $y=f(x)$ 和 $y=e^x-1$ 分别相交于点 $P_1$ 和 $P_2$；（3）曲线 $y=f(x)$、直线 $M N$ 与 $x$ 轴所围封闭图形的面积 $S$ 恒等于线段 $P_1 P_2$ 的长度. 求函数 $y=f(x)$ 的表达式.
#ezexam.solution(show-number: false)[
由面积条件，$integral_0^x f(t)dif t=e^x-1-f(x)$. 求导得 $f'+f=e^x$，所以 $f(x)=C e^(-x)+e^x/2$. 由 $f(0)=0$ 得 $C=-1/2$，因此
$ f(x)=(e^x-e^(-x))/2. $
#cetz.canvas({
  import cetz.draw: *
  let f(x) = (calc.exp(x) - calc.exp(-x)) / 2
  let pts = range(101).map(i => { let x = 1.5 * i / 100; (2 * x, f(x)) })
  line((0,0), ..pts, (3,0), close: true, fill: luma(235))
  line(..range(121).map(i => { let x = 1.65 * i / 120; (2 * x, f(x)) }))
  line(..range(121).map(i => { let x = 1.65 * i / 120; (2 * x, calc.exp(x) - 1) }))
  line((-0.3,0),(4,0),mark: (end: ">"))
  line((0,-0.3),(0,4.6),mark: (end: ">"))
  line((3,0),(3,4.5))
  content((-0.15,-0.2), $O$)
  content((4.1,0), $x$)
  content((-0.2,4.65), $y$)
  content((2.85,4.6), $M$)
  content((3,-0.25), $N$)
  content((3.25,f(1.5)), $P_1$)
  content((3.25,calc.exp(1.5)-1), $P_2$)
  content((4.25,4.2), $y=e^x-1$)
  content((4.15,2.55), $y=f(x)$)
  content((2,0.6), $S$)
})
]
]

#ezexam.question(label: n => [1994 数三 8])[
求曲线 $y=3-abs(x^2-1)$ 与 $x$ 轴围成的封闭图形绕直线 $y=3$ 旋转所得的旋转体体积.
#ezexam.solution(show-number: false)[
曲线在 $0<=x<=1$ 时为 $y=x^2+2$，在 $1<=x<=2$ 时为 $y=4-x^2$，关于 $y$ 轴对称. 图形如下.
#cetz.canvas({
 import cetz.draw: *
 line((-2.5,0),(2.7,0),mark:(end:"stealth")); content((2.8,0),$x$)
 line((0,-.3),(0,3.6),mark:(end:"stealth")); content((.2,3.6),$y$)
 line((-2.3,3),(2.3,3),stroke:(dash:"dashed")); content((2.7,3),$y=3$)
 line(..range(0,161).map(i=>{let x=-2+i/40; (x,3-calc.abs(x*x - 1))}))
 content((-.2,-.2),$O$); content((.15,1.8),$A$); content((1.15,3.15),$B$); content((2,-.2),$C$)
})
利用圆环截面积，得
$ V=2pi integral_0^2 (9-(x^2-1)^2)dif x=2pi integral_0^2 (8+2x^2-x^4)dif x=448pi/15. $
]
]

#ezexam.question(label: n => [1995 数三 2（2）])[
曲线 $y=x(x-1)(2-x)$ 与 $x$ 轴所围图形的面积可表示为（　）.
#choices[$-integral_0^2 x(x-1)(2-x)dif x$][$integral_0^1 x(x-1)(2-x)dif x-integral_1^2 x(x-1)(2-x)dif x$][$-integral_0^1 x(x-1)(2-x)dif x+integral_1^2 x(x-1)(2-x)dif x$][$integral_0^2 x(x-1)(2-x)dif x$]
#ezexam.solution(show-number: false)[
C. 函数在 $(0,1)$ 为负，在 $(1,2)$ 为正，按绝对值积分即得.
]
]

#ezexam.question(label: n => [1995 数三 3（5）])[
求摆线 $cases(x=1-cos t,y=t-sin t)$ 一拱（$0<=t<=2pi$）的弧长.
#ezexam.solution(show-number: false)[
速度模为 $sqrt(sin^2 t+(1-cos t)^2)=2sin(t/2)$，故弧长为 $integral_0^(2pi)2sin(t/2)dif t=8$.
]
]

#ezexam.question(label: n => [1996 数一 3（1）])[
求心形线 $r=a(1+cos theta)$ 的全长，其中 $a>0$ 是常数.
#ezexam.solution(show-number: false)[
由极坐标弧长公式，$sqrt(r^2+(r')^2)=2a abs(cos(theta/2))$，故全长为
$ L=4a integral_0^pi cos(theta/2)dif theta=8a. $
]
]

#ezexam.question(label: n => [1996 数三 1（5）])[
由曲线 $y=x+1/x$、$x=2$ 及 $y=2$ 所围图形的面积 $S=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
曲线与 $y=2$ 在 $x=1$ 相切，故 $S=integral_1^2 (x+1/x-2)dif x=ln 2-1/2$.
]
]

#ezexam.question(label: n => [1996 数三 2（5）])[
设 $f(x),g(x)$ 在 $[a,b]$ 上连续，且 $g(x)<f(x)<m$（$m$ 为常数），则曲线 $y=g(x)$、$y=f(x)$、$x=a$ 及 $x=b$ 所围图形绕直线 $y=m$ 旋转而成的旋转体体积为（　）.
#choices[$integral_a^b pi[2m-f(x)+g(x)][f(x)-g(x)]dif x$][$integral_a^b pi[2m-f(x)-g(x)][f(x)-g(x)]dif x$][$integral_a^b pi[m-f(x)+g(x)][f(x)-g(x)]dif x$][$integral_a^b pi[m-f(x)-g(x)][f(x)-g(x)]dif x$]
#ezexam.solution(show-number: false)[
B. 圆环截面积为 $pi[(m-g(x))^2-(m-f(x))^2]=pi[2m-f(x)-g(x)][f(x)-g(x)]$，积分即得.
]
]

#ezexam.question(label: n => [1996 数三 3（6）])[
设有一正椭圆柱体，其底面的长、短轴分别为 $2a,2b$. 用过此柱体底面的短轴且与底面成 $alpha$ 角（$0<alpha<pi/2$）的平面截此柱体，得一楔形体（如图），求此楔形体的体积 $V$.
#cetz.canvas({
 import cetz.draw: *
 let p(x,y,z)=(x+.5*y,z - .35*y)
 let curve(top:false)=range(0,101).map(i=>{let t=-90deg+180deg*i/100; let x=2*calc.cos(t); let y=calc.sin(t); p(x,y,if top {.8*x} else {0})})
 line(..curve(),stroke:(dash:"dashed"))
 line(..curve(top:true))
 line(p(0,-1.25,0),p(0,1.25,0))
 for t in (-60deg,-30deg,0deg,30deg,60deg) {let x=2*calc.cos(t); let y=calc.sin(t); line(p(x,y,0),p(x,y,.8*x))}
 line(p(0,0,0),p(2.35,0,0),stroke:(dash:"dashed"))
 line(p(0,0,0),p(2.1,0,1.68))
 content((.8,.25),$alpha$)
})
#ezexam.solution(show-number: false)[
取底面椭圆为 $x^2/a^2+y^2/b^2=1$，楔形体在 $x>=0$ 一侧，高度为 $x tan alpha$. 垂直于 $y$ 轴的截面为直角三角形，其面积为 $a^2/2 (1-y^2/b^2)tan alpha$. 故
$ V=integral_(-b)^b a^2/2 (1-y^2/b^2)tan alpha dif y=(2a^2 b)/3 tan alpha. $
]
]

#ezexam.question(label: n => [1996 数五 7])[
已知一抛物线通过 $x$ 轴上的两点 $A(1,0)$、$B(3,0)$.

（1）求证：两坐标轴与该抛物线所围图形的面积等于 $x$ 轴与该抛物线所围图形的面积；

（2）计算上述两个平面图形绕 $x$ 轴旋转一周所产生的两个旋转体体积之比.
#ezexam.solution(show-number: false)[
（1）设抛物线为 $y=a(x-1)(x-3)$，其中 $a≠0$. 两面积分别为
$ S_1=abs(a)integral_0^1 (x^2-4x+3)dif x=4abs(a)/3, $
$ S_2=abs(a)integral_1^3 (4x-x^2-3)dif x=4abs(a)/3. $
故 $S_1=S_2$.

（2）旋转体体积分别为
$ V_1=pi a^2 integral_0^1 (x-1)^2(x-3)^2 dif x=38pi a^2/15, $
$ V_2=pi a^2 integral_1^3 (x-1)^2(x-3)^2 dif x=16pi a^2/15. $
所以 $V_1/V_2=19/8$.
]
]

#ezexam.question(label: n => [1997 数二 5])[
设曲线 $L$ 的极坐标方程为 $r=r(theta)$，$M(r,theta)$ 为 $L$ 上任一点，$M_0(2,0)$ 为 $L$ 上一定点. 若极径 $O M_0$、$O M$ 与曲线 $L$ 所围成的曲边扇形面积值等于 $L$ 上 $M_0,M$ 两点间弧长值的一半，求曲线 $L$ 的方程.
#ezexam.solution(show-number: false)[
由极坐标面积和弧长公式，
$ abs(integral_0^theta r^2 dif theta)=abs(integral_0^theta sqrt(r^2+(r')^2)dif theta). $
求导得 $r^2=sqrt(r^2+(r')^2)$，即 $r'=±r sqrt(r^2-1)$. 分离变量积分并代入 $r(0)=2$，得
$ r sin(pi/6±theta)=1. $
因此所求直线为 $x±sqrt(3)y=2$.
]
]

#ezexam.question(label: n => [1997 数二 6])[
设函数 $f(x)$ 在闭区间 $[0,1]$ 上连续，在开区间 $(0,1)$ 内大于零，并满足 $x f'(x)=f(x)+(3a)/2 x^2$（$a$ 为常数）. 又曲线 $y=f(x)$ 与 $x=1$、$y=0$ 所围的图形 $S$ 的面积值为2. 求函数 $y=f(x)$，并问 $a$ 为何值时，图形 $S$ 绕 $x$ 轴旋转一周所得旋转体的体积最小.
#ezexam.solution(show-number: false)[
由 $(f(x)/x)'=3a/2$ 得 $f(x)=3a x^2/2+C x$，连续性保证 $f(0)=0$. 面积条件给出 $2=integral_0^1 f(x)dif x=(a+C)/2$，故
$ f(x)=3a x^2/2+(4-a)x. $
正性条件要求 $-8<=a<=4$. 旋转体积
$ V(a)=pi integral_0^1 f(x)^2 dif x=pi(a^2/30+a/3+16/3). $
这是开口向上的二次函数，驻点 $a=-5$ 在允许范围内，故此时体积最小，为 $9pi/2$.
]
]

#ezexam.question(label: n => [1997 数四 6])[
求曲线 $y=x^2-2x$、$y=0$、$x=1$、$x=3$ 所围成的平面图形的面积 $S$，并求该平面图形绕 $y$ 轴旋转一周所得旋转体的体积 $V$.
#ezexam.solution(show-number: false)[
按曲线与坐标轴的位置，将区域分成两部分.

#cetz.canvas({
 import cetz.draw: *
 let p(x,y)=(1.25*x,.85*y)
 let arc(lo,hi)=range(0,61).map(i=>{let x=lo+(hi - lo)*i/60; p(x,x*x - 2*x)})
 line(p(1,0),..arc(1,2),close:true,fill:luma(90%))
 line(p(2,0),..arc(2,3),p(3,0),close:true,fill:luma(90%))
 line(p(-.2,0),p(3.65,0),mark:(end:">"))
 line(p(0,-1.35),p(0,3.8),mark:(end:">"))
 line(..arc(0,3.1))
 content(p(-.15,-.15),$O$)
 for x in (1,2,3) {content(p(x,-.18),[#x])}
 content(p(3.65,-.16),$x$)
 content(p(-.14,3.8),$y$)
 content(p(1.45,-.45),$S_1$)
 content(p(2.7,1),$S_2$)
 content(p(1.75,2.4),$y=x^2-2x$)
})

在 $[1,2]$ 上曲线位于 $x$ 轴下方，在 $[2,3]$ 上位于其上方. 故
$ S=integral_1^2 (2x-x^2)dif x+integral_2^3 (x^2-2x)dif x=2/3+4/3=2. $
用柱壳法计算旋转体积，
$ V=2pi[integral_1^2 x(2x-x^2)dif x+integral_2^3 x(x^2-2x)dif x]=9pi. $
]
]

#ezexam.question(label: n => [1998 数一 9、数二 8])[
设 $y=f(x)$ 是区间 $[0,1]$ 上的任一非负连续函数.

（1）试证存在 $x_0 in (0,1)$，使得在区间 $[0,x_0]$ 上以 $f(x_0)$ 为高的矩形面积，等于在区间 $[x_0,1]$ 上以 $y=f(x)$ 为曲边的曲边梯形面积.

（2）又设 $f(x)$ 在区间 $(0,1)$ 内可导且 $f'(x)>-frac(2f(x),x)$，证明（1）中的 $x_0$ 是唯一的.
#ezexam.solution(show-number: false)[
*证法1* （1）设
$ F(x)=x integral_x^1 f(t) dif t, quad "（2分）" $
则 $F(0)=F(1)=0$，且 $F'(x)=integral_x^1 f(t) dif t-x f(x)$. 对 $F(x)$ 在区间 $[0,1]$ 上应用罗尔定理知，存在一点 $x_0 in (0,1)$ 使 $F'(x_0)=0$，因而
$ integral_(x_0)^1 f(x) dif x-x_0 f(x_0)=0, $
即矩形面积 $x_0 f(x_0)$ 等于曲边梯形面积 $integral_(x_0)^1 f(x) dif x$. （4分）

（2）设
$ phi(x)=integral_x^1 f(t) dif t-x f(x), quad "（5分）" $
则当 $x in (0,1)$ 时，有 $phi'(x)=-f(x)-f(x)-x f'(x)<0$，所以 $phi(x)$ 在区间 $(0,1)$ 内单调减少，故此时（1）中的 $x_0$ 是唯一的. （6分）

*证法2* （1）设在区间 $(a,1)$（$a>=frac(1,2)$）内取 $x_1$. 若在区间 $[x_1,1]$ 上 $f(x) equiv 0$，则 $(x_1,1)$ 内任一点都可作为 $x_0$，否则可设 $f(x_2)>0$ 为连续函数 $f(x)$ 在区间 $[x_1,1]$ 上的最大值，$x_2 in [x_1,1]$. （1分）

在区间 $[0,x_2]$ 上，作辅助函数
$ phi(x)=integral_x^1 f(t) dif t-x f(x), $
则 $phi(x)$ 连续，且 $phi(0)>0$. 又
$ phi(x_2)=integral_(x_2)^1 f(t) dif t-x_2 f(x_2)<=(1-2x_2)f(x_2)<0. quad "（3分）" $
因而由闭区间上连续函数的介值定理，存在一点 $x_0 in (0,x_2) subset (0,1)$ 使 $phi(x_0)=0$，即
$ integral_(x_0)^1 f(t) dif t=x_0 f(x_0). quad "（4分）" $
（2）证法同上. 注：在证明（1）时，若对所设辅助函数利用闭区间上连续函数介值定理仅得出 $x_0 in [0,1]$，但未排除端点，或者排除端点的理由不充分，则只给1分.
]
]

#ezexam.question(label: n => [1998 数二 1（2）])[
曲线 $y=-x^3+x^2+2x$ 与 $x$ 轴所围成的图形的面积 $A=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$frac(37,12)$.
]
]

#ezexam.question(label: n => [1998 数四 8])[
设直线 $y=a x$ 与抛物线 $y=x^2$ 所围成图形的面积为 $S_1$，它们与直线 $x=1$ 所围成的图形面积为 $S_2$，并且 $a<1$.

（1）试确定 $a$ 的值，使 $S_1+S_2$ 达到最小，并求出最小值；

（2）求该最小值所对应的平面图形绕 $x$ 轴旋转一周所得旋转体的体积.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 set-style(stroke:0.6pt)
 let a=0.65
 let curve=range(0,41).map(i=>{let x=i/40; (3*x,3*x*x)})
 line((0,0),(3,3*a),..curve.rev(),close:true,fill:luma(92%))
 line((-0.2,0),(3.6,0),mark:(end:">")); line((0,-0.2),(0,3.6),mark:(end:">"))
 line((3*a,0),(3*a,3*a*a),stroke:(dash:"dashed"))
 content((3.7,0),$x$); content((0,3.7),$y$); content((-0.13,-0.13),$O$)
 content((3*a,-0.2),$a$); content((3,-0.2),$1$)
 content((0.9,0.35),$S_1$); content((2.7,2.15),$S_2$)
 content((1,1.15),$y=a x$); content((2.6,3.15),$y=x^2$)
})
#ezexam.solution(show-number: false)[
（1）当 $0<a<1$ 时（如图1），
$ S=S_1+S_2&=integral_0^a (a x-x^2) dif x+integral_a^1 (x^2-a x) dif x \
&=(frac(a x^2,2)-frac(x^3,3))|_0^a+(frac(x^3,3)-frac(a x^2,2))|_a^1 \
&=frac(a^3,3)-frac(a,2)+frac(1,3). quad "（2分）" $
令 $S'=a^2-frac(1,2)=0$，得 $a=frac(1,sqrt(2))$. 又 $S''(frac(1,sqrt(2)))=sqrt(2)>0$，则 $S(frac(1,sqrt(2)))$ 是极小值即最小值. 其值为
$ S(frac(1,sqrt(2)))=frac(1,6sqrt(2))-frac(1,2sqrt(2))+frac(1,3)=frac(2-sqrt(2),6). quad "（4分）" $
当 $a<=0$ 时（如图2），
#cetz.canvas({
 import cetz.draw: *
 set-style(stroke:0.6pt)
 let a=-0.6
 let c1=range(0,31).map(i=>{let x=a+i*(-a)/30;(2.5*x,2.5*x*x)})
 let c2=range(0,41).map(i=>{let x=i/40;(2.5*x,2.5*x*x)})
 line((0,0),(2.5*a,2.5*a*a),..c1,close:true,fill:luma(92%))
 line((0,0),(2.5,2.5*a),..c2.rev(),close:true,fill:luma(92%))
 line((-1.8,0),(3.1,0),mark:(end:">")); line((0,-1.7),(0,3),mark:(end:">"))
 line((2.5*a,0),(2.5*a,2.5*a*a),stroke:(dash:"dashed"))
 content((3.2,0),$x$); content((0,3.1),$y$); content((-0.15,-0.15),$O$)
 content((2.5*a,-0.18),$a$); content((2.65,-0.15),$1$)
 content((-0.8,0.65),$S_1$); content((1.7,0.6),$S_2$)
})
图2

$ S=S_1+S_2&=integral_a^0 (a x-x^2) dif x+integral_0^1 (x^2-a x) dif x \
&=-frac(a^3,6)-frac(a,2)+frac(1,3). \
S'&=-frac(a^2,2)-frac(1,2)=-frac(1,2)(a^2+1)<0, $
$S$ 单调减少，故 $a=0$ 时，$S$ 取得最小值，此时 $S=frac(1,3)$. 注：此部分如果论述正确，不计算 $S$ 的值，也不扣分. 综合上述，当 $a=frac(1,sqrt(2))$ 时，$S(frac(1,sqrt(2)))$ 为所求最小值，最小值为 $frac(2-sqrt(2),6)$. （6分）

（2）
$ V_x&=pi integral_0^(frac(1,sqrt(2))) (frac(1,2)x^2-x^4) dif x+pi integral_(frac(1,sqrt(2)))^1 (x^4-frac(1,2)x^2) dif x \
&=pi(frac(1,6)x^3-frac(x^5,5))|_0^(frac(1,sqrt(2)))+pi(frac(x^5,5)-frac(1,6)x^3)|_(frac(1,sqrt(2)))^1 \
&=frac(sqrt(2)+1,30)pi. quad "（9分）" $
]
]

#ezexam.question(label: n => [1999 数二 1（4）])[
函数 $y=frac(x^2,sqrt(1-x^2))$ 在区间 $[frac(1,2),frac(sqrt(3),2)]$ 上的平均值为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$frac(sqrt(3)+1,12)pi$.
]
]

#ezexam.question(label: n => [2002 数二 1（2）])[
由曲线 $y=x e^(-x) (0<=x<+infinity)$ 与 $x$ 轴所围成的平面图形的面积为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
1.
]
]

#ezexam.question(label: n => [2002 数二 7])[
某闸门的形状与大小如图所示，其中直线 $l$ 为对称轴，闸门的上部为矩形 $A B C D$，下部由二次抛物线与线段 $A B$ 所围成. 当水面与闸门的上端相平时，欲使闸门矩形部分承受的水压力与闸门下部承受的水压力之比为 $5:4$，闸门矩形部分的高 $h$ 应为多少 m（米）？
#import "@preview/cetz:0.5.2"
#let gate(mode)=cetz.canvas({
 import cetz.draw: *
 set-style(stroke:.65pt)
 line((-1,1),(-1,3),(1,3),(1,1))
 line(..range(0,61).map(i=>{let x=-1+i/30;(x,x*x)}))
 line((-1,1),(1,1),stroke:(dash:"dashed"))
 for (p,t,a) in (((-1,1),$A$, "east"),((1,1),$B$, "west"),((-1,3),$D$, "south-east"),((1,3),$C$, "south-west")){content(p,t,anchor:a)}
 if mode==0 {
  line((0,-.3),(0,3.6),stroke:(dash:"dashed"));content((0,3.6),$l$,anchor:"south")
  line((-1,3.35),(0,3.35),mark:(start:">",end:">"));line((0,3.35),(1,3.35),mark:(start:">",end:">"))
  content((-.5,3.4),[1 m],anchor:"south");content((.5,3.4),[1 m],anchor:"south")
  line((1.45,1),(1.45,3),mark:(start:">",end:">"));content((1.5,2),$h$,anchor:"west")
  line((1.45,0),(1.45,1),mark:(start:">",end:">"));content((1.5,.5),[1 m],anchor:"west")
 } else if mode==1 {
  line((-1.2,0),(1.5,0),mark:(end:">"));content((1.5,0),$x$,anchor:"north")
  line((0,-.3),(0,3.6),mark:(end:">"));content((0,3.6),$y$,anchor:"east")
  content((0,0),$O$,anchor:"north-east");content((0,1),[1],anchor:"south-east");content((0,3),$h+1$,anchor:"north-east")
 } else {
  line((-1.2,3),(1.5,3),mark:(end:">"));content((1.5,3),$y$,anchor:"north")
  line((0,3.3),(0,-.4),mark:(end:">"));content((0,-.4),$x$,anchor:"east")
  content((0,3),$O$,anchor:"south-west");content((0,1),$h$,anchor:"south-west");content((0,0),$h+1$,anchor:"north-west")
 }
})
#gate(0)
#ezexam.solution(show-number: false)[
*解法1* 如图建立坐标系，则抛物线的方程为 $y=x^2$.
#gate(1)
闸门矩形部分承受的水压力
$ P_1=2integral_1^(h+1) rho g(h+1-y) dif y=2rho g lr([(h+1)y-y^2/2])_1^(h+1)=rho g h^2, $
其中 $rho$ 为水的密度，$g$ 为重力加速度. 闸门下部承受的水压力
$ P_2&=2integral_0^1 rho g(h+1-y)sqrt(y) dif y \
&=2rho g lr([2/3 (h+1)y^(3/2)-2/5 y^(5/2)])_0^1=4rho g(1/3 h+2/15). $
由题意知 $P_1/P_2=5/4$，即 $h^2/(4(1/3 h+2/15))=5/4$，解之得 $h=2,h=-1/3$（舍去），故 $h=2$. 即闸门矩形部分的高应为2 m.

*解法2* 如图建立坐标系，则抛物线方程为 $x=h+1-y^2$.
#gate(2)
闸门矩形部分承受的水压力为
$ P_1=2integral_0^h rho g x dif x=rho g h^2. $
闸门下部承受的水压力为
$ P_2=2integral_h^(h+1) rho g x sqrt(h+1-x) dif x. $
设 $sqrt(h+1-x)=t$，得
$ P_2&=4rho g integral_0^1 (h+1-t^2)t^2 dif t \
&=4rho g lr([(h+1)t^3/3-t^5/5])_0^1=4rho g(1/3 h+2/15). $
以下同解1.
]
]

#ezexam.question(label: n => [2003 数一 6])[
某建筑工程打地基时，需用汽锤将桩打进土层. 汽锤每次击打，都将克服土层对桩的阻力而作功. 设土层对桩的阻力的大小与桩被打进地下的深度成正比（比例系数为 $k,k>0$），汽锤第一次击打将桩打进地下 $a$ m. 根据设计方案，要求汽锤每次击打桩时所作的功与前一次击打时所作的功之比为常数 $r (0<r<1)$. 问

（1）汽锤击打桩3次后，可将桩打进地下多深？

（2）若击打次数不限，汽锤至多能将桩打进地下多深？

（注：m表示长度单位米.）
#ezexam.solution(show-number: false)[
*解* （1）设第 $n$ 次击打后，桩被打进地下 $x_n$，第 $n$ 次击打时，汽锤所作的功为 $W_n (n=1,2,3,dots)$. 由题设，当桩被打进地下的深度为 $x$ 时，土层对桩的阻力的大小为 $k x$，所以
$ W_1=integral_0^(x_1) k x dif x=k/2 x_1^2=k/2 a^2, \
W_2=integral_(x_1)^(x_2) k x dif x=k/2 (x_2^2-x_1^2)=k/2 (x_2^2-a^2). $
由 $W_2=r W_1$ 可得 $x_2^2-a^2=r a^2$，即 $x_2^2=(1+r)a^2$.
$ W_3=integral_(x_2)^(x_3) k x dif x=k/2 (x_3^2-x_2^2)=k/2 [x_3^2-(1+r)a^2]. $
由 $W_3=r W_2=r^2 W_1$ 可得 $x_3^2-(1+r)a^2=r^2 a^2$，从而 $x_3=sqrt(1+r+r^2)a$，即汽锤击打3次后，可将桩打进地下 $sqrt(1+r+r^2)a$ m.

（2）由归纳法，设 $x_n=sqrt(1+r+dots+r^(n-1))a$，则
$ W_(n+1)&=integral_(x_n)^(x_(n+1)) k x dif x=k/2 (x_(n+1)^2-x_n^2) \
&=k/2 [x_(n+1)^2-(1+r+dots+r^(n-1))a^2]. $
由于 $W_(n+1)=r W_n=r^2 W_(n-1)=dots=r^n W_1$，故得
$ x_(n+1)^2-(1+r+dots+r^(n-1))a^2=r^n a^2, $
从而 $x_(n+1)=sqrt(1+r+dots+r^n)a=sqrt((1-r^(n+1))/(1-r))a$. 于是 $lim_(n->infinity) x_(n+1)=sqrt(1/(1-r))a$，即若不限击打次数，汽锤至多能将桩打进地下 $sqrt(1/(1-r))a$ m.
]
]

#ezexam.question(label: n => [2003 数二 1（4）])[
设曲线的极坐标方程为 $rho=e^(a theta) (a>0)$，则该曲线上相应于 $theta$ 从0变到 $2 pi$ 的一段弧与极轴所围成的图形的面积为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/(4a)(e^(4 pi a)-1)$.
]
]

#ezexam.question(label: n => [2003 数四 8])[
设某商品从时刻0到时刻 $t$ 的销售量为 $x(t)=k t,t in [0,T],(k>0)$. 欲在 $T$ 时将数量为 $A$ 的该商品销售完，试求

（1）$t$ 时的商品剩余量，并确定 $k$ 的值；

（2）在时间段 $[0,T]$ 上的平均剩余量.
#ezexam.solution(show-number: false)[
解 （1）在时刻 $t$ 商品的剩余量为
$ y(t)=A-x(t)=A-k t, quad t in [0,T]. $
由 $A-k T=0$，得 $k=A/T$，因此
$ y(t)=A-A/T t, quad t in [0,T]. $
（2）依题意，$y(t)$ 在 $[0,T]$ 上的平均值为
$ overline(y)=1/T integral_0^T y(t) dif t=1/T integral_0^T (A-A/T t) dif t=A/2. $
因此在时间段 $[0,T]$ 上的平均剩余量为 $A/2$.
]
]

#ezexam.question(label: n => [2005 数二 16])[
如下图所示，$C_1$ 和 $C_2$ 分别是 $y=1/2(1+e^x)$ 和 $y=e^x$ 的图像，过点 $(0,1)$ 的曲线 $C_3$ 是单调增函数的图像. 过 $C_2$ 上任一点 $M(x,y)$ 分别作垂直于 $x$ 轴和 $y$ 轴的直线 $l_x$ 和 $l_y$，记 $C_1,C_2$ 与 $l_x$ 所围图形的面积为 $S_1(x)$；$C_2,C_3$ 与 $l_y$ 所围图形的面积为 $S_2(y)$. 如果总有 $S_1(x)=S_2(y)$，求曲线 $C_3$ 的方程 $x=phi(y)$.
#import "@preview/cetz:0.5.2": canvas, draw
#align(center,canvas({
 import draw: *
 let c1=range(61).map(i=>{let x=i/40; (x, (1+calc.exp(x))/2)})
 let c2=range(61).map(i=>{let x=i/40; (x, calc.exp(x))})
 let c3=range(61).map(i=>{let y=1+i*3.5/60; (calc.ln(y)+1/(2*y)-.5,y)})
 line(..c1,..c2.rev(),close:true,fill:rgb("dddddd"),stroke:none)
 line(..c2,..c3.rev(),close:true,fill:rgb("eeeeee"),stroke:none)
 line(..c1); line(..c2); line(..c3)
 line((-.2,0),(2.1,0),mark:(end:">")); line((0,-.2),(0,5),mark:(end:">"))
 line((1.5,0),(1.5,4.8)); line((0,4.48),(1.8,4.48))
 content((2.2,0),$x$);content((0,5.2),$y$);content((-.15,-.15),$O$)
 content((-.15,1),[1]);content((1.75,2.7),$C_1$);content((1.6,4.9),$C_2$)
 content((1.05,4.9),$C_3$);content((1.85,4.3),$M(x,y)$)
 content((1.7,1.3),$l_x$);content((.5,4.65),$l_y$)
}))
#ezexam.solution(show-number: false)[
由题设 $S_1(x)=S_2(y)$，知
$ integral_0^x [e^x-1/2(1+e^x)]dif x=integral_1^y [ln y-phi(y)]dif y, $
即
$ integral_0^x (1/2 e^x-1/2)dif x=integral_1^y [ln y-phi(y)]dif y. $
两边对 $x$ 求导，得
$ 1/2 e^x-1/2=[ln y-phi(y)](dif y)/(dif x). $
由 $y=e^x$ 得
$ 1/2 e^x-1/2=[x-phi(e^x)]e^x, $
于是 $phi(e^x)=x+1/(2e^x)-1/2$，从而 $phi(y)=ln y+1/(2y)-1/2$，故曲线 $C_3$ 的方程为 $x=ln y+1/(2y)-1/2$.
]
]

#ezexam.question(label: n => [2007 数二 18])[
设 $D$ 是位于曲线 $y=sqrt(x)a^(-x/(2a)) (a>1,0<=x<+infinity)$ 下方、$x$ 轴上方的无界区域.

（Ⅰ）求区域 $D$ 绕 $x$ 轴旋转一周所成旋转体的体积 $V(a)$；

（Ⅱ）当 $a$ 为何值时，$V(a)$ 最小？并求此最小值.
#ezexam.solution(show-number: false)[
解　（Ⅰ）所求旋转体的体积为
$ V(a)=pi integral_0^(+infinity)x a^(-x/a)dif x \
=-a/(ln a)pi integral_0^(+infinity)x dif(a^(-x/a)) \
=-a/(ln a)pi[x a^(-x/a)]|_0^(+infinity)+a/(ln a)pi integral_0^(+infinity)a^(-x/a)dif x \
=pi(a/(ln a))^2. $
（Ⅱ）$V'(a)=2pi(a(ln a-1))/(ln^3 a)$. 令 $V'(a)=0$，得 $ln a=1$，从而 $a=e$. 当 $1<a<e$ 时，$V'(a)<0,V(a)$ 单调减少；当 $a>e$ 时，$V'(a)>0,V(a)$ 单调增加. 所以 $a=e$ 时 $V$ 最小，最小体积为 $V(e)=pi(e/(ln e))^2=pi e^2$.
]
]

#ezexam.question(label: n => [2008 数二 19])[
设 $f(x)$ 是区间 $[0,+infinity)$ 上具有连续导数的单调增加函数，且 $f(0)=1$. 对任意的 $t in [0,+infinity)$，直线 $x=0$，$x=t$，曲线 $y=f(x)$ 以及 $x$ 轴所围成的曲边梯形绕 $x$ 轴旋转一周生成一旋转体. 若该旋转体的侧面积在数值上等于其体积的2倍，求函数 $f(x)$ 的表达式.
#ezexam.solution(show-number: false)[
解　旋转体的体积 $V=pi integral_0^t f^2(x)dif x$，侧面积 $S=2pi integral_0^t f(x)sqrt(1+f'^2(x))dif x$，由题设条件知
$ integral_0^t f^2(x)dif x=integral_0^t f(x)sqrt(1+f'^2(x))dif x. $
上式两端对 $t$ 求导，得 $f^2(t)=f(t)sqrt(1+f'^2(t))$，即
$ y'=sqrt(y^2-1). $
由分离变量法解得
$ ln(y+sqrt(y^2-1))=t+C_1, $
即 $y+sqrt(y^2-1)=C e^t$. 将 $y(0)=1$ 代入知 $C=1$，故
$ y+sqrt(y^2-1)=e^t, quad y=1/2 (e^t+e^(-t)), $
于是所求函数为
$ y=f(x)=1/2 (e^x+e^(-x)). $
]
]

#ezexam.question(label: n => [2009 数三 19])[
设曲线 $y=f(x)$，其中 $f(x)$ 是可导函数，且 $f(x)>0$. 已知曲线 $y=f(x)$ 与直线 $y=0,x=1$ 及 $x=t(t>1)$ 所围成的曲边梯形绕 $x$ 轴旋转一周所得的立体体积值是该曲边梯形面积值的 $pi t$ 倍，求该曲线的方程.
#ezexam.solution(show-number: false)[
解法1　由题意知 $pi integral_1^t f^2(x)dif x=pi t integral_1^t f(x)dif x$，两边对 $t$ 求导得
$ f^2(t)=integral_1^t f(x)dif x+t f(t), $
代入 $t=1$，得 $f(1)=1$ 或 $f(1)=0$（舍去）. 再求导，得 $2f(t)f'(t)=2f(t)+t f'(t)$. 记 $f(t)=y$，则 $(dif t)/(dif y)+1/(2y)t=1$，因此
$ t=e^(-integral 1/(2y)dif y)(integral e^(integral 1/(2y)dif y)dif y+C) \
=y^(-1/2)(integral sqrt(y)dif y+C) \
=y^(-1/2)(2/3 y^(3/2)+C)=C/sqrt(y)+2/3 y. $
代入 $t=1,y=1$ 得 $C=1/3$，从而 $t=2/3 y+1/(3sqrt(y))$. 故所求曲线方程为 $x=2/3 y+1/(3sqrt(y))$. 解法2　同解法1，得 $2f(t)f'(t)=2f(t)+t f'(t),f(1)=1$，整理得 $(dif y)/(dif t)=(2y)/(2y-t)$. 令 $y/t=u$，则 $(dif y)/(dif t)=u+t(dif u)/(dif t)$，原方程变成
$ t(dif u)/(dif t)=(3u-2u^2)/(2u-1), $
分离变量得 $(2u-1)/(u(3-2u))dif u=1/t dif t$，即 $1/3(-1/u+4/(3-2u))dif u=(dif t)/t$. 积分得 $-1/3 ln[u(3-2u)^2]=ln(C t)$，即 $u^(-1/3)(3-2u)^(-2/3)=C t$. 代入 $t=1,u=1$ 得 $C=1$，所以 $u(3-2u)^2=1/t^3$. 代入 $u=y/t$，化简得 $y(3t-2y)^2=1$，即 $t=1/(3sqrt(y))+2/3 y$，故所求曲线方程为 $x=2/3 y+1/(3sqrt(y))$.
]
]

#ezexam.question(label: n => [2010 数三 10])[
设位于曲线 $y=1/sqrt(x(1+ln^2 x))(e<=x<+infinity)$ 下方、$x$ 轴上方的无界区域为 $G$，则 $G$ 绕 $x$ 轴旋转一周所得空间区域的体积为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$pi^2/4$.
]
]

#ezexam.question(label: n => [2010 数二 12])[
当 $0<=theta<=pi$ 时，对数螺线 $r=e^theta$ 的弧长为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$sqrt(2)(e^pi-1)$.
]
]

#ezexam.question(label: n => [2010 数二 18])[
一个高为 $l$ 的柱体形贮油罐，底面是长轴为 $2a$，短轴为 $2b$ 的椭圆. 现将贮油罐平放，当油罐中油面高度为 $3/2 b$ 时（如图），计算油的质量.（长度单位为 m，质量单位为 kg，油的密度为常数 $rho$ kg/m³.）
#import "@preview/cetz:0.5.2": canvas, draw
#let oil-diagram(axes:false) = canvas({
 import draw: *
 circle((0,0),radius:(2,1))
 for y in range(-9,5).map(i=>i/10){let x=2*calc.sqrt(1-calc.pow(y,2));line((-x,y),(x,y),stroke:(thickness:.3pt,dash:"dashed"))}
 line((-1.732,.5),(1.732,.5))
 if axes {line((-2.6,0),(2.7,0),mark:(end:">"));line((0,-1.4),(0,1.6),mark:(end:">"));content((2.7,-.1),$x$);content((-.1,1.6),$y$);content((-.1,-.1),$O$);content((2.1,-.15),$a$);content((-2.1,-.15),$-a$);content((-.1,1.1),$b$);content((-.1,-1.1),$-b$);content((-1,-.5),$S_1$);content((-1,.25),$S_2$)} else {line((2.3,.5),(2.3,1),mark:(start:">",end:">"));content((2.55,.75),$b/2$);line((2.3,-1),(2.3,.5),mark:(start:">",end:">"));content((2.55,-.25),$3/2 b$);line((-2,-1.25),(2,-1.25),mark:(start:">",end:">"));content((0,-1.45),$2a$)}
})
#oil-diagram()
#ezexam.solution(show-number: false)[
解　如下图建立坐标系，则油罐底面椭圆方程为 $x^2/a^2+y^2/b^2=1$. 图中阴影部分为油面与椭圆所围成的图形.
#oil-diagram(axes:true)
记 $S_1$ 为下半椭圆面积，则 $S_1=1/2 pi a b$. 记 $S_2$ 是位于 $x$ 轴上方阴影部分的面积，则 $S_2=2integral_0^(b/2)a sqrt(1-y^2/b^2)dif y$. 设 $y=b sin t$，则 $dif y=b cos t dif t$，
$ S_2=2a b integral_0^(pi/6)sqrt(1-sin^2 t)cos t dif t \
=2a b integral_0^(pi/6)cos^2 t dif t \
=a b integral_0^(pi/6)(1+cos 2t)dif t=a b(pi/6+sqrt(3)/4), $
于是油的质量为
$ (S_1+S_2)l rho=(1/2 pi a b+pi/6 a b+sqrt(3)/4 a b)l rho \
=(2/3 pi+sqrt(3)/4)a b l rho. $
]
]

#ezexam.question(label: n => [2011 数一 9、数二 11])[
曲线 $y=integral_0^x tan t dif t(0<=x<=pi/4)$ 的弧长 $s=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$ln(1+sqrt(2))$.
]
]

#ezexam.question(label: n => [2011 数二 20])[
一容器的内侧是由图中曲线绕 $y$ 轴旋转一周而成的曲面，该曲线由 $x^2+y^2=2y(y>=1/2)$ 与 $x^2+y^2=1(y<=1/2)$ 连接而成.
#import "@preview/cetz:0.5.2": canvas, draw
#canvas({
 import draw: *
 line((-1.4,0),(1.9,0),mark:(end:">"));line((0,-1.3),(0,2.5),mark:(end:">"))
 for (center,start,end) in (((0,0),30deg,150deg),((0,1),210deg,330deg)){arc((rel:(calc.cos(start),calc.sin(start)),to:center),start:start,stop:end,radius:1,stroke:(dash:"dashed"))}
 arc((calc.cos(150deg),.5),start:150deg,stop:390deg,radius:1)
 arc((calc.cos(330deg),.5),start:330deg,stop:570deg,radius:1)
 line((-.866,.5),(.866,.5),stroke:(dash:"dashed"))
 for (pos,label) in (((-.15,-.15),$O$),((1.1,-.15),[1]),((-1.1,-.15),[−1]),((-.16,-1),[−1]),((-.15,1),[1]),((-.15,2),[2]),((-.2,.5),$1/2$),((1.9,-.15),$x$),((-.2,2.5),$y$),((1.5,1.7),$x^2+y^2=2y$),((1.5,-.7),$x^2+y^2=1$)){content(pos,label)}
})
（Ⅰ）求容器的容积；
（Ⅱ）若将容器内盛满的水从容器顶部全部抽出，至少需要做多少功？
（长度单位：m，重力加速度为 $g$ m/s²，水的密度为 $10^3$ kg/m³）
#ezexam.solution(show-number: false)[
解　（Ⅰ）由对称性，所求的容积为
$ V=2pi integral_(-1)^(1/2)x^2 dif y=2pi integral_(-1)^(1/2)(1-y^2)dif y=(9pi)/4, $
即该容器的容积为 $ (9pi)/4 $ m³.
（Ⅱ）所求的功为
$ W=10^3 integral_(-1)^(1/2)pi(1-y^2)(2-y)g dif y+10^3 integral_(1/2)^2 pi[1-(y-1)^2](2-y)g dif y $
$ =10^3 pi g[integral_(-1)^(1/2)(2-y-2y^2+y^3)dif y+integral_(1/2)^2(4y-4y^2+y^3)dif y] $
$ =(27 times 10^3)/8 pi g, $
即所求的功为 $ (27 times 10^3)/8 pi g $ J.
]
]

#ezexam.question(label: n => [2013 数二 11])[
设封闭曲线 $L$ 的极坐标方程为 $r=cos 3theta (-pi/6<=theta<=pi/6)$，则 $L$ 所围平面图形的面积是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$pi/12$.
]
]

#ezexam.question(label: n => [2014 数二 13])[
一根长度为1的细棒位于 $x$ 轴的区间 $[0,1]$ 上，若其线密度 $rho(x)=-x^2+2x+1$，则该细棒的质心坐标 $overline(x)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$11/20$.
]
]

#ezexam.question(label: n => [2016 数二 20])[
设 $D$ 是由曲线 $y=sqrt(1-x^2)$（$0<=x<=1$）与 $cases(x=cos^3 t,y=sin^3 t)$（$0<=t<=pi/2$）围成的平面区域，求 $D$ 绕 $x$ 轴旋转一周所得旋转体的体积和表面积.
#ezexam.solution(show-number: false)[
解　设 $D$ 绕 $x$ 轴旋转一周所得旋转体的体积为 $V$，表面积为 $S$，则
$ V&=2/3 pi-integral_0^1 pi y^2 dif x \
 &=2/3 pi-integral_(pi/2)^0 pi sin^6 t (cos^3 t)'dif t \
 &=2/3 pi+3pi integral_0^(pi/2)(1-cos^2 t)^3 cos^2 t dif(cos t) \
 &=2/3 pi-16/105 pi=18/35 pi, \
 S&=2pi+integral_0^(pi/2)2pi y(t)sqrt((x'(t))^2+(y'(t))^2)dif t \
 &=2pi+2pi integral_0^(pi/2)sin^3 t sqrt(9cos^4 t sin^2 t+9sin^4 t cos^2 t)dif t \
 &=2pi+6pi integral_0^(pi/2)sin^4 t cos t dif t=16/5 pi. $
]
]

#ezexam.question(label: n => [2018 数二 20])[
已知曲线 $L:y=4/9 x^2$（$x>=0$），点 $O(0,0)$，点 $A(0,1)$. 设 $P$ 是 $L$ 上的动点，$S$ 是直线 $O A$ 与直线 $A P$ 及曲线 $L$ 所围图形的面积. 若 $P$ 运动到点 $(3,4)$ 时沿 $x$ 轴正向的速度是 4，求此时 $S$ 关于时间 $t$ 的变化率.
#ezexam.solution(show-number: false)[
解　设 $P$ 点的坐标为 $(m,n)$，则直线 $A P$ 的方程为
$ y=(4/9 m-1/m)x+1. $
直线 $O A$ 与直线 $A P$ 及曲线 $L$ 所围图形的面积为
$ S=integral_0^m [(4/9 m-1/m)x+1-4/9 x^2] dif x \
 =(4/9 m-1/m)m^2/2+m-4/27 m^3 \
 =2/27 m^3+1/2 m. $
所以 $(dif S)/(dif t)=(2/9 m^2+1/2)(dif m)/(dif t)$. 由题设，当 $m=3$ 时，$(dif m)/(dif t)=4$. 所以当 $P$ 运动到点 $(3,4)$ 时，$S$ 对时间 $t$ 的变化率为 $(dif S)/(dif t)=10$.
]
]

#ezexam.question(label: n => [2019 数一 17、数三 18])[
求由曲线 $y=e^(-x)sin x$（$x>=0$）与 $x$ 轴之间图形的面积.
#ezexam.solution(show-number: false)[
所求面积为 $S=integral_0^infinity e^(-x)abs(sin x)dif x$. 分段积分得
$ integral_(n pi)^((n+1)pi)e^(-x)sin x dif x
=(-1)^n/2(e^(-n pi)+e^(-(n+1)pi)). $
故
$ S=1/2 sum_(n=0)^infinity (e^(-n pi)+e^(-(n+1)pi))
=(e^pi+1)/(2(e^pi-1)). $
]
]

#ezexam.question(label: n => [2019 数二 12])[
曲线 $y=ln cos x$（$0<=x<=pi/6$）的弧长为#fillin[].
#ezexam.solution(show-number: false)[
$1/2 ln 3$.
]
]

#ezexam.question(label: n => [2019 数二 19])[
设 $n$ 是正整数，记 $S_n$ 为曲线 $y=e^(-x)sin x$（$0<=x<=n pi$）与 $x$ 轴所围图形的面积. 求 $S_n$，并求 $lim_(n->infinity)S_n$.
#ezexam.solution(show-number: false)[
按各半周期求面积，
$ S_n=sum_(k=0)^(n-1)(-1)^k integral_(k pi)^((k+1)pi)e^(-x)sin x dif x. $
两次分部积分得
$ integral_(k pi)^((k+1)pi)e^(-x)sin x dif x=(-1)^k/2(e^(-k pi)+e^(-(k+1)pi)). $
故
$ S_n=((1+e^(-pi))(1-e^(-n pi)))/(2(1-e^(-pi))), $
$ lim_(n->infinity)S_n=(e^pi+1)/(2(e^pi-1)). $
]
]

#ezexam.question(label: n => [2020 数三 12])[
设平面区域 $D={(x,y) | x/2<=y<=1/(1+x^2),0<=x<=1}$，则 $D$ 绕 $y$ 轴旋转所成的旋转体的体积为#fillin[].
#ezexam.solution(show-number: false)[
$pi(ln 2-1/3)$.
]
]

#ezexam.question(label: n => [2020 数二 12])[
斜边长为 $2a$ 的等腰直角三角形平板铅直地沉没在水中，且斜边与水面相齐. 记重力加速度为 $g$，水的密度为 $rho$，则该平板一侧所受的水压力为#fillin[].
#ezexam.solution(show-number: false)[
$1/3 a^3 rho g$.
]
]

#ezexam.question(label: n => [2020 数二 18])[
设函数 $f(x)$ 的定义域为 $(0,+infinity)$ 且满足 $2f(x)+x^2 f(1/x)=(x^2+2x)/sqrt(1+x^2)$. 求 $f(x)$，并求由曲线 $y=f(x),y=1/2,y=sqrt(3)/2$ 及 $y$ 轴所围图形绕 $x$ 轴旋转所得旋转体的体积.
#ezexam.solution(show-number: false)[
将已知式中的 $x$ 换成 $1/x$，得 $2f(1/x)+f(x)/x^2=(1+2x)/(x sqrt(1+x^2))$. 联立解得 $f(x)=x/sqrt(1+x^2)$（$x>0$）. 反解为 $x=y/sqrt(1-y^2)$，故
$ V=2pi integral_(1/2)^(sqrt(3)/2)x y dif y=2pi integral_(1/2)^(sqrt(3)/2)y^2/sqrt(1-y^2)dif y. $
令 $y=sin t$，得 $V=2pi integral_(pi/6)^(pi/3)sin^2 t dif t=pi^2/6$.
]
]

#ezexam.question(label: n => [2020 数二 21])[
设函数 $f(x)$ 可导，且 $f'(x)>0$. 曲线 $y=f(x)$（$x>=0$）经过坐标原点，其上任意一点 $M$ 处的切线与 $x$ 轴交于 $T$，又 $M P$ 垂直 $x$ 轴于点 $P$. 已知曲线 $y=f(x)$、直线 $M P$ 以及 $x$ 轴所围图形的面积与 $triangle M T P$ 的面积之比恒为 $3:2$，求满足上述条件的曲线的方程.
#ezexam.solution(show-number: false)[
点 $M(x,y)$ 的切线为 $Y-y=y'(X-x)$，故 $T=(x-y/y',0)$. 由面积关系得
$ 1/2 y^2/y'=2/3 integral_0^x y dif x. $
两端求导并整理，得 $y y''-2/3(y')^2=0$. 令 $p(y)=y'$，得 $dif p/p=2dif y/(3y)$，故 $y'=C_1 y^(2/3)$. 积分得 $3y^(1/3)=C_1 x+C_2$，由 $y(0)=0$ 得 $C_2=0$. 所求曲线为 $y=C x^3$（$C>0$）.
]
]

#ezexam.question(label: n => [2021 数三 13])[
设平面区域 $D$ 由曲线段 $y=sqrt(x)sin pi x$（$0<=x<=1$）与 $x$ 轴围成，则 $D$ 绕 $x$ 轴旋转所成的旋转体的体积为#fillin[].
#ezexam.solution(show-number: false)[
$pi/4$.
]
]

#ezexam.question(label: n => [2023 数二 19、数三 18])[
已知平面区域 $D={(x,y) | 0<=y<=1/(x sqrt(1+x^2)),x>=1}$.

（1）求 $D$ 的面积；

（2）求 $D$ 绕 $x$ 轴旋转所成旋转体的体积.
#ezexam.solution(show-number: false)[
分析　本题考查反常积分的简单应用及基本积分方法.

（1）面积为 $integral_1^infinity 1/(x sqrt(1+x^2))dif x$. 令 $x=tan t$，得
$ S=integral_(pi/4)^(pi/2)1/(sin t)dif t=[ln abs(csc t-cot t)]_(pi/4)^(pi/2)=ln(1+sqrt(2)). $
（2）体积为
$ V=pi integral_1^infinity 1/(x^2(1+x^2))dif x
=pi integral_1^infinity(1/x^2-1/(1+x^2))dif x=pi-pi^2/4. $

（1）另解　令 $t=1/x$，则
$ S=-integral_1^0 1/sqrt(1+t^2)dif t=ln(t+sqrt(1+t^2))|_0^1=ln(1+sqrt(2)). $

（2）另解　分部积分得
$ V=(-pi/(x(1+x^2)))|_1^(+infinity)-2pi integral_1^(+infinity)1/(1+x^2)^2 dif x. $
再令 $x=tan t$，得剩余积分为 $pi/8-1/4$，所以 $V=pi-pi^2/4$. 典型错误　不能正确用反常积分表示面积和体积；积分运算错误.
]
]

#ezexam.question(label: n => [2023 数二 12])[
曲线 $y=integral_(-sqrt(3))^x sqrt(3-t^2)dif t$ 的弧长为#fillin[].
#ezexam.solution(show-number: false)[
$4pi/3+sqrt(3)$. 分析　本题考查定积分的几何应用与换元积分法. 解　$y'(x)=sqrt(3-x^2)$，所以弧长
$ L=integral_(-sqrt(3))^(sqrt(3))sqrt(1+y'(x)^2)dif x=integral_(-sqrt(3))^(sqrt(3))sqrt(4-x^2)dif x. $
设 $x=2sin theta$，$theta in [-pi/3,pi/3]$，则
$ L=4integral_(-pi/3)^(pi/3)cos^2 theta dif theta=4(theta+1/2 sin 2theta)|_(-pi/3)^(pi/3)=4pi/3+sqrt(3). $

典型错误　记错弧长公式；换元时将积分限写错.
]
]

#ezexam.question(label: n => [2024 数二 15])[
某物体以速度 $v(t)=t+k sin pi t$ 做直线运动，若它从 $t=0$ 到 $t=3$ 的时间段内平均速度是 $5/2$，则 $k=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(3pi)/2$.
]
]

#ezexam.question(label: n => [2024 数二 19])[
设 $t>0$，平面有界区域 $D$ 由曲线 $y=sqrt(x)e^(-x)$ 与直线 $x=t$，$x=2t$ 及 $x$ 轴围成，$D$ 绕 $x$ 轴旋转一周所成旋转体的体积为 $V(t)$，求 $V(t)$ 的最大值.
#ezexam.solution(show-number: false)[
解　由题设知，$V(t)=pi integral_t^(2t) x e^(-2x) dif x$（$t>0$）. 故 $V'(t)=(4t e^(-4t)-t e^(-2t))pi=-t e^(-4t)(e^(2t)-4)pi$，令 $V'(t)=0$，解得 $t=ln 2$. 当 $0<t<ln 2$ 时，$V'(t)>0$；当 $t>ln 2$ 时，$V'(t)<0$，所以 $V(t)$ 在 $(0,ln 2)$ 单调增加，在 $(ln 2,+infinity)$ 单调减少. 所以 $V(t)$ 的最大值为
$ V(ln 2)=pi integral_(ln 2)^(2ln 2) x e^(-2x) dif x $
$ =-pi/2 x e^(-2x)|_(ln 2)^(2ln 2)+pi/2 integral_(ln 2)^(2ln 2) e^(-2x) dif x $
$ =pi/16 ln 2-pi/4 e^(-2x)|_(ln 2)^(2ln 2)=(4pi ln 2+3pi)/64. $
]
]

#ezexam.question(label: n => [2025 数二 6])[
设单位质点 $P,Q$ 分别位于点 $(0,0)$ 和 $(0,1)$ 处，$P$ 从点 $(0,0)$ 出发沿 $x$ 轴正向移动，记 $G$ 为引力常量，则当质点 $P$ 移动到点 $(1,0)$ 时，克服质点 $Q$ 的引力所做的功为（　）.
#choices([$integral_0^1 G/(x^2+1) dif x$],[$integral_0^1 (G x)/(x^2+1)^(3/2) dif x$],[$integral_0^1 G/(x^2+1)^(3/2) dif x$],[$integral_0^1 (G(x+1))/(x^2+1)^(3/2) dif x$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2026 数二 4])[
设线密度为1的细直棒的两个端点分别位于点 $(-1,0)$ 和点 $(1,0)$，质量为 $m$ 的质点位于点 $(0,1)$，$G$ 为引力常量，则该细直棒对该质点的引力大小为（　）.
#choices([$integral_0^1 (2G m x)/(x^2+1)^(1/2) dif x$],[$integral_0^1 (2G m)/(x^2+1)^(1/2) dif x$],[$integral_0^1 (2G m x)/(x^2+1)^(3/2) dif x$],[$integral_0^1 (2G m)/(x^2+1)^(3/2) dif x$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2026 数二 15])[
函数 $f(x)=ln(2+x)$ 在区间 $[0,2]$ 上的平均值为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$3ln 2-1$.
]
]

#ezexam.question(label: n => [2026 数二 20])[
已知 $M(x_0,y_0)$ 是曲线 $y=1/(1+x^2)$（$x>=0$）的拐点，$O$ 为坐标原点. 记 $D$ 是第一象限中以曲线 $y=1/(1+x^2)$（$x>=x_0$）、线段 $O M$ 及 $x$ 正半轴为边界的无界区域，求 $D$ 绕 $x$ 轴旋转所成旋转体的体积.
#ezexam.solution(show-number: false)[
解　由已知得 $y'=-2x/(1+x^2)^2$，$y''=(6x^2-2)/(1+x^2)^3$. 令 $y''=0$ 解得 $x=sqrt(3)/3$，且 $y=3/4$，所以 $M=(sqrt(3)/3,3/4)$. 所求体积为
$ V=pi/3(3/4)^2 sqrt(3)/3+pi integral_(sqrt(3)/3)^(+infinity) 1/(1+x^2)^2 dif x. $
令 $x=tan t$，则
$ V=sqrt(3)/16 pi+pi integral_(pi/6)^(pi/2) cos^4 t dot sec^2 t dif t $
$ =sqrt(3)/16 pi+pi integral_(pi/6)^(pi/2) (1+cos 2t)/2 dif t $
$ =sqrt(3)/16 pi+pi(pi/6-sqrt(3)/8)=pi^2/6-sqrt(3)/16 pi. $
]
]
