#import "../../template.typ": collection
#show: collection.with(title: "定积分的应用分类汇编", subject: "定积分的应用")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：定积分的应用

#ezexam.question(label: n => [1987 数二 9])[
求由曲线 $y=1+sin x$ 与直线 $y=0,x=0,x=pi$ 围成的曲边梯形绕 $x$ 轴旋转而成的旋转体体积 $V$.
]

#ezexam.question(label: n => [1988 数一 7])[
设位于点 $(0,1)$ 的质点 $A$ 对质点 $M$ 的引力大小为 $k/r^2$（$k>0$ 为常数，$r$ 为质点 $A$ 与 $M$ 之间的距离），质点 $M$ 沿曲线 $y=sqrt(2x-x^2)$ 自 $B(2,0)$ 运动到 $O(0,0)$，求在此运动过程中质点 $A$ 对质点 $M$ 的引力所作的功.
]

#ezexam.question(label: n => [1988 数二 2（4）])[
由曲线 $y=sin^(3/2)x (0<=x<=pi)$ 与 $x$ 轴围成的平面图形绕 $x$ 轴旋转而成的旋转体体积为（　）.
#choices([$4/3$],[$4/3 pi$],[$2/3 pi^2$],[$2/3 pi$])
]

#ezexam.question(label: n => [1989 数二 2（3）])[
由曲线 $y=cos x (-pi/2<=x<=pi/2)$ 与 $x$ 轴所围成的图形，绕 $x$ 轴旋转一周所成的旋转体的体积为（　）.
#choices([$pi/2$],[$pi$],[$pi^2/2$],[$pi^2$])
]

#ezexam.question(label: n => [1989 数二 8])[
设抛物线 $y=a x^2+b x+c$ 过原点，当 $0<=x<=1$ 时 $y>=0$，又已知该抛物线与 $x$ 轴及直线 $x=1$ 所围成的面积为 $1/3$，试确定 $a,b,c$，使此图形绕 $x$ 轴旋转一周而成的旋转体的体积 $V$ 最小.
]

#ezexam.question(label: n => [1990 数一 9])[
质点 $P$ 沿着以 $A B$ 为直径的半圆周，从点 $A(1,2)$ 运动到点 $B(3,4)$ 过程中受变力 $bold(F)$ 作用（见图）.$bold(F)$ 的大小等于点 $P$ 与原点 $O$ 之间的距离，其方向垂直于线段 $O P$ 且与 $y$ 轴正向的夹角小于 $pi/2$. 求变力 $bold(F)$ 对质点 $P$ 所作的功.
#align(center)[#image("assets/1990-数一-1990-数学一-变力.svg", width: 48mm)]
]

#ezexam.question(label: n => [1991 数三 1（4）])[
质点以速度 $t sin(t^2)$ 米/秒作直线运动，则从时刻 $t_1=sqrt(pi/2)$ 秒到 $t_2=sqrt(pi)$ 秒内质点所经过的路程等于 #fillin(len: 4em)[] 米.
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
]

#ezexam.question(label: n => [1991 数三 6])[
曲线 $y=(x-1)(x-2)$ 和 $x$ 轴围成一平面图形，求此平面图形绕 $y$ 轴旋转一周所成的旋转体的体积.
]

#ezexam.question(label: n => [1991 数四 6、数五 7])[
假设曲线 $L_1:y=1-x^2$（$0<=x<=1$）、$x$ 轴和 $y$ 轴所围区域被曲线 $L_2:y=a x^2$ 分为面积相等的两部分，其中 $a$ 是大于零的常数. 试确定 $a$ 的值.
]

#ezexam.question(label: n => [1992 数二 1（5）])[
由曲线 $y=x e^x$ 与直线 $y=e x$ 所围成的图形的面积 $S=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数二 6])[
计算曲线 $y=ln(1-x^2)$ 上相应于 $0<=x<=1/2$ 的一段弧的长度.
]

#ezexam.question(label: n => [1993 数一 2（2）、数二 2（2）])[
双纽线 $(x^2+y^2)^2=x^2-y^2$ 所围成的区域面积可用定积分表示为（　）.
#choices[$2integral_0^(pi/4) cos 2theta dif theta$][$4integral_0^(pi/4) cos 2theta dif theta$][$2integral_0^(pi/4) sqrt(cos 2theta)dif theta$][$1/2 integral_0^(pi/4)(cos 2theta)^2 dif theta$]
]

#ezexam.question(label: n => [1993 数三 5])[
设平面图形 $A$ 由 $x^2+y^2<=2x$ 与 $y>=x$ 所确定，求图形 $A$ 绕直线 $x=2$ 旋转一周所得旋转体的体积.
]

#ezexam.question(label: n => [1993 数四 6])[
假设：（1）函数 $y=f(x)$（$0<=x<infinity$）满足条件 $f(0)=0$ 和 $0<=f(x)<=e^x-1$；（2）平行于 $y$ 轴的动直线 $M N$ 与曲线 $y=f(x)$ 和 $y=e^x-1$ 分别相交于点 $P_1$ 和 $P_2$；（3）曲线 $y=f(x)$、直线 $M N$ 与 $x$ 轴所围封闭图形的面积 $S$ 恒等于线段 $P_1 P_2$ 的长度. 求函数 $y=f(x)$ 的表达式.
]

#ezexam.question(label: n => [1994 数三 8])[
求曲线 $y=3-abs(x^2-1)$ 与 $x$ 轴围成的封闭图形绕直线 $y=3$ 旋转所得的旋转体体积.
]

#ezexam.question(label: n => [1995 数三 2（2）])[
曲线 $y=x(x-1)(2-x)$ 与 $x$ 轴所围图形的面积可表示为（　）.
#choices[$-integral_0^2 x(x-1)(2-x)dif x$][$integral_0^1 x(x-1)(2-x)dif x-integral_1^2 x(x-1)(2-x)dif x$][$-integral_0^1 x(x-1)(2-x)dif x+integral_1^2 x(x-1)(2-x)dif x$][$integral_0^2 x(x-1)(2-x)dif x$]
]

#ezexam.question(label: n => [1995 数三 3（5）])[
求摆线 $cases(x=1-cos t,y=t-sin t)$ 一拱（$0<=t<=2pi$）的弧长.
]

#ezexam.question(label: n => [1996 数一 3（1）])[
求心形线 $r=a(1+cos theta)$ 的全长，其中 $a>0$ 是常数.
]

#ezexam.question(label: n => [1996 数三 1（5）])[
由曲线 $y=x+1/x$、$x=2$ 及 $y=2$ 所围图形的面积 $S=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1996 数三 2（5）])[
设 $f(x),g(x)$ 在 $[a,b]$ 上连续，且 $g(x)<f(x)<m$（$m$ 为常数），则曲线 $y=g(x)$、$y=f(x)$、$x=a$ 及 $x=b$ 所围图形绕直线 $y=m$ 旋转而成的旋转体体积为（　）.
#choices[$integral_a^b pi[2m-f(x)+g(x)][f(x)-g(x)]dif x$][$integral_a^b pi[2m-f(x)-g(x)][f(x)-g(x)]dif x$][$integral_a^b pi[m-f(x)+g(x)][f(x)-g(x)]dif x$][$integral_a^b pi[m-f(x)-g(x)][f(x)-g(x)]dif x$]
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
]

#ezexam.question(label: n => [1996 数五 7])[
已知一抛物线通过 $x$ 轴上的两点 $A(1,0)$、$B(3,0)$.

（1）求证：两坐标轴与该抛物线所围图形的面积等于 $x$ 轴与该抛物线所围图形的面积；

（2）计算上述两个平面图形绕 $x$ 轴旋转一周所产生的两个旋转体体积之比.
]

#ezexam.question(label: n => [1997 数二 5])[
设曲线 $L$ 的极坐标方程为 $r=r(theta)$，$M(r,theta)$ 为 $L$ 上任一点，$M_0(2,0)$ 为 $L$ 上一定点. 若极径 $O M_0$、$O M$ 与曲线 $L$ 所围成的曲边扇形面积值等于 $L$ 上 $M_0,M$ 两点间弧长值的一半，求曲线 $L$ 的方程.
]

#ezexam.question(label: n => [1997 数二 6])[
设函数 $f(x)$ 在闭区间 $[0,1]$ 上连续，在开区间 $(0,1)$ 内大于零，并满足 $x f'(x)=f(x)+(3a)/2 x^2$（$a$ 为常数）. 又曲线 $y=f(x)$ 与 $x=1$、$y=0$ 所围的图形 $S$ 的面积值为2. 求函数 $y=f(x)$，并问 $a$ 为何值时，图形 $S$ 绕 $x$ 轴旋转一周所得旋转体的体积最小.
]

#ezexam.question(label: n => [1997 数四 6])[
求曲线 $y=x^2-2x$、$y=0$、$x=1$、$x=3$ 所围成的平面图形的面积 $S$，并求该平面图形绕 $y$ 轴旋转一周所得旋转体的体积 $V$.
]

#ezexam.question(label: n => [1998 数一 9、数二 8])[
设 $y=f(x)$ 是区间 $[0,1]$ 上的任一非负连续函数.

（1）试证存在 $x_0 in (0,1)$，使得在区间 $[0,x_0]$ 上以 $f(x_0)$ 为高的矩形面积，等于在区间 $[x_0,1]$ 上以 $y=f(x)$ 为曲边的曲边梯形面积.

（2）又设 $f(x)$ 在区间 $(0,1)$ 内可导且 $f'(x)>-frac(2f(x),x)$，证明（1）中的 $x_0$ 是唯一的.
]

#ezexam.question(label: n => [1998 数二 1（2）])[
曲线 $y=-x^3+x^2+2x$ 与 $x$ 轴所围成的图形的面积 $A=$ #fillin(len: 4em)[].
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
]

#ezexam.question(label: n => [1999 数二 1（4）])[
函数 $y=frac(x^2,sqrt(1-x^2))$ 在区间 $[frac(1,2),frac(sqrt(3),2)]$ 上的平均值为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2002 数二 1（2）])[
由曲线 $y=x e^(-x) (0<=x<+infinity)$ 与 $x$ 轴所围成的平面图形的面积为#fillin(len: 4em)[].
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
]

#ezexam.question(label: n => [2003 数一 6])[
某建筑工程打地基时，需用汽锤将桩打进土层. 汽锤每次击打，都将克服土层对桩的阻力而作功. 设土层对桩的阻力的大小与桩被打进地下的深度成正比（比例系数为 $k,k>0$），汽锤第一次击打将桩打进地下 $a$ m. 根据设计方案，要求汽锤每次击打桩时所作的功与前一次击打时所作的功之比为常数 $r (0<r<1)$. 问

（1）汽锤击打桩3次后，可将桩打进地下多深？

（2）若击打次数不限，汽锤至多能将桩打进地下多深？

（注：m表示长度单位米.）
]

#ezexam.question(label: n => [2003 数二 1（4）])[
设曲线的极坐标方程为 $rho=e^(a theta) (a>0)$，则该曲线上相应于 $theta$ 从0变到 $2 pi$ 的一段弧与极轴所围成的图形的面积为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2003 数四 8])[
设某商品从时刻0到时刻 $t$ 的销售量为 $x(t)=k t,t in [0,T],(k>0)$. 欲在 $T$ 时将数量为 $A$ 的该商品销售完，试求

（1）$t$ 时的商品剩余量，并确定 $k$ 的值；

（2）在时间段 $[0,T]$ 上的平均剩余量.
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
]

#ezexam.question(label: n => [2007 数二 18])[
设 $D$ 是位于曲线 $y=sqrt(x)a^(-x/(2a)) (a>1,0<=x<+infinity)$ 下方、$x$ 轴上方的无界区域.

（Ⅰ）求区域 $D$ 绕 $x$ 轴旋转一周所成旋转体的体积 $V(a)$；

（Ⅱ）当 $a$ 为何值时，$V(a)$ 最小？并求此最小值.
]

#ezexam.question(label: n => [2008 数二 19])[
设 $f(x)$ 是区间 $[0,+infinity)$ 上具有连续导数的单调增加函数，且 $f(0)=1$. 对任意的 $t in [0,+infinity)$，直线 $x=0$，$x=t$，曲线 $y=f(x)$ 以及 $x$ 轴所围成的曲边梯形绕 $x$ 轴旋转一周生成一旋转体. 若该旋转体的侧面积在数值上等于其体积的2倍，求函数 $f(x)$ 的表达式.
]

#ezexam.question(label: n => [2009 数三 19])[
设曲线 $y=f(x)$，其中 $f(x)$ 是可导函数，且 $f(x)>0$. 已知曲线 $y=f(x)$ 与直线 $y=0,x=1$ 及 $x=t(t>1)$ 所围成的曲边梯形绕 $x$ 轴旋转一周所得的立体体积值是该曲边梯形面积值的 $pi t$ 倍，求该曲线的方程.
]

#ezexam.question(label: n => [2010 数三 10])[
设位于曲线 $y=1/sqrt(x(1+ln^2 x))(e<=x<+infinity)$ 下方、$x$ 轴上方的无界区域为 $G$，则 $G$ 绕 $x$ 轴旋转一周所得空间区域的体积为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2010 数二 12])[
当 $0<=theta<=pi$ 时，对数螺线 $r=e^theta$ 的弧长为 #fillin(len: 4em)[].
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
]

#ezexam.question(label: n => [2011 数一 9、数二 11])[
曲线 $y=integral_0^x tan t dif t(0<=x<=pi/4)$ 的弧长 $s=$ #fillin(len: 4em)[].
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
]

#ezexam.question(label: n => [2013 数二 11])[
设封闭曲线 $L$ 的极坐标方程为 $r=cos 3theta (-pi/6<=theta<=pi/6)$，则 $L$ 所围平面图形的面积是#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2014 数二 13])[
一根长度为1的细棒位于 $x$ 轴的区间 $[0,1]$ 上，若其线密度 $rho(x)=-x^2+2x+1$，则该细棒的质心坐标 $overline(x)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2016 数二 20])[
设 $D$ 是由曲线 $y=sqrt(1-x^2)$（$0<=x<=1$）与 $cases(x=cos^3 t,y=sin^3 t)$（$0<=t<=pi/2$）围成的平面区域，求 $D$ 绕 $x$ 轴旋转一周所得旋转体的体积和表面积.
]

#ezexam.question(label: n => [2018 数二 20])[
已知曲线 $L:y=4/9 x^2$（$x>=0$），点 $O(0,0)$，点 $A(0,1)$. 设 $P$ 是 $L$ 上的动点，$S$ 是直线 $O A$ 与直线 $A P$ 及曲线 $L$ 所围图形的面积. 若 $P$ 运动到点 $(3,4)$ 时沿 $x$ 轴正向的速度是 4，求此时 $S$ 关于时间 $t$ 的变化率.
]

#ezexam.question(label: n => [2019 数一 17、数三 18])[
求由曲线 $y=e^(-x)sin x$（$x>=0$）与 $x$ 轴之间图形的面积.
]

#ezexam.question(label: n => [2019 数二 12])[
曲线 $y=ln cos x$（$0<=x<=pi/6$）的弧长为#fillin[].
]

#ezexam.question(label: n => [2019 数二 19])[
设 $n$ 是正整数，记 $S_n$ 为曲线 $y=e^(-x)sin x$（$0<=x<=n pi$）与 $x$ 轴所围图形的面积. 求 $S_n$，并求 $lim_(n->infinity)S_n$.
]

#ezexam.question(label: n => [2020 数三 12])[
设平面区域 $D={(x,y) | x/2<=y<=1/(1+x^2),0<=x<=1}$，则 $D$ 绕 $y$ 轴旋转所成的旋转体的体积为#fillin[].
]

#ezexam.question(label: n => [2020 数二 12])[
斜边长为 $2a$ 的等腰直角三角形平板铅直地沉没在水中，且斜边与水面相齐. 记重力加速度为 $g$，水的密度为 $rho$，则该平板一侧所受的水压力为#fillin[].
]

#ezexam.question(label: n => [2020 数二 18])[
设函数 $f(x)$ 的定义域为 $(0,+infinity)$ 且满足 $2f(x)+x^2 f(1/x)=(x^2+2x)/sqrt(1+x^2)$. 求 $f(x)$，并求由曲线 $y=f(x),y=1/2,y=sqrt(3)/2$ 及 $y$ 轴所围图形绕 $x$ 轴旋转所得旋转体的体积.
]

#ezexam.question(label: n => [2020 数二 21])[
设函数 $f(x)$ 可导，且 $f'(x)>0$. 曲线 $y=f(x)$（$x>=0$）经过坐标原点，其上任意一点 $M$ 处的切线与 $x$ 轴交于 $T$，又 $M P$ 垂直 $x$ 轴于点 $P$. 已知曲线 $y=f(x)$、直线 $M P$ 以及 $x$ 轴所围图形的面积与 $triangle M T P$ 的面积之比恒为 $3:2$，求满足上述条件的曲线的方程.
]

#ezexam.question(label: n => [2021 数三 13])[
设平面区域 $D$ 由曲线段 $y=sqrt(x)sin pi x$（$0<=x<=1$）与 $x$ 轴围成，则 $D$ 绕 $x$ 轴旋转所成的旋转体的体积为#fillin[].
]

#ezexam.question(label: n => [2023 数二 19、数三 18])[
已知平面区域 $D={(x,y) | 0<=y<=1/(x sqrt(1+x^2)),x>=1}$.

（1）求 $D$ 的面积；

（2）求 $D$ 绕 $x$ 轴旋转所成旋转体的体积.
]

#ezexam.question(label: n => [2023 数二 12])[
曲线 $y=integral_(-sqrt(3))^x sqrt(3-t^2)dif t$ 的弧长为#fillin[].
]

#ezexam.question(label: n => [2024 数二 15])[
某物体以速度 $v(t)=t+k sin pi t$ 做直线运动，若它从 $t=0$ 到 $t=3$ 的时间段内平均速度是 $5/2$，则 $k=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2024 数二 19])[
设 $t>0$，平面有界区域 $D$ 由曲线 $y=sqrt(x)e^(-x)$ 与直线 $x=t$，$x=2t$ 及 $x$ 轴围成，$D$ 绕 $x$ 轴旋转一周所成旋转体的体积为 $V(t)$，求 $V(t)$ 的最大值.
]

#ezexam.question(label: n => [2025 数二 6])[
设单位质点 $P,Q$ 分别位于点 $(0,0)$ 和 $(0,1)$ 处，$P$ 从点 $(0,0)$ 出发沿 $x$ 轴正向移动，记 $G$ 为引力常量，则当质点 $P$ 移动到点 $(1,0)$ 时，克服质点 $Q$ 的引力所做的功为（　）.
#choices([$integral_0^1 G/(x^2+1) dif x$],[$integral_0^1 (G x)/(x^2+1)^(3/2) dif x$],[$integral_0^1 G/(x^2+1)^(3/2) dif x$],[$integral_0^1 (G(x+1))/(x^2+1)^(3/2) dif x$])
]

#ezexam.question(label: n => [2026 数二 4])[
设线密度为1的细直棒的两个端点分别位于点 $(-1,0)$ 和点 $(1,0)$，质量为 $m$ 的质点位于点 $(0,1)$，$G$ 为引力常量，则该细直棒对该质点的引力大小为（　）.
#choices([$integral_0^1 (2G m x)/(x^2+1)^(1/2) dif x$],[$integral_0^1 (2G m)/(x^2+1)^(1/2) dif x$],[$integral_0^1 (2G m x)/(x^2+1)^(3/2) dif x$],[$integral_0^1 (2G m)/(x^2+1)^(3/2) dif x$])
]

#ezexam.question(label: n => [2026 数二 15])[
函数 $f(x)=ln(2+x)$ 在区间 $[0,2]$ 上的平均值为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2026 数二 20])[
已知 $M(x_0,y_0)$ 是曲线 $y=1/(1+x^2)$（$x>=0$）的拐点，$O$ 为坐标原点. 记 $D$ 是第一象限中以曲线 $y=1/(1+x^2)$（$x>=x_0$）、线段 $O M$ 及 $x$ 正半轴为边界的无界区域，求 $D$ 绕 $x$ 轴旋转所成旋转体的体积.
]
