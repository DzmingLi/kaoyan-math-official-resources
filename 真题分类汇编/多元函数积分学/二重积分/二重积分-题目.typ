#import "../../template.typ": collection
#show: collection.with(title: "二重积分分类汇编", subject: "二重积分")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：二重积分

#ezexam.question(label: n => [1987 数三 8、数四 10])[
设 $D$ 是由曲线 $y=x^3$ 与直线 $y=x$ 在第一象限内围成的封闭区域，求 $integral.double_D e^(x^2)dif x dif y$.
]

#ezexam.question(label: n => [1989 数四 3（4）])[
求二重积分 $integral.double_D (1-x^2-y^2)/(1+x^2+y^2)dif x dif y$，其中 $D$ 是 $x^2+y^2=1,x=0$ 和 $y=0$ 所围成的区域在第一象限部分.
]

#ezexam.question(label: n => [1990 数三 3（2）、数四 3（4）])[
计算二重积分 $integral.double_D x e^(-y^2)dif x dif y$，其中 $D$ 是由曲线 $y=4x^2$ 和 $y=9x^2$ 在第一象限所围成的区域.
]

#ezexam.question(label: n => [1991 数一 2（4）、数二 2（4）])[
设 $D$ 是 $x O y$ 平面上以 $(1,1)$、$(-1,1)$ 和 $(-1,-1)$ 为顶点的三角形区域，$D_1$ 是 $D$ 在第一象限的部分，则 $integral.double_D (x y+cos x sin y) dif x dif y$ 等于
#choices([$2 integral.double_(D_1) cos x sin y dif x dif y$.],[$2 integral.double_(D_1) x y dif x dif y$.],[$4 integral.double_(D_1)(x y+cos x sin y) dif x dif y$.],[0.])
]

#ezexam.question(label: n => [1991 数二 4（2）])[
计算 $I=integral.double_S -y dif z dif x+(z+1)dif x dif y$，其中 $S$ 是圆柱面 $x^2+y^2=4$ 被平面 $x+z=2$ 和 $z=0$ 所截出部分的外侧.
]

#ezexam.question(label: n => [1991 数四 4])[
计算二重积分 $I=integral.double_D y dif x dif y$，其中 $D$ 是由 $x$ 轴、$y$ 轴与曲线 $sqrt(x/a)+sqrt(y/b)=1$ 所围成的区域，$a>0,b>0$.
]

#ezexam.question(label: n => [1992 数三 1（3）])[
交换积分次序 $integral_0^1 dif y integral_(sqrt(y))^(sqrt(2-y^2)) f(x,y)dif x=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1994 数一 1（4）、数二 1（4）])[
设区域 $D$ 为 $x^2+y^2<=R^2$，则 $integral.double_D (x^2/a^2+y^2/b^2)dif x dif y=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1994 数四 3])[
计算二重积分 $integral.double_D (x+y)dif x dif y$，其中 $D={(x,y)|x^2+y^2<=x+y+1}$.
]

#ezexam.question(label: n => [1995 数二 3（3）])[
计算二重积分 $integral.double_D x^2 y dif x dif y$，其中 $D$ 是由双曲线 $x^2-y^2=1$ 及直线 $y=0$、$y=1$ 所围成的平面区域.
]

#ezexam.question(label: n => [1996 数四 2（1）])[
累次积分 $integral_0^(pi/2)dif theta integral_0^(cos theta)f(r cos theta,r sin theta)r dif r$ 可以写成（　）.
#choices[$integral_0^1 dif y integral_0^sqrt(y-y^2)f(x,y)dif x$][$integral_0^1 dif y integral_0^sqrt(1-y^2)f(x,y)dif x$][$integral_0^1 dif x integral_0^1 f(x,y)dif y$][$integral_0^1 dif x integral_0^sqrt(x-x^2)f(x,y)dif y$]
]

#ezexam.question(label: n => [1997 数三 8])[
设函数 $f(t)$ 在 $[0,+infinity)$ 上连续，且满足方程
$ f(t)=e^(4pi t^2)+integral.double_(x^2+y^2<=4t^2)f(1/2 sqrt(x^2+y^2))dif x dif y. $
求 $f(t)$.
]

#ezexam.question(label: n => [1997 数四 8])[
设 $D$ 是以点 $O(0,0)$、$A(1,2)$ 和 $B(2,1)$ 为顶点的三角形区域，求 $integral.double_D x dif x dif y$.
]

#ezexam.question(label: n => [1998 数三 4、数四 5])[
设 $D={(x,y)|x^2+y^2<=x}$，求 $integral.double_D sqrt(x) dif x dif y$.
]

#ezexam.question(label: n => [1999 数三 2（2）、数四 2（2）])[
设 $f(x,y)$ 连续，且 $f(x,y)=x y+integral.double_D f(u,v)dif u dif v$，其中 $D$ 是由 $y=0,y=x^2,x=1$ 所围区域，则 $f(x,y)$ 等于（　）.
#choices[$x y$.][$2x y$.][$x y+frac(1,8)$.][$x y+1$.]
]

#ezexam.question(label: n => [1999 数三 4、数四 4])[
计算二重积分 $integral.double_D y dif x dif y$，其中 $D$ 是由直线 $x=-2,y=0,y=2$ 以及曲线 $x=-sqrt(2y-y^2)$ 所围成的平面区域.
]

#ezexam.question(label: n => [2000 数一 2（2）])[
设 $S:x^2+y^2+z^2=a^2$（$z>=0$），$S_1$ 为 $S$ 在第一卦限中的部分，则有（　）.
#choices[$integral.double_S x dif S=4integral.double_(S_1) x dif S$.][$integral.double_S y dif S=4integral.double_(S_1) x dif S$.][$integral.double_S z dif S=4integral.double_(S_1) x dif S$.][$integral.double_S x y z dif S=4integral.double_(S_1) x y z dif S$.]
]

#ezexam.question(label: n => [2000 数三 4])[
计算二重积分 $integral.double_D frac(sqrt(x^2+y^2),sqrt(4a^2-x^2-y^2))dif sigma$，其中 $D$ 是由曲线 $y=-a+sqrt(a^2-x^2)$（$a>0$）和直线 $y=-x$ 围成的区域.
]

#ezexam.question(label: n => [2001 数三 5、数四 5])[
求二重积分 $integral.double_D y[1+x e^(1/2 (x^2+y^2))] dif x dif y$ 的值，其中 $D$ 是由直线 $y=x,y=-1$ 及 $x=1$ 围成的平面区域.
]

#ezexam.question(label: n => [2002 数一 5])[
计算二重积分 $integral.double_D e^(max{x^2,y^2}) dif x dif y$，其中 $D={(x,y)|0<=x<=1,0<=y<=1}$.
]

#ezexam.question(label: n => [2002 数三 1（2）])[
交换积分次序：$integral_0^(1/4) dif y integral_y^sqrt (y) f(x,y) dif x+integral_(1/4)^(1/2) dif y integral_y^(1/2) f(x,y) dif x=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2002 数四 6])[
设闭区域 $D:x^2+y^2<=y,x>=0$.$f(x,y)$ 为 $D$ 上的连续函数，且
$ f(x,y)=sqrt(1-x^2-y^2)-8/pi integral.double_D f(u,v) dif u dif v. $
求 $f(x,y)$.
]

#ezexam.question(label: n => [2003 数三 1（3）、数四 1（3）])[
设 $a>0,f(x)=g(x)=cases(a & 0<=x<=1,0 & #text[其他])$，而 $D$ 表示全平面，则 $I=integral.double_D f(x)g(y-x) dif x dif y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2003 数三 5、数四 5])[
计算二重积分
$ I=integral.double_D e^(-(x^2+y^2-pi)) sin(x^2+y^2) dif x dif y, $
其中积分区域 $D={(x,y) | x^2+y^2<=pi}$.
]

#ezexam.question(label: n => [2004 数三 16、数四 16])[
求 $integral.double_D(sqrt(x^2+y^2)+y)dif sigma$，其中 $D$ 是由圆 $x^2+y^2=4$ 和 $(x+1)^2+y^2=1$ 所围成的平面区域（如下图）.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 circle((0,0),radius:2,fill:rgb("eeeeee"));circle((-1,0),radius:1,fill:white)
 line((-2.5,0),(2.7,0),mark:(end:">"));line((0,-2.4),(0,2.6),mark:(end:">"))
 content((2.7,0),$x$,anchor:"north");content((0,2.6),$y$,anchor:"east");content((.1,-.1),$O$,anchor:"north-west");content((.8,.9),$D$)
})
]

#ezexam.question(label: n => [2004 数二 12])[
设函数 $f(u)$ 连续，区域 $D={(x,y)|x^2+y^2<=2y}$，则 $integral.double_D f(x y) dif x dif y$ 等于
#choices([$integral_(-1)^1 dif x integral_(-sqrt(1-x^2))^sqrt(1-x^2) f(x y) dif y$.],[$2integral_0^2 dif y integral_0^sqrt(2y-y^2) f(x y) dif x$.],[$integral_0^pi dif theta integral_0^(2sin theta) f(r^2 sin theta cos theta) dif r$.],[$integral_0^pi dif theta integral_0^(2sin theta) f(r^2 sin theta cos theta)r dif r$.])
]

#ezexam.question(label: n => [2005 数一 15])[
设 $D={(x,y)|x^2+y^2<=sqrt(2),x>=0,y>=0}$，$[1+x^2+y^2]$ 表示不超过 $1+x^2+y^2$ 的最大整数. 计算二重积分 $integral.double_D x y[1+x^2+y^2]dif x dif y$.
]

#ezexam.question(label: n => [2005 数三 8、数四 8])[
设 $I_1=integral.double_D cos sqrt(x^2+y^2)dif sigma,I_2=integral.double_D cos(x^2+y^2)dif sigma,I_3=integral.double_D cos((x^2+y^2)^2)dif sigma$，其中 $D={(x,y)|x^2+y^2<=1}$，则
#choices([$I_3>I_2>I_1$.],[$I_1>I_2>I_3$.],[$I_2>I_1>I_3$.],[$I_3>I_1>I_2$.])
]

#ezexam.question(label: n => [2005 数二 21、数三 17、数四 17])[
计算二重积分 $integral.double_D |x^2+y^2-1|dif sigma$，其中 $D={(x,y)|0<=x<=1,0<=y<=1}$.
]

#ezexam.question(label: n => [2005 数二 10])[
设区域 $D={(x,y) | x^2+y^2<=4,x>=0,y>=0}$，$f(x)$ 为 $D$ 上的正值连续函数，$a,b$ 为常数，则 $integral.double_D (a sqrt(f(x))+b sqrt(f(y)))/(sqrt(f(x))+sqrt(f(y))) dif sigma=$
#choices([$a b pi$.],[$(a b)/2 pi$.],[$(a+b)pi$.],[$(a+b)/2 pi$.])
]

#ezexam.question(label: n => [2006 数一 15、数二 17])[
设区域 $D={(x,y)|x^2+y^2<=1,x>=0}$，计算二重积分 $I=integral.double_D(1+x y)/(1+x^2+y^2)dif x dif y$.
]

#ezexam.question(label: n => [2006 数三 16、数四 16])[
计算二重积分 $integral.double_D sqrt(y^2-x y)dif x dif y$，其中 $D$ 是由直线 $y=x,y=1,x=0$ 所围成的平面区域.
]

#ezexam.question(label: n => [2007 数二 22、数三 18、数四 18])[
设二元函数
$ f(x,y)=cases(x^2 & |x|+|y|<=1,1/sqrt(x^2+y^2) & 1<|x|+|y|<=2), $
计算二重积分 $integral.double_D f(x,y)dif sigma$，其中 $D={(x,y)||x|+|y|<=2}$.
]

#ezexam.question(label: n => [2008 数二 6、数三 4])[
设函数 $f$ 连续. 若 $F(u,v)=integral.double_(D_(u v)) f(x^2+y^2)/sqrt(x^2+y^2) dif x dif y$，其中区域 $D_(u v)$ 为图中阴影部分，则 $(partial F)/(partial u)=$（　）.
#import "@preview/cetz:0.5.2": canvas, draw
#canvas({
 import draw: *
 let pt(r,a)=(r*calc.cos(a),r*calc.sin(a))
 let v=35deg
 line((-0.3,0),(3.8,0),mark:(end:"stealth"));line((0,-0.3),(0,3.8),mark:(end:"stealth"))
 arc((0,0),anchor:"origin",start:0deg,stop:90deg,radius:1.5);arc((0,0),anchor:"origin",start:0deg,stop:90deg,radius:3)
 line((0,0),pt(3,v));arc((0,0),anchor:"origin",start:0deg,stop:v,radius:0.6)
 for a in range(0,35,step:5) {line(pt(1.55,a*1deg),pt(2.95,(a+4)*1deg),stroke:0.4pt)}
 content((3.9,0),$x$);content((0,4),$y$);content((-0.2,-0.2),$O$);content((0.8,0.2),$v$)
 content((1.25,1.85),$x^2+y^2=1$);content((2.4,3.1),$x^2+y^2=u^2$);content((2.25,0.65),$D_(u v)$)
})
#choices([$v f(u^2)$], [$v/u f(u^2)$], [$v f(u)$], [$v/u f(u)$])
]

#ezexam.question(label: n => [2008 数三 11])[
设 $D={(x,y)bar x^2+y^2<=1}$，则 $integral.double_D (x^2-y)dif x dif y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2008 数二 18、数三 17])[
计算 $integral.double_D max{x y,1}dif x dif y$，其中 $D={(x,y)bar 0<=x<=2,0<=y<=2}$.
]

#ezexam.question(label: n => [2009 数一 2])[
如图，正方形 ${ (x,y) | |x|<=1,|y|<=1 }$ 被其对角线划分为四个区域 $D_k(k=1,2,3,4)$，$I_k=integral.double_(D_k)y cos x dif x dif y$，则 $max_(1<=k<=4){I_k}=$ #fillin(len: 4em)[].
#import "@preview/cetz:0.5.2": canvas, draw
#canvas({
 import draw: *
 line((-1,-1),(1,-1),(1,1),(-1,1),close:true)
 line((-1,-1),(1,1));line((-1,1),(1,-1))
 line((-1.5,0),(1.6,0),mark:(end:">"));line((0,-1.5),(0,1.6),mark:(end:">"))
 for (pos,label) in (((0,.6),$D_1$),((-.6,0),$D_2$),((0,-.6),$D_3$),((.6,0),$D_4$),((1.6,-.15),$x$),((-.15,1.6),$y$),((-.14,-.14),$O$),((1.1,-.15),[1]),((-1.1,-.15),[−1]),((-.15,1.1),[1]),((-.15,-1.1),[−1])) {content(pos,label)}
})
#choices([$I_1$.],[$I_2$.],[$I_3$.],[$I_4$.])
]

#ezexam.question(label: n => [2009 数二 19、数三 17])[
计算二重积分 $integral.double_D(x-y)dif x dif y$，其中 $D={(x,y)|(x-1)^2+(y-1)^2<=2,y>=x}$.
]

#ezexam.question(label: n => [2010 数三 16])[
计算二重积分 $integral.double_D(x+y)^3 dif x dif y$，其中 $D$ 由曲线 $x=sqrt(1+y^2)$ 与直线 $x+sqrt(2)y=0$ 及 $x-sqrt(2)y=0$ 围成.
]

#ezexam.question(label: n => [2010 数二 20])[
计算二重积分 $I=integral.double_D r^2 sin theta sqrt(1-r^2 cos 2theta)dif r dif theta$，其中 $D={(r,theta)|0<=r<=sec theta,0<=theta<=pi/4}$.
]

#ezexam.question(label: n => [2011 数一 19、数二 21])[
已知函数 $f(x,y)$ 具有二阶连续偏导数，且 $f(1,y)=0,f(x,1)=0,integral.double_D f(x,y)dif x dif y=a$，其中 $D={(x,y)|0<=x<=1,0<=y<=1}$. 计算二重积分 $I=integral.double_D x y f''_(x y)(x,y)dif x dif y$.
]

#ezexam.question(label: n => [2011 数三 19])[
设函数 $f(x)$ 在区间 $[0,1]$ 上具有连续导数，$f(0)=1$，且满足
$ integral.double_(D_t)f'(x+y)dif x dif y=integral.double_(D_t)f(t)dif x dif y, $
其中 $D_t={(x,y)|0<=y<=t-x,0<=x<=t}(0<t<=1)$，求 $f(x)$ 的表达式.
]

#ezexam.question(label: n => [2011 数二 13])[
设平面区域 $D$ 由直线 $y=x$，圆 $x^2+y^2=2y$ 及 $y$ 轴所围成，则二重积分 $integral.double_D x y dif sigma=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2012 数三 16])[
计算二重积分 $integral.double_D e^x x y dif x dif y$，其中 $D$ 是以曲线 $y=sqrt(x),y=1/sqrt(x)$ 及 $y$ 轴为边界的无界区域.
]

#ezexam.question(label: n => [2012 数二 6])[
设区域 $D$ 由曲线 $y=sin x,x=±pi/2,y=1$ 围成，则 $integral.double_D(x y^5-1)dif x dif y=$
#choices([$pi$.],[2.],[$-2$.],[$-pi$.])
]

#ezexam.question(label: n => [2012 数二 18])[
计算二重积分 $integral.double_D x y dif sigma$，其中区域 $D$ 由曲线 $r=1+cos theta (0<=theta<=pi)$ 与极轴围成.
]

#ezexam.question(label: n => [2013 数二 6、数三 3])[
设 $D_k$ 是圆域 $D={(x,y) bar x^2+y^2<=1}$ 在第 $k$ 象限的部分，记 $I_k=integral.double_(D_k)(y-x)dif x dif y (k=1,2,3,4)$，则
#choices([$I_1>0$.],[$I_2>0$.],[$I_3>0$.],[$I_4>0$.])
]

#ezexam.question(label: n => [2013 数二 17、数三 17])[
设平面区域 $D$ 由直线 $x=3y,y=3x$ 及 $x+y=8$ 围成，计算 $integral.double_D x^2 dif x dif y$.
]

#ezexam.question(label: n => [2014 数二 17、数三 16])[
设平面区域 $D={(x,y) bar 1<=x^2+y^2<=4,x>=0,y>=0}$，计算 $integral.double_D (x sin(pi sqrt(x^2+y^2)))/(x+y)dif x dif y$.
]

#ezexam.question(label: n => [2015 数一 4、数二 6])[
设 $D$ 是第一象限中由曲线 $2x y=1,4x y=1$ 与直线 $y=x,y=sqrt(3)x$ 围成的平面区域，函数 $f(x,y)$ 在 $D$ 上连续，则 $integral.double_D f(x,y)dif x dif y=$
#choices([$integral_(pi/4)^(pi/3)dif theta integral_(1/(2sin 2theta))^(1/(sin 2theta)) f(r cos theta,r sin theta)dif r$.], [$integral_(pi/4)^(pi/3)dif theta integral_(1/sqrt(2sin 2theta))^(1/sqrt(sin 2theta)) r f(r cos theta,r sin theta)dif r$.], [$integral_(pi/4)^(pi/3)dif theta integral_(1/(2sin 2theta))^(1/(sin 2theta)) r f(r cos theta,r sin theta)dif r$.], [$integral_(pi/4)^(pi/3)dif theta integral_(1/sqrt(2sin 2theta))^(1/sqrt(sin 2theta)) f(r cos theta,r sin theta)dif r$.])
]

#ezexam.question(label: n => [2015 数三 3])[
设 $D={(x,y)|x^2+y^2<=2x,x^2+y^2<=2y}$，函数 $f(x,y)$ 在 $D$ 上连续，则 $integral.double_D f(x,y)dif x dif y=$
#choices([$integral_0^(pi/4)dif theta integral_0^(2cos theta)f(r cos theta,r sin theta)r dif r+integral_(pi/4)^(pi/2)dif theta integral_0^(2sin theta)f(r cos theta,r sin theta)r dif r$.], [$integral_0^(pi/4)dif theta integral_0^(2sin theta)f(r cos theta,r sin theta)r dif r+integral_(pi/4)^(pi/2)dif theta integral_0^(2cos theta)f(r cos theta,r sin theta)r dif r$.], [$2integral_0^1 dif x integral_(1-sqrt(1-x^2))^x f(x,y)dif y$.], [$2integral_0^1 dif x integral_x^sqrt(2x-x^2)f(x,y)dif y$.])
]

#ezexam.question(label: n => [2015 数二 18、数三 16])[
计算二重积分 $integral.double_D x(x+y)dif x dif y$，其中 $D={(x,y)|x^2+y^2<=2,y>=x^2}$.
]

#ezexam.question(label: n => [2016 数一 15])[
已知平面区域 $D={(r,theta)|2<=r<=2(1+cos theta),-pi/2<=theta<=pi/2}$，计算二重积分 $integral.double_D x dif x dif y$.
]

#ezexam.question(label: n => [2016 数三 3])[
设 $J_i=integral.double_ (D_i) root(3,x-y) dif x dif y$（$i=1,2,3$），其中
$ D_1={(x,y) bar.v 0<=x<=1,0<=y<=1}, \
D_2={(x,y) bar.v 0<=x<=1,0<=y<=sqrt(x)}, \
D_3={(x,y) bar.v 0<=x<=1,x^2<=y<=1}, $
则（　）.
#choices([$J_1<J_2<J_3$],[$J_3<J_1<J_2$],[$J_2<J_3<J_1$],[$J_2<J_1<J_3$])
]

#ezexam.question(label: n => [2016 数三 12])[
设 $D={(x,y) bar.v abs(x)<=y<=1,-1<=x<=1}$，则 $integral.double_D x^2 e^(-y^2) dif x dif y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2016 数二 18])[
设 $D$ 是由直线 $y=1$，$y=x$，$y=-x$ 围成的有界区域，计算二重积分 $integral.double_D (x^2-x y-y^2)/(x^2+y^2) dif x dif y$.
]

#ezexam.question(label: n => [2017 数三 16])[
计算积分 $integral.double_D y^3/(1+x^2+y^4)^2 dif x dif y$，其中 $D$ 是第一象限中以曲线 $y=sqrt(x)$ 与 $x$ 轴为边界的无界区域.
]

#ezexam.question(label: n => [2017 数二 20])[
已知平面区域 $D={(x,y) bar.v x^2+y^2<=2y}$，计算二重积分 $integral.double_D (x+1)^2 dif x dif y$.
]

#ezexam.question(label: n => [2018 数三 16])[
设平面区域 $D$ 由曲线 $y=sqrt(3(1-x^2))$ 与直线 $y=sqrt(3)x$ 及 $y$ 轴围成，计算二重积分 $integral.double_D x^2 dif x dif y$.
]

#ezexam.question(label: n => [2018 数二 17])[
设平面区域 $D$ 由曲线 $cases(x=t-sin t,y=1-cos t)$（$0<=t<=2pi$）与 $x$ 轴围成，计算二重积分 $integral.double_D (x+2y) dif x dif y$.
]

#ezexam.question(label: n => [2019 数二 5])[
已知平面区域 $D={(x,y) | abs(x)+abs(y)<=pi/2}$，记 $I_1=integral.double_D sqrt(x^2+y^2)dif x dif y$，$I_2=integral.double_D sin sqrt(x^2+y^2)dif x dif y$，$I_3=integral.double_D (1-cos sqrt(x^2+y^2))dif x dif y$，则（　）.
#choices([$I_3<I_2<I_1$.],[$I_2<I_1<I_3$.],[$I_1<I_2<I_3$.],[$I_2<I_3<I_1$.])
]

#ezexam.question(label: n => [2019 数二 18])[
已知平面区域 $D={(x,y) | abs(x)<=y,(x^2+y^2)^3<=y^4}$，计算二重积分 $integral.double_D (x+y)/sqrt(x^2+y^2)dif x dif y$.
]

#ezexam.question(label: n => [2020 数三 18])[
设 $D={(x,y) | x^2+y^2<=1,y>=0}$，连续函数 $f(x,y)$ 满足 $f(x,y)=y sqrt(1-x^2)+x integral.double_D f(x,y)dif x dif y$，求 $integral.double_D x f(x,y)dif x dif y$.
]

#ezexam.question(label: n => [2020 数二 19])[
设平面区域 $D$ 由直线 $x=1,x=2,y=x$ 与 $x$ 轴围成，计算 $integral.double_D sqrt(x^2+y^2)/x dif x dif y$.
]

#ezexam.question(label: n => [2021 数一 20])[
设 $D subset bold(R)^2$ 是有界单连通区域，$I(D)=integral.double_D (4-x^2-y^2)dif x dif y$ 取得最大值的积分区域为 $D_1$.

（1）求 $I(D_1)$ 的值；

（2）计算 $integral_(partial D_1) ((x e^(x^2+4y^2)+y)dif x+(4y e^(x^2+4y^2)-x)dif y)/(x^2+4y^2)$，其中 $partial D_1$ 是 $D_1$ 的正向边界.
]

#ezexam.question(label: n => [2021 数三 19])[
设有界区域 $D$ 是圆 $x^2+y^2=1$ 和直线 $y=x$ 以及 $x$ 轴在第一象限围成的部分，计算二重积分 $integral.double_D e^((x+y)^2)(x^2-y^2)dif x dif y$.
]

#ezexam.question(label: n => [2021 数二 21])[
设平面区域 $D$ 由曲线 $(x^2+y^2)^2=x^2-y^2$（$x>=0,y>=0$）与 $x$ 轴围成，计算二重积分 $integral.double_D x y dif x dif y$.
]

#ezexam.question(label: n => [2022 数一 18、数二 19、数三 19])[
已知平面区域 $D={(x,y) | y-2<=x<=sqrt(4-y^2),0<=y<=2}$，计算 $I=integral.double_D (x-y)^2/(x^2+y^2)dif x dif y$.
]

#ezexam.question(label: n => [2023 数三 19])[
已知平面区域 $D={(x,y) | (x-1)^2+y^2<=1}$，计算二重积分 $integral.double_D abs(sqrt(x^2+y^2)-1)dif x dif y$.
]

#ezexam.question(label: n => [2023 数二 20])[
设平面有界区域 $D$ 位于第一象限，由曲线 $x^2+y^2-x y=1$、$x^2+y^2-x y=2$ 与直线 $y=sqrt(3)x,y=0$ 围成，计算 $integral.double_D 1/(3x^2+y^2)dif x dif y$.
]

#ezexam.question(label: n => [2024 数一 17])[
已知平面区域 $D={(x,y) bar.v sqrt(1-y^2)<=x<=1,-1<=y<=1}$，计算 $integral.double_D x/sqrt(x^2+y^2) dif x dif y$.
]

#ezexam.question(label: n => [2024 数二 17、数三 17])[
设平面有界区域 $D$ 位于第一象限，由曲线 $x y=1/3$，$x y=3$ 与直线 $y=1/3 x$，$y=3x$ 围成，计算 $integral.double_D (1+x-y) dif x dif y$.
]

#ezexam.question(label: n => [2025 数三 19])[
已知平面有界区域 $D={(x,y) bar.v y^2<=x,x^2<=y}$，计算二重积分 $integral.double_D (x-y+1)^2 dif x dif y$.
]

#ezexam.question(label: n => [2025 数二 20])[
已知平面有界区域 $D={(x,y) bar.v x^2+y^2<=4x,x^2+y^2<=4y}$，计算 $integral.double_D (x-y)^2 dif x dif y$.
]

#ezexam.question(label: n => [2026 数三 20])[
设平面区域 $D={(x,y) bar.v 0<=x<=1,0<=y<=1}$，计算二重积分 $integral.double_D y/(1+x^2+y^2)^(3/2) dif x dif y$.
]

#ezexam.question(label: n => [2026 数二 7])[
设函数 $f(x,y)$ 在区域 $D={(x,y) bar.v 0<=x<=1,0<=y<=1}$ 上连续，且 $f(x,y)=f(y,x)$，则 $integral.double_D f(x,y) dif x dif y=$（　）.
#choices([$2lim_(n->infinity) sum_(i=1)^n sum_(j=n+1-i)^n f(i/n,j/n)1/n^2$],[$1/2 lim_(n->infinity) sum_(i=1)^n sum_(j=i)^n f(i/n,j/n)1/n^2$],[$2lim_(n->infinity) sum_(i=1)^(2n) sum_(j=1)^(2n+1-i) f(i/(2n),j/(2n))1/n^2$],[$1/2 lim_(n->infinity) sum_(i=1)^(2n) sum_(j=1)^i f(i/(2n),j/(2n))1/n^2$])
]
