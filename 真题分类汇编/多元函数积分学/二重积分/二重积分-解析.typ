#import "../../template.typ": collection
#show: collection.with(title: "二重积分分类汇编", subject: "二重积分")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：二重积分

#ezexam.question(label: n => [1987 数三 8、数四 10])[
设 $D$ 是由曲线 $y=x^3$ 与直线 $y=x$ 在第一象限内围成的封闭区域，求 $integral.double_D e^(x^2)dif x dif y$.
#ezexam.solution(show-number: false)[
分析　被积函数只含有变量 $x$，应先定 $x$ 后定 $y$，即先对 $y$ 积分后对 $x$ 积分.

$ integral.double_D e^(x^2)dif x dif y=integral_0^1 dif x integral_(x^3)^x e^(x^2)dif y=integral_0^1(x e^(x^2)-x^3 e^(x^2))dif x $
$ =1/2 integral_0^1 e^(x^2)dif x^2-1/2 integral_0^1 x^2 dif e^(x^2)=1/2 e-1. $
]
]

#ezexam.question(label: n => [1989 数四 3（4）])[
求二重积分 $integral.double_D (1-x^2-y^2)/(1+x^2+y^2)dif x dif y$，其中 $D$ 是 $x^2+y^2=1,x=0$ 和 $y=0$ 所围成的区域在第一象限部分.
#ezexam.solution(show-number: false)[
被积函数含有 $x^2+y^2$，而积分区域是圆域的一部分，显然用极坐标计算较简便. 令 $x=r cos theta,y=r sin theta$，则 $D={(r,theta)|0<=theta<=pi/2,0<=r<=1}$，所以
$ "原式"&=integral_0^(pi/2)dif theta integral_0^1 frac(1-r^2,1+r^2)r dif r \
&=frac(pi,2)integral_0^1(frac(2,1+r^2)-1)r dif r \
&=frac(pi,2)[ln(1+r^2)-frac(1,2)r^2]_0^1=frac(pi,2)(ln 2-frac(1,2)). $
]
]

#ezexam.question(label: n => [1990 数三 3（2）、数四 3（4）])[
计算二重积分 $integral.double_D x e^(-y^2)dif x dif y$，其中 $D$ 是由曲线 $y=4x^2$ 和 $y=9x^2$ 在第一象限所围成的区域.
#ezexam.solution(show-number: false)[
分析：画出草图，可知这是广义二重积分. 根据被积函数的特点，应先对 $x$ 积分.
#align(center)[#image("assets/1990-数三-1990-数学三-二重积分区域.svg",width:48mm)]
$ "原式"&=integral_0^(+infinity)e^(-y^2)dif y integral_(sqrt(y)/3)^(sqrt(y)/2)x dif x \
&=frac(1,2)integral_0^(+infinity)(frac(1,4)y-frac(1,9)y)e^(-y^2)dif y \
&=frac(5,72)integral_0^(+infinity)y e^(-y^2)dif y=frac(5,144). $
]
]

#ezexam.question(label: n => [1991 数一 2（4）、数二 2（4）])[
设 $D$ 是 $x O y$ 平面上以 $(1,1)$、$(-1,1)$ 和 $(-1,-1)$ 为顶点的三角形区域，$D_1$ 是 $D$ 在第一象限的部分，则 $integral.double_D (x y+cos x sin y) dif x dif y$ 等于
#choices([$2 integral.double_(D_1) cos x sin y dif x dif y$.],[$2 integral.double_(D_1) x y dif x dif y$.],[$4 integral.double_(D_1)(x y+cos x sin y) dif x dif y$.],[0.])
#ezexam.solution(show-number: false)[
*A.* $D$ 由 $-1<=x<=y<=1$ 表示，有 $integral_(-1)^1 integral_(-1)^y x y dif x dif y=0$. 另有 $integral.double_D cos x sin y dif x dif y=integral_(-1)^1 sin y(sin y+sin 1)dif y=2 integral_0^1 sin^2 y dif y$，而 $integral.double_(D_1) cos x sin y dif x dif y=integral_0^1 sin^2 y dif y$. 因此总积分为 $2 integral.double_(D_1) cos x sin y dif x dif y$.
]
]

#ezexam.question(label: n => [1991 数二 4（2）])[
计算 $I=integral.double_S -y dif z dif x+(z+1)dif x dif y$，其中 $S$ 是圆柱面 $x^2+y^2=4$ 被平面 $x+z=2$ 和 $z=0$ 所截出部分的外侧.
#ezexam.solution(show-number: false)[
*解一* 补上顶面 $S_1:z=2-x$ 与底面 $S_2:z=0$，均取外侧. 记三面的积分为 $I,I_1,I_2$. 向量场 $(0,-y,z+1)$ 的散度为 $-1+1=0$，由高斯公式，$I+I_1+I_2=0$. 在圆盘 $D:x^2+y^2<=4$ 上，$I_1=integral.double_D(3-x)dif x dif y=12pi$，$I_2=-integral.double_D 1 dif x dif y=-4pi$. 所以 $I=-8pi$.

*解二* 在圆柱侧面 $dif x dif y=0$，分别投影前后两半柱面到 $x O z$ 平面，得
$ I=-2 integral_(-2)^2 dif x integral_0^(2-x)sqrt(4-x^2)dif z
=-4 integral_(-2)^2 sqrt(4-x^2)dif x=-8pi. $

#cetz.canvas({
  import cetz.draw: *
  let p(x, y, z) = (0.9*y - 0.45*x, 0.8*z - 0.3*x)
  let ring(z, t) = p(2*calc.cos(t), 2*calc.sin(t), z)
  line(..range(121).map(i => ring(0, 2*calc.pi*i/120)), stroke: (dash: "dashed"))
  line(..range(121).map(i => {
    let t = 2*calc.pi*i/120
    ring(2-2*calc.cos(t), t)
  }))
  for t in (calc.pi/2, 3*calc.pi/2) {
    line(ring(0, t), ring(2, t))
  }
  line(p(0, 0, 0), p(3, 0, 0), mark: (end: ">"))
  line(p(0, 0, 0), p(0, 3, 0), mark: (end: ">"))
  line(p(0, 0, 0), p(0, 0, 5), mark: (end: ">"))
  content(p(3.3, 0, 0), $x$)
  content(p(0, 3.3, 0), $y$)
  content(p(0, 0, 5.3), $z$)
  content((-0.15, -0.15), $O$)
  content((0.6, 2.8), $S_1$)
  content((0.7, -0.25), $S_2$)
  content((1.9, 1), $S$)
  content((0.6, 1.3), $Omega$)
})
]
]

#ezexam.question(label: n => [1991 数四 4])[
计算二重积分 $I=integral.double_D y dif x dif y$，其中 $D$ 是由 $x$ 轴、$y$ 轴与曲线 $sqrt(x/a)+sqrt(y/b)=1$ 所围成的区域，$a>0,b>0$.
#ezexam.solution(show-number: false)[
#cetz.canvas({
  import cetz.draw: *
  let curve = range(121).map(i => { let t = i / 120; (5 * t * t, 3 * (1 - t) * (1 - t)) })
  line((0, 0), ..curve, close: true, fill: luma(235))
  line((-0.2, 0), (5.5, 0), mark: (end: ">"))
  line((0, -0.2), (0, 3.6), mark: (end: ">"))
  content((-0.2, -0.25), $O$)
  content((5.6, -0.1), $x$)
  content((-0.15, 3.7), $y$)
  content((5, -0.25), $a$)
  content((-0.25, 3), $b$)
  content((1, 0.8), $D$)
})


由曲线方程得 $y=b(1-sqrt(x/a))^2$，所以
$ I=integral_0^a dif x integral_0^(b(1-sqrt(x/a))^2)y dif y
=b^2/2 integral_0^a(1-sqrt(x/a))^4 dif x. $
令 $t=1-sqrt(x/a)$，则 $x=a(1-t)^2$，$dif x=-2a(1-t)dif t$，于是
$ I=a b^2 integral_0^1(t^4-t^5)dif t=(a b^2)/30. $
]
]

#ezexam.question(label: n => [1992 数三 1（3）])[
交换积分次序 $integral_0^1 dif y integral_(sqrt(y))^(sqrt(2-y^2)) f(x,y)dif x=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
积分区域为 $D:0<=y<=1,sqrt(y)<=x<=sqrt(2-y^2)$. 将 $D$ 分为
$ D_1:0<=x<=1,0<=y<=x^2; quad D_2:1<=x<=sqrt(2),0<=y<=sqrt(2-x^2). $
#align(center)[#image("assets/1992-数三-1992-数学三-交换积分次序.svg",width:45%)]
于是
$ integral_0^1 dif y integral_(sqrt(y))^(sqrt(2-y^2)) f(x,y)dif x=integral_0^1 dif x integral_0^(x^2) f(x,y)dif y+integral_1^(sqrt(2))dif x integral_0^(sqrt(2-x^2))f(x,y)dif y. $
]
]

#ezexam.question(label: n => [1994 数一 1（4）、数二 1（4）])[
设区域 $D$ 为 $x^2+y^2<=R^2$，则 $integral.double_D (x^2/a^2+y^2/b^2)dif x dif y=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由对称性，$integral.double_D x^2 dif x dif y=integral.double_D y^2 dif x dif y=pi R^4/4$，故答案为 $(pi R^4)/4 (1/a^2+1/b^2)$.
]
]

#ezexam.question(label: n => [1994 数四 3])[
计算二重积分 $integral.double_D (x+y)dif x dif y$，其中 $D={(x,y)|x^2+y^2<=x+y+1}$.
#ezexam.solution(show-number: false)[
配方得 $(x-1/2)^2+(y-1/2)^2<=3/2$. 令 $u=x-1/2$、$v=y-1/2$，则对称性使 $u,v$ 的积分均为零，故积分等于圆盘面积 $3pi/2$.
]
]

#ezexam.question(label: n => [1995 数二 3（3）])[
计算二重积分 $integral.double_D x^2 y dif x dif y$，其中 $D$ 是由双曲线 $x^2-y^2=1$ 及直线 $y=0$、$y=1$ 所围成的平面区域.
#ezexam.solution(show-number: false)[
先对 $x$ 积分，得
$ I=integral_0^1 dif y integral_(-sqrt(1+y^2))^sqrt(1+y^2)x^2 y dif x=2/3 integral_0^1 y(1+y^2)^(3/2)dif y=2/15(4sqrt(2)-1). $
]
]

#ezexam.question(label: n => [1996 数四 2（1）])[
累次积分 $integral_0^(pi/2)dif theta integral_0^(cos theta)f(r cos theta,r sin theta)r dif r$ 可以写成（　）.
#choices[$integral_0^1 dif y integral_0^sqrt(y-y^2)f(x,y)dif x$][$integral_0^1 dif y integral_0^sqrt(1-y^2)f(x,y)dif x$][$integral_0^1 dif x integral_0^1 f(x,y)dif y$][$integral_0^1 dif x integral_0^sqrt(x-x^2)f(x,y)dif y$]
#ezexam.solution(show-number: false)[
D. 区域为 $x^2+y^2<=x$、$y>=0$，即 $0<=x<=1$、$0<=y<=sqrt(x-x^2)$.
]
]

#ezexam.question(label: n => [1997 数三 8])[
设函数 $f(t)$ 在 $[0,+infinity)$ 上连续，且满足方程
$ f(t)=e^(4pi t^2)+integral.double_(x^2+y^2<=4t^2)f(1/2 sqrt(x^2+y^2))dif x dif y. $
求 $f(t)$.
#ezexam.solution(show-number: false)[
利用极坐标，原方程化为 $f(t)=e^(4pi t^2)+2pi integral_0^(2t)r f(r/2)dif r$，且 $f(0)=1$. 求导得
$ f'(t)-8pi t f(t)=8pi t e^(4pi t^2). $
乘以积分因子 $e^(-4pi t^2)$，得 $(e^(-4pi t^2)f(t))'=8pi t$. 积分并代入初值，得 $f(t)=(1+4pi t^2)e^(4pi t^2)$.
]
]

#ezexam.question(label: n => [1997 数四 8])[
设 $D$ 是以点 $O(0,0)$、$A(1,2)$ 和 $B(2,1)$ 为顶点的三角形区域，求 $integral.double_D x dif x dif y$.
#ezexam.solution(show-number: false)[
三边所在直线为 $y=2x$、$y=x/2$ 和 $y=3-x$. 在 $x=1$ 处分区，得

#cetz.canvas({
 import cetz.draw: *
 let p(x,y)=(1.6*x,1.6*y)
 line(p(0,0),p(1,2),p(1,.5),close:true,fill:luma(92%))
 line(p(1,.5),p(1,2),p(2,1),close:true,fill:luma(85%))
 line(p(-.15,0),p(2.6,0),mark:(end:">"))
 line(p(0,-.15),p(0,2.5),mark:(end:">"))
 line(p(0,2),p(1,2),stroke:(dash:"dashed"))
 line(p(2,0),p(2,1),stroke:(dash:"dashed"))
 line(p(1,0),p(1,.5))
 content(p(-.12,-.12),$O$)
 content(p(1,2.15),$A$)
 content(p(2.15,1.05),$B$)
 content(p(1,-.15),$P$)
 content(p(1.02,-.4),[1])
 content(p(2,-.15),[2])
 content(p(-.13,2),[2])
 content(p(-.13,1),[1])
 content(p(2.6,-.1),$x$)
 content(p(-.1,2.5),$y$)
 content(p(.68,.95),$D_1$)
 content(p(1.35,1.2),$D_2$)
})

$ I=integral_0^1 x dif x integral_(x/2)^(2x)dif y+integral_1^2 x dif x integral_(x/2)^(3-x)dif y $
$ =integral_0^1 3x^2/2 dif x+integral_1^2 (3x-3x^2/2)dif x=3/2. $
]
]

#ezexam.question(label: n => [1998 数三 4、数四 5])[
设 $D={(x,y)|x^2+y^2<=x}$，求 $integral.double_D sqrt(x) dif x dif y$.
#ezexam.solution(show-number: false)[
*解法1* $D={(x,y)|0<=x<=1, -sqrt(x-x^2)<=y<=sqrt(x-x^2)}$，所以
$ integral.double_D sqrt(x) dif x dif y&=integral_0^1 sqrt(x) dif x integral_(-sqrt(x-x^2))^(sqrt(x-x^2)) dif y quad "（2分）" \
&=2integral_0^1 x sqrt(1-x) dif x quad "（3分）" \
&=4integral_0^1 t^2(1-t^2) dif t quad (sqrt(1-x)=t) quad "（4分）" \
&=4(frac(t^3,3)-frac(t^5,5))|_0^1=frac(8,15). quad "（5分）" $
*解法2*
$ integral.double_D sqrt(x) dif x dif y&=integral_(-frac(pi,2))^(frac(pi,2)) dif theta integral_0^(cos theta) sqrt(r cos theta) r dif r quad "（2分）" \
&=integral_(-frac(pi,2))^(frac(pi,2)) cos^(frac(1,2)) theta dif theta integral_0^(cos theta) r^(frac(3,2)) dif r quad "（3分）" \
&=frac(4,5)integral_0^(frac(pi,2)) cos^3 theta dif theta quad "（4分）" \
&=frac(8,15). quad "（5分）" $
]
]

#ezexam.question(label: n => [1999 数三 2（2）、数四 2（2）])[
设 $f(x,y)$ 连续，且 $f(x,y)=x y+integral.double_D f(u,v)dif u dif v$，其中 $D$ 是由 $y=0,y=x^2,x=1$ 所围区域，则 $f(x,y)$ 等于（　）.
#choices[$x y$.][$2x y$.][$x y+frac(1,8)$.][$x y+1$.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [1999 数三 4、数四 4])[
计算二重积分 $integral.double_D y dif x dif y$，其中 $D$ 是由直线 $x=-2,y=0,y=2$ 以及曲线 $x=-sqrt(2y-y^2)$ 所围成的平面区域.
#ezexam.solution(show-number: false)[
*解法1* 区域 $D$ 和 $D_1$ 如图所示，有
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 set-style(stroke:0.6pt)
 let curve=range(0,61).map(i=>{let t=90deg+i*180deg/60;(calc.cos(t),1+calc.sin(t))})
 line((-2,0),(-2,2),(0,2),..curve,close:true,fill:luma(92%))
 line((-2.4,0),(1,0),mark:(end:">"));line((0,-0.2),(0,2.6),mark:(end:">"))
 content((1.1,0),$x$);content((0,2.7),$y$);content((0.12,-0.14),$O$)
 content((-2,-0.18),$-2$);content((0.16,2),$2$)
 content((-1.5,1),$D$);content((-0.45,1),$D_1$)
})
$ integral.double_D y dif x dif y=integral.double_(D+D_1) y dif x dif y-integral.double_(D_1) y dif x dif y, $
$ integral.double_(D+D_1) y dif x dif y=integral_(-2)^0 dif x integral_0^2 y dif y=4. quad "（2分）" $
在极坐标系下，有 $D_1={(r,theta)|0<=r<=2sin theta,frac(pi,2)<=theta<=pi}$，因此
$ integral.double_(D_1) y dif x dif y&=integral_(frac(pi,2))^pi dif theta integral_0^(2sin theta) r sin theta dot r dif r quad "（4分）" \
&=frac(8,3)integral_(frac(pi,2))^pi sin^4 theta dif theta \
&=frac(8,3times 4)integral_(frac(pi,2))^pi [1-2cos 2theta+frac(1+cos 4theta,2)]dif theta \
&=frac(pi,2). quad "（6分）" $
于是
$ integral.double_D y dif x dif y=4-frac(pi,2). quad "（7分）" $
*解法2* 如图所示，$D={(x,y)|-2<=x<=-sqrt(2y-y^2),0<=y<=2}$. （1分）
$ integral.double_D y dif x dif y&=integral_0^2 y dif y integral_(-2)^(-sqrt(2y-y^2)) dif x \
&=2integral_0^2 y dif y-integral_0^2 y sqrt(2y-y^2)dif y \
&=4-integral_0^2 y sqrt(1-(y-1)^2)dif y. quad "（3分）" $
令 $y-1=sin t$，有 $dif y=cos t dif t$，则 （4分）
$ integral_0^2 y sqrt(1-(y-1)^2)dif y&=integral_(-frac(pi,2))^(frac(pi,2)) (1+sin t)cos^2 t dif t \
&=integral_(-frac(pi,2))^(frac(pi,2)) cos^2 t dif t+integral_(-frac(pi,2))^(frac(pi,2)) cos^2 t sin t dif t \
&=integral_0^(frac(pi,2))(1+cos 2t)dif t
=frac(pi,2). quad "（6分）" $
于是
$ integral.double_D y dif x dif y=4-frac(pi,2). quad "（7分）" $
]
]

#ezexam.question(label: n => [2000 数一 2（2）])[
设 $S:x^2+y^2+z^2=a^2$（$z>=0$），$S_1$ 为 $S$ 在第一卦限中的部分，则有（　）.
#choices[$integral.double_S x dif S=4integral.double_(S_1) x dif S$.][$integral.double_S y dif S=4integral.double_(S_1) x dif S$.][$integral.double_S z dif S=4integral.double_(S_1) x dif S$.][$integral.double_S x y z dif S=4integral.double_(S_1) x y z dif S$.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2000 数三 4])[
计算二重积分 $integral.double_D frac(sqrt(x^2+y^2),sqrt(4a^2-x^2-y^2))dif sigma$，其中 $D$ 是由曲线 $y=-a+sqrt(a^2-x^2)$（$a>0$）和直线 $y=-x$ 围成的区域.
#ezexam.solution(show-number: false)[
区域 $D$ 如图，在极坐标系下 $D={(r,theta)|-frac(pi,4)<=theta<=0,0<=r<=-2a sin theta}$.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 set-style(stroke:0.6pt)
 let arc=range(0,51).map(i=>{let t=i*90deg/50;(1.6*calc.sin(t),-1.6+1.6*calc.cos(t))})
 line(..arc,close:true,fill:luma(86%))
 line(..range(0,81).map(i=>{let t=i*180deg/80;(-1.6*calc.cos(t),-1.6+1.6*calc.sin(t))}))
 line((-1.6,-1.6),(1.6,-1.6),(1.6,0),stroke:(dash:"dashed"))
 line((0,0),(2.1,-2.1));line((-1.9,0),(3.1,0),mark:(end:">"));line((0,-2.1),(0,0.8),mark:(end:">"))
 content((3.1,0.16),$x$);content((0.15,0.8),$y$);content((-0.18,0.18),$O$)
 content((1.6,0.18),$a$);content((-0.23,-1.6),$-a$);content((0.95,-0.65),$D$)
 content((2.5,-0.55),$y=-a+sqrt(a^2-x^2)$);content((2.4,-2.1),$y=-x$)
})
$ I&=integral.double_D frac(sqrt(x^2+y^2),sqrt(4a^2-x^2-y^2))dif sigma \
&=integral_(-pi/4)^0 dif theta integral_0^(-2a sin theta)frac(r^2,sqrt(4a^2-r^2))dif r. quad "（2分）" $
令 $r=2a sin t$，有
$ I&=integral_(-pi/4)^0 dif theta integral_0^(-theta)2a^2(1-cos 2t)dif t quad "（4分）" \
&=2a^2 integral_(-pi/4)^0(-theta+frac(1,2)sin 2theta)dif theta quad "（5分）" \
&=a^2(frac(pi^2,16)-frac(1,2)). quad "（6分）" $
]
]

#ezexam.question(label: n => [2001 数三 5、数四 5])[
求二重积分 $integral.double_D y[1+x e^(1/2 (x^2+y^2))] dif x dif y$ 的值，其中 $D$ 是由直线 $y=x,y=-1$ 及 $x=1$ 围成的平面区域.
#ezexam.solution(show-number: false)[
*解* 积分区域 $D$ 如图.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 line((-1,-1),(1,-1),(1,1),close:true,fill:rgb("eeeeee"))
 line((-1.6,0),(1.7,0),mark:(end:">"));line((0,-1.5),(0,1.6),mark:(end:">"))
 line((-1.3,-1.3),(1.35,1.35));content((1.55,1.35),$y=x$)
 content((1.8,0),$x$);content((0,1.75),$y$);content((-.12,.15),$O$)
 content((-.95,.15),$-1$);content((1.12,-.15),$1$);content((-.13,1),$1$);content((.17,-1.14),$-1$);content((.63,-.6),$D$)
})
$ integral.double_D y[1+x e^(1/2 (x^2+y^2))] dif x dif y=integral.double_D y dif x dif y+integral.double_D x y e^(1/2 (x^2+y^2)) dif x dif y, $
其中
$ integral.double_D y dif x dif y &= integral_(-1)^1 dif y integral_y^1 y dif x=integral_(-1)^1 y(1-y) dif y=-2/3; \
integral.double_D x y e^(1/2 (x^2+y^2)) dif x dif y &= integral_(-1)^1 y dif y integral_y^1 x e^(1/2 (x^2+y^2)) dif x \
&= integral_(-1)^1 y[e^(1/2 (1+y^2))-e^(y^2)] dif y=0. $
于是
$ integral.double_D y[1+x e^(1/2 (x^2+y^2))] dif x dif y=-2/3. $
]
]

#ezexam.question(label: n => [2002 数一 5])[
计算二重积分 $integral.double_D e^(max{x^2,y^2}) dif x dif y$，其中 $D={(x,y)|0<=x<=1,0<=y<=1}$.
#ezexam.solution(show-number: false)[
*解* 设 $D_1={(x,y)|0<=x<=1,0<=y<=x}$，$D_2={(x,y)|0<=x<=1,x<=y<=1}$，则
$ integral.double_D e^(max{x^2,y^2}) dif x dif y &= integral.double_(D_1) e^(max{x^2,y^2}) dif x dif y+integral.double_(D_2) e^(max{x^2,y^2}) dif x dif y \
&=integral.double_(D_1) e^(x^2) dif x dif y+integral.double_(D_2) e^(y^2) dif x dif y \
&=integral_0^1 dif x integral_0^x e^(x^2) dif y+integral_0^1 dif y integral_0^y e^(y^2) dif x \
&=integral_0^1 x e^(x^2) dif x+integral_0^1 y e^(y^2) dif y \
&=e-1. $
]
]

#ezexam.question(label: n => [2002 数三 1（2）])[
交换积分次序：$integral_0^(1/4) dif y integral_y^sqrt (y) f(x,y) dif x+integral_(1/4)^(1/2) dif y integral_y^(1/2) f(x,y) dif x=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$integral_0^(1/2) dif x integral_(x^2)^x f(x,y) dif y$.
]
]

#ezexam.question(label: n => [2002 数四 6])[
设闭区域 $D:x^2+y^2<=y,x>=0$.$f(x,y)$ 为 $D$ 上的连续函数，且
$ f(x,y)=sqrt(1-x^2-y^2)-8/pi integral.double_D f(u,v) dif u dif v. $
求 $f(x,y)$.
#ezexam.solution(show-number: false)[
*解* 设 $integral.double_D f(u,v) dif u dif v=A$，在已知等式两边求区域 $D$ 上的二重积分，有
$ integral.double_D f(x,y) dif x dif y=integral.double_D sqrt(1-x^2-y^2) dif x dif y-(8A)/pi integral.double_D dif x dif y, $
从而 $A=integral.double_D sqrt(1-x^2-y^2) dif x dif y-A$.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 set-style(stroke:.65pt)
 line(..range(0,81).map(i=>{let a=(-90+i*180/80)*1deg;(1.1*calc.cos(a),1.1+1.1*calc.sin(a))}),close:true,fill:luma(90%))
 line((-.3,0),(1.55,0),mark:(end:">"));line((0,-.3),(0,2.6),mark:(end:">"));line((1.1,0),(1.1,1.1),stroke:(dash:"dashed"))
 content((1.55,0),$x$,anchor:"north");content((0,2.6),$y$,anchor:"east");content((0,0),$O$,anchor:"north-east")
 content((0,1.1),$1/2$,anchor:"east");content((0,2.2),[1],anchor:"east");content((1.1,0),$1/2$,anchor:"north");content((.5,1.1),$D$)
})
所以
$ 2A=integral_0^(pi/2) dif theta integral_0^(sin theta) sqrt(1-r^2)dot r dif r=1/3 integral_0^(pi/2)(1-cos^3 theta) dif theta=1/3 (pi/2-2/3). $
故 $A=1/6 (pi/2-2/3)$. 于是 $f(x,y)=sqrt(1-x^2-y^2)-4/(3pi)(pi/2-2/3)$.
]
]

#ezexam.question(label: n => [2003 数三 1（3）、数四 1（3）])[
设 $a>0,f(x)=g(x)=cases(a & 0<=x<=1,0 & #text[其他])$，而 $D$ 表示全平面，则 $I=integral.double_D f(x)g(y-x) dif x dif y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$a^2$.
]
]

#ezexam.question(label: n => [2003 数三 5、数四 5])[
计算二重积分
$ I=integral.double_D e^(-(x^2+y^2-pi)) sin(x^2+y^2) dif x dif y, $
其中积分区域 $D={(x,y) | x^2+y^2<=pi}$.
#ezexam.solution(show-number: false)[
解 作极坐标变换：$x=r cos theta,y=r sin theta$，有
$ I&=e^pi integral.double_D e^(-(x^2+y^2)) sin(x^2+y^2) dif x dif y \
&=e^pi integral_0^(2 pi) dif theta integral_0^sqrt (pi) r e^(-r^2) sin r^2 dif r. $
令 $t=r^2$，则
$ I=pi e^pi integral_0^pi e^(-t) sin t dif t. $
记 $A=integral_0^pi e^(-t) sin t dif t$，则
$ A&=-integral_0^pi sin t dif e^(-t) \
&=-[lr(e^(-t) sin t)|_0^pi-integral_0^pi e^(-t) cos t dif t] \
&=-integral_0^pi cos t dif e^(-t) \
&=-[lr(e^(-t) cos t)|_0^pi+integral_0^pi e^(-t) sin t dif t] \
&=e^(-pi)+1-A. $
因此
$ A=1/2(1+e^(-pi)), quad I=(pi e^pi)/2(1+e^(-pi))=pi/2(1+e^pi). $
]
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
#ezexam.solution(show-number: false)[
解法1
$ integral.double_D(sqrt(x^2+y^2)+y)dif sigma \
=integral.double_(D_#text[大圆])(sqrt(x^2+y^2)+y)dif sigma-integral.double_(D_#text[小圆])(sqrt(x^2+y^2)+y)dif sigma. $
$ integral.double_(D_#text[大圆])(sqrt(x^2+y^2)+y)dif sigma \
=integral.double_(D_#text[大圆])sqrt(x^2+y^2)dif sigma+integral.double_(D_#text[大圆])y dif sigma quad #text[（据对称性）] \
=integral_0^(2pi)dif theta integral_0^2 r^2 dif r+0=16/3 pi, $
$ integral.double_(D_#text[小圆])(sqrt(x^2+y^2)+y)dif sigma \
=integral.double_(D_#text[小圆])sqrt(x^2+y^2)dif sigma+integral.double_(D_#text[小圆])y dif sigma \
=integral_(pi/2)^((3pi)/2)dif theta integral_0^(-2cos theta)r^2 dif r+0=32/9, $
所以 $integral.double_D(sqrt(x^2+y^2)+y)dif sigma=16/9(3pi-2)$. 解法2　如下图所示，由积分区域对称性和被积函数的奇偶性知：
#cetz.canvas({
 import cetz.draw: *
 circle((0,0),radius:2)
 line(..range(0,81).map(i=>{let t=180deg*i/80;(2*calc.cos(t),2*calc.sin(t))}),close:true,fill:rgb("eeeeee"))
 circle((-1,0),radius:1,fill:white)
 line((-2.5,0),(2.7,0),mark:(end:">"));line((0,-2.4),(0,2.6),mark:(end:">"))
 content((2.7,0),$x$,anchor:"north");content((0,2.6),$y$,anchor:"east");content((.1,-.1),$O$,anchor:"north-west");content((.9,.8),$D_(#text[上]1)$);content((-.7,1.4),$D_(#text[上]2)$)
})
$ integral.double_D y dif sigma=0, $
原式
$ =integral.double_D sqrt(x^2+y^2)dif sigma+0 \
=2(integral.double_(D_(#text[上]1))sqrt(x^2+y^2)dif sigma+integral.double_(D_(#text[上]2))sqrt(x^2+y^2)dif sigma) \
=2(integral_0^(pi/2)dif theta integral_0^2 r^2 dif r+integral_(pi/2)^pi dif theta integral_(-2cos theta)^2 r^2 dif r) \
=2[4/3 pi+(4/3 pi-16/9)]=16/9(3pi-2). $
]
]

#ezexam.question(label: n => [2004 数二 12])[
设函数 $f(u)$ 连续，区域 $D={(x,y)|x^2+y^2<=2y}$，则 $integral.double_D f(x y) dif x dif y$ 等于
#choices([$integral_(-1)^1 dif x integral_(-sqrt(1-x^2))^sqrt(1-x^2) f(x y) dif y$.],[$2integral_0^2 dif y integral_0^sqrt(2y-y^2) f(x y) dif x$.],[$integral_0^pi dif theta integral_0^(2sin theta) f(r^2 sin theta cos theta) dif r$.],[$integral_0^pi dif theta integral_0^(2sin theta) f(r^2 sin theta cos theta)r dif r$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2005 数一 15])[
设 $D={(x,y)|x^2+y^2<=sqrt(2),x>=0,y>=0}$，$[1+x^2+y^2]$ 表示不超过 $1+x^2+y^2$ 的最大整数. 计算二重积分 $integral.double_D x y[1+x^2+y^2]dif x dif y$.
#ezexam.solution(show-number: false)[
解法1
$ integral.double_D x y[1+x^2+y^2]dif x dif y \
=integral_0^(pi/2)dif theta integral_0^root(4,2)r^3 sin theta cos theta[1+r^2]dif r \
=integral_0^(pi/2)sin theta cos theta dif theta integral_0^root(4,2)r^3[1+r^2]dif r \
=1/2(integral_0^1 r^3 dif r+integral_1^root(4,2)2r^3 dif r)=3/8. $
解法2　记 $D_1={(x,y)|x^2+y^2<1,x>=0,y>=0}$，$D_2={(x,y)|1<=x^2+y^2<=sqrt(2),x>=0,y>=0}$，则有
$ [1+x^2+y^2]=1,(x,y)in D_1,quad [1+x^2+y^2]=2,(x,y)in D_2, $
于是
$ integral.double_D x y[1+x^2+y^2]dif x dif y \
=integral.double_(D_1)x y dif x dif y+integral.double_(D_2)2x y dif x dif y \
=integral_0^(pi/2)dif theta integral_0^1 r^3 sin theta cos theta dif r \
+integral_0^(pi/2)dif theta integral_1^root(4,2)2r^3 sin theta cos theta dif r \
=1/8+1/4=3/8. $
]
]

#ezexam.question(label: n => [2005 数三 8、数四 8])[
设 $I_1=integral.double_D cos sqrt(x^2+y^2)dif sigma,I_2=integral.double_D cos(x^2+y^2)dif sigma,I_3=integral.double_D cos((x^2+y^2)^2)dif sigma$，其中 $D={(x,y)|x^2+y^2<=1}$，则
#choices([$I_3>I_2>I_1$.],[$I_1>I_2>I_3$.],[$I_2>I_1>I_3$.],[$I_3>I_1>I_2$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2005 数二 21、数三 17、数四 17])[
计算二重积分 $integral.double_D |x^2+y^2-1|dif sigma$，其中 $D={(x,y)|0<=x<=1,0<=y<=1}$.
#ezexam.solution(show-number: false)[
解法1　将区域 $D$ 分成两个子区域：
$ D_1={(x,y)|x^2+y^2<=1,x>=0,y>=0}, $
$ D_2={(x,y)|x^2+y^2>=1,0<=x<=1,0<=y<=1}, $
则
$ integral.double_D |x^2+y^2-1|dif sigma=integral.double_(D_1)(1-x^2-y^2)dif sigma+integral.double_(D_2)(x^2+y^2-1)dif sigma. $
由于
$ integral.double_(D_1)(1-x^2-y^2)dif sigma=integral_0^(pi/2)dif theta integral_0^1(1-r^2)r dif r=pi/8, $
$ integral.double_(D_2)(x^2+y^2-1)dif sigma=integral.double_D(x^2+y^2-1)dif sigma-integral.double_(D_1)(x^2+y^2-1)dif sigma \
=integral_0^1 dif x integral_0^1(x^2+y^2-1)dif y-(-pi/8) \
=integral_0^1(x^2+1/3-1)dif x+pi/8 \
=lr([x^3/3-2/3 x])|_0^1+pi/8=-1/3+pi/8, $
故 $integral.double_D |x^2+y^2-1|dif sigma=pi/8-1/3+pi/8=pi/4-1/3$. 解法2　如下图所示，将 $D$ 分成 $D_1$ 与 $D_2$ 两部分.
#import "@preview/cetz:0.5.2": canvas, draw
#align(center,canvas({
 import draw: *
 line((0,0),(3.5,0),mark:(end:">"));line((0,0),(0,3.5),mark:(end:">"))
 line((0,3),(3,3),(3,0));arc((3,0),start:0deg,stop:90deg,radius:3)
 content((-.15,-.15),$O$);content((3,-.2),[1]);content((-.2,3),[1]);content((3.6,0),$x$);content((0,3.7),$y$)
 content((1.1,1.2),$D_1$);content((2.6,2.6),$D_2$);content((3.9,1.7),$x^2+y^2=1$);line((2.65,1.4),(3.2,1.7))
}))
$ integral.double_D|x^2+y^2-1|dif sigma=integral.double_(D_1)(1-x^2-y^2)dif sigma+integral.double_(D_2)(x^2+y^2-1)dif sigma. $
由于 $integral.double_(D_1)(1-x^2-y^2)dif sigma=integral_0^(pi/2)dif theta integral_0^1(1-r^2)r dif r=pi/8$，
$ integral.double_(D_2)(x^2+y^2-1)dif sigma=integral_0^1 dif x integral_(sqrt(1-x^2))^1(x^2+y^2-1)dif y \
=integral_0^1 lr([x^2 y+y^3/3-y])|_(sqrt(1-x^2))^1 dif x \
=integral_0^1[x^2-2/3+2/3(1-x^2)^(3/2)]dif x \
=integral_0^1(x^2-2/3)dif x+2/3 integral_0^1(1-x^2)^(3/2)dif x \
=-1/3+2/3 I, $
其中
$ I=integral_0^1(1-x^2)^(3/2)dif x=integral_0^(pi/2)cos^4 t dif t=3/4 dot 1/2 dot pi/2=(3pi)/16 $
（令 $x=sin t$）. 因此
$ integral.double_(D_2)(x^2+y^2-1)dif sigma=-1/3+2/3 dot (3pi)/16=pi/8-1/3, $
$ integral.double_D|x^2+y^2-1|dif sigma=pi/8+pi/8-1/3=pi/4-1/3. $
]
]

#ezexam.question(label: n => [2005 数二 10])[
设区域 $D={(x,y) | x^2+y^2<=4,x>=0,y>=0}$，$f(x)$ 为 $D$ 上的正值连续函数，$a,b$ 为常数，则 $integral.double_D (a sqrt(f(x))+b sqrt(f(y)))/(sqrt(f(x))+sqrt(f(y))) dif sigma=$
#choices([$a b pi$.],[$(a b)/2 pi$.],[$(a+b)pi$.],[$(a+b)/2 pi$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2006 数一 15、数二 17])[
设区域 $D={(x,y)|x^2+y^2<=1,x>=0}$，计算二重积分 $I=integral.double_D(1+x y)/(1+x^2+y^2)dif x dif y$.
#ezexam.solution(show-number: false)[
解法1
$ I_1=integral.double_D 1/(1+x^2+y^2)dif x dif y \
=integral_(-pi/2)^(pi/2)dif theta integral_0^1 1/(1+r^2)r dif r \
=pi/2 lr(ln(1+r^2))|_0^1=pi/2 ln 2, $
$ I_2=integral.double_D(x y)/(1+x^2+y^2)dif x dif y \
=integral_(-pi/2)^(pi/2)dif theta integral_0^1(r^3 cos theta sin theta)/(1+r^2)dif r \
=integral_(-pi/2)^(pi/2)cos theta sin theta dif theta integral_0^1 r^3/(1+r^2)dif r=0, $
所以 $I=I_1+I_2=pi/2 ln 2$. 解法2　$I_1$ 同解法1. 由于 $D$ 关于 $x$ 轴对称，且函数 $(x y)/(1+x^2+y^2)$ 是 $y$ 的奇函数，所以 $I_2=integral.double_D(x y)/(1+x^2+y^2)dif x dif y=0$，故 $I=I_1+I_2=pi/2 ln 2$.
]
]

#ezexam.question(label: n => [2006 数三 16、数四 16])[
计算二重积分 $integral.double_D sqrt(y^2-x y)dif x dif y$，其中 $D$ 是由直线 $y=x,y=1,x=0$ 所围成的平面区域.
#ezexam.solution(show-number: false)[
区域 $D$ 如下图所示.
#import "@preview/cetz:0.5.2": canvas, draw
#align(center,canvas({
 import draw: *
 line((0,0),(0,3),(3,3),close:true,fill:rgb("dddddd"))
 line((-.4,0),(4,0),mark:(end:">"));line((0,-.4),(0,4),mark:(end:">"))
 line((3,0),(3,3),stroke:(dash:"dashed"))
 content((-.2,-.2),$O$);content((4.1,0),$x$);content((0,4.2),$y$)
 content((-.2,3),[1]);content((3,-.2),[1]);content((.8,1.8),$D$);content((2.2,1.6),$y=x$)
}))
$ #text[原式]=integral_0^1 dif y integral_0^y sqrt(y^2-x y)dif x \
=-integral_0^1 lr(2/3 sqrt(y)(y-x)^(3/2))|_0^y dif y \
=2/3 integral_0^1 y^2 dif y=2/9. $
]
]

#ezexam.question(label: n => [2007 数二 22、数三 18、数四 18])[
设二元函数
$ f(x,y)=cases(x^2 & |x|+|y|<=1,1/sqrt(x^2+y^2) & 1<|x|+|y|<=2), $
计算二重积分 $integral.double_D f(x,y)dif sigma$，其中 $D={(x,y)||x|+|y|<=2}$.
#ezexam.solution(show-number: false)[
解　由区域的对称性和被积函数的奇偶性有
$ integral.double_D f(x,y)dif sigma=4integral.double_(D_1)f(x,y)dif sigma, $
其中 $D_1$ 为 $D$ 在第一象限的部分，而
$ integral.double_(D_1)f(x,y)dif sigma=integral.double_(D_(11))f(x,y)dif sigma+integral.double_(D_(12))f(x,y)dif sigma, $
其中 $D_(11)={(x,y)|0<=y<=1-x,0<=x<=1}$，$D_(12)={(x,y)|1<=x+y<=2,x>=0,y>=0}$（如下图所示）.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 line((-2.7,0),(3,0),mark:(end:">"));line((0,-2.6),(0,3),mark:(end:">"))
 for r in (1,2){line((r,0),(0,r),(-r,0),(0,-r),close:true)}
 for i in (-2,-1,1,2){content((i,-.1),[#i],anchor:"north");content((-.1,i),[#i],anchor:"east")}
 content((.35,.3),$D_(11)$);content((.8,.9),$D_(12)$);content((-.1,-.1),$O$,anchor:"north-east");content((3,0),$x$,anchor:"north");content((0,3),$y$,anchor:"east")
})
因为
$ integral.double_(D_(11))f(x,y)dif sigma=integral.double_(D_(11))x^2 dif sigma \
=integral_0^1 dif x integral_0^(1-x)x^2 dif y \
=integral_0^1 x^2(1-x)dif x=1/12, $
$ integral.double_(D_(12))f(x,y)dif sigma=integral.double_(D_(12))1/sqrt(x^2+y^2)dif sigma \
=integral_0^(pi/2)dif theta integral_(1/(sin theta+cos theta))^(2/(sin theta+cos theta))dif r \
=integral_0^(pi/2)1/(sin theta+cos theta)dif theta=sqrt(2)ln(sqrt(2)+1), $
所以
$ integral.double_D f(x,y)dif sigma=4[1/12+sqrt(2)ln(sqrt(2)+1)] \
=1/3+4sqrt(2)ln(sqrt(2)+1). $
]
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
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2008 数三 11])[
设 $D={(x,y)bar x^2+y^2<=1}$，则 $integral.double_D (x^2-y)dif x dif y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$pi/4$.
]
]

#ezexam.question(label: n => [2008 数二 18、数三 17])[
计算 $integral.double_D max{x y,1}dif x dif y$，其中 $D={(x,y)bar 0<=x<=2,0<=y<=2}$.
#ezexam.solution(show-number: false)[
解　曲线 $x y=1$ 将区域 $D$ 分成如图所示的两个区域 $D_1$ 和 $D_2$.
#import "@preview/cetz:0.5.2": canvas, draw
#canvas({
 import draw: *
 line((-0.3,0),(2.8,0),mark:(end:"stealth"));line((0,-0.3),(0,2.7),mark:(end:"stealth"))
 line((0,2),(2,2),(2,0));line((0.5,0),(0.5,2),stroke:(dash:"dashed"))
 let pts=range(0,41).map(i=>{let x=0.5+1.5*i/40;(x,1/x)})
 line(..pts)
 content((2.9,0),$x$);content((0,2.9),$y$);content((-0.2,-0.2),$O$);content((-0.2,2),[2]);content((2,-0.2),[2]);content((0.5,-0.35),$1/2$)
 content((1.3,1.6),$D_1$);content((0.35,0.55),$D_2$)
})
$ integral.double_D max{x y,1}dif x dif y \
=integral.double_(D_1) x y dif x dif y+integral.double_(D_2) dif x dif y \
=integral_(1/2)^2 dif x integral_(1/x)^2 x y dif y+integral_0^(1/2) dif x integral_0^2 dif y+integral_(1/2)^2 dif x integral_0^(1/x) dif y \
=15/4-ln 2+1+2ln 2=19/4+ln 2. $
]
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
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2009 数二 19、数三 17])[
计算二重积分 $integral.double_D(x-y)dif x dif y$，其中 $D={(x,y)|(x-1)^2+(y-1)^2<=2,y>=x}$.
#ezexam.solution(show-number: false)[
解法1　如下左图，区域 $D$ 的极坐标表示为 $0<=r<=2(sin theta+cos theta),pi/4<=theta<=3pi/4$.
#import "@preview/cetz:0.5.2": canvas, draw
#let region-diagram(split: false) = canvas({
 import draw: *
 let r=calc.sqrt(2)
 circle((1,1),radius:r)
 line((-.8,0),(3,0),mark:(end:">"));line((0,-.7),(0,3),mark:(end:">"));line((-.1,-.1),(2.7,2.7))
 for x in range(-4,21).map(i=>i/10) {
  let a=1-calc.sqrt(2-calc.pow(x - 1,2));let b=1+calc.sqrt(2-calc.pow(x - 1,2))
  line((x,calc.max(x,a)),(x,b),stroke:.3pt)
 }
 content((3,-.15),$x$);content((-.15,3),$y$);content((-.15,-.15),$O$)
 if split {content((-.2,1),$D_1$);content((.7,1.7),$D_2$);content((2.2,2.1),[(2,2)]);content((-.5,-.2),$1-sqrt(2)$)} else {content((.5,1.4),$D$)}
})
#grid(columns:2,gutter:1em,region-diagram(),region-diagram(split:true))
$ integral.double_D(x-y)dif x dif y \
=integral_(pi/4)^(3pi/4)dif theta integral_0^(2(sin theta+cos theta))r^2(cos theta-sin theta)dif r \
=8/3 integral_(pi/4)^(3pi/4)(sin theta+cos theta)^3 dif(sin theta+cos theta) \
=2/3(sin theta+cos theta)^4|_(pi/4)^(3pi/4)=-8/3. $

解法2　将区域 $D$ 分成 $D_1,D_2$ 两部分（如上右图），其中
$ D_1={(x,y)|1-sqrt(2-(x-1)^2)<=y<=1+sqrt(2-(x-1)^2),1-sqrt(2)<=x<=0}, $
$ D_2={(x,y)|x<=y<=1+sqrt(2-(x-1)^2),0<=x<=2}. $
由二重积分的性质知
$ integral.double_D(x-y)dif x dif y=integral.double_(D_1)(x-y)dif x dif y+integral.double_(D_2)(x-y)dif x dif y, $
而
$ integral.double_(D_1)(x-y)dif x dif y \
=integral_(1-sqrt(2))^0 dif x integral_(1-sqrt(2-(x-1)^2))^(1+sqrt(2-(x-1)^2))(x-y)dif y \
=integral_(1-sqrt(2))^0 2(x-1)sqrt(2-(x-1)^2)dif x \
=-2/3[sqrt(2-(x-1)^2)]^3|_(1-sqrt(2))^0=-2/3, $
$ integral.double_(D_2)(x-y)dif x dif y \
=integral_0^2 dif x integral_x^(1+sqrt(2-(x-1)^2))(x-y)dif y \
=-1/2 integral_0^2[2-2(x-1)sqrt(2-(x-1)^2)]dif x \
=-1/2[2x+2/3(sqrt(2-(x-1)^2))^3]|_0^2=-2, $
所以 $integral.double_D(x-y)dif x dif y=-2/3-2=-8/3$.
]
]

#ezexam.question(label: n => [2010 数三 16])[
计算二重积分 $integral.double_D(x+y)^3 dif x dif y$，其中 $D$ 由曲线 $x=sqrt(1+y^2)$ 与直线 $x+sqrt(2)y=0$ 及 $x-sqrt(2)y=0$ 围成.
#ezexam.solution(show-number: false)[
解　区域 $D$ 如图所示.
#import "@preview/cetz:0.5.2": canvas, draw
#canvas({import draw: *;line((-.2,0),(1.8,0),mark:(end:">"));line((0,-1.3),(0,1.4),mark:(end:">"));let r=calc.sqrt(2);line((0,0),(r,1));line((0,0),(r,-1));bezier((r,-1),(1,0),(1.1,-.7),(1,-.3));bezier((1,0),(r,1),(1,.3),(1.1,.7));for t in range(-9,10).map(i=>i/10){line((r*calc.abs(t),t),(calc.sqrt(1+t*t),t),stroke:.3pt)};line((0,1),(r,1),(r,0),stroke:(dash:"dashed"));content((-.1,-.1),$O$);content((1.8,-.1),$x$);content((-.1,1.4),$y$);content((r,1.18),[$(sqrt(2),1)$])})
$ "原式"=integral.double_D(x^3+3x^2 y+3x y^2+y^3)dif x dif y \
=integral.double_D(x^3+3x y^2)dif x dif y \
=2integral_0^1 dif y integral_(sqrt(2)y)^(sqrt(1+y^2))(x^3+3x y^2)dif x \
=1/2 integral_0^1(1+2y^2-3y^4)dif y+3integral_0^1(y^2-y^4)dif y=14/15. $
]
]

#ezexam.question(label: n => [2010 数二 20])[
计算二重积分 $I=integral.double_D r^2 sin theta sqrt(1-r^2 cos 2theta)dif r dif theta$，其中 $D={(r,theta)|0<=r<=sec theta,0<=theta<=pi/4}$.
#ezexam.solution(show-number: false)[
解　由题设知，积分区域 $D$ 如图所示，将积分化为直角坐标系下的二重积分为
#import "@preview/cetz:0.5.2": canvas, draw
#canvas({import draw: *;line((0,0),(1,0),(1,1),close:true);line((-.2,0),(1.5,0),mark:(end:">"));line((0,-.2),(0,1.5),mark:(end:">"));for t in range(1,10).map(i=>i/10){line((t,0),(1,1 - t),stroke:.3pt)};content((1.5,-.1),$x$);content((-.1,1.5),$y$);content((-.1,-.1),$O$);content((.7,.3),$D$);content((1.1,1.1),[(1,1)]);content((.35,.6),$y=x$);content((1,-.15),[1])})
$ I=integral.double_D r^2 sin theta sqrt(1-r^2 cos^2 theta+r^2 sin^2 theta)dif r dif theta \
=integral.double_D y sqrt(1-x^2+y^2)dif x dif y \
=1/2 integral_0^1 dif x integral_0^x sqrt(1-x^2+y^2)dif(1-x^2+y^2) \
=1/3 integral_0^1(1-x^2+y^2)^(3/2)|_0^x dif x \
=1/3 integral_0^1[1-(1-x^2)^(3/2)]dif x. $
设 $x=sin t$，则
$ I=1/3-1/3 integral_0^(pi/2)cos^4 t dif t \
=1/3-1/3 dot 3/4 dot 1/2 dot pi/2=1/3-pi/16. $
]
]

#ezexam.question(label: n => [2011 数一 19、数二 21])[
已知函数 $f(x,y)$ 具有二阶连续偏导数，且 $f(1,y)=0,f(x,1)=0,integral.double_D f(x,y)dif x dif y=a$，其中 $D={(x,y)|0<=x<=1,0<=y<=1}$. 计算二重积分 $I=integral.double_D x y f''_(x y)(x,y)dif x dif y$.
#ezexam.solution(show-number: false)[
解　因为 $f(1,y)=0,f(x,1)=0$，所以
$ f'_y(1,y)=0,quad f'_x(x,1)=0, $
从而
$ I=integral_0^1 x dif x integral_0^1 y f''_(x y)(x,y)dif y $
$ =integral_0^1 x[y f'_x(x,y)|_(y=0)^(y=1)-integral_0^1 f'_x(x,y)dif y]dif x $
$ =-integral_0^1 dif y integral_0^1 x f'_x(x,y)dif x $
$ =-integral_0^1[x f(x,y)|_(x=0)^(x=1)-integral_0^1 f(x,y)dif x]dif y $
$ =integral_0^1 dif y integral_0^1 f(x,y)dif x=a. $
]
]

#ezexam.question(label: n => [2011 数三 19])[
设函数 $f(x)$ 在区间 $[0,1]$ 上具有连续导数，$f(0)=1$，且满足
$ integral.double_(D_t)f'(x+y)dif x dif y=integral.double_(D_t)f(t)dif x dif y, $
其中 $D_t={(x,y)|0<=y<=t-x,0<=x<=t}(0<t<=1)$，求 $f(x)$ 的表达式.
#ezexam.solution(show-number: false)[
解
$ integral.double_(D_t)f'(x+y)dif x dif y=integral_0^t dif x integral_0^(t-x)f'(x+y)dif y $
$ =integral_0^t[f(t)-f(x)]dif x=t f(t)-integral_0^t f(x)dif x, $
又 $integral.double_(D_t)f(t)dif x dif y=t^2/2 f(t)$，由题设有
$ t f(t)-integral_0^t f(x)dif x=t^2/2 f(t). $
两边求导整理得 $(2-t)f'(t)=2f(t)$，解得 $f(t)=C/(2-t)^2$. 代入 $f(0)=1$，得 $C=4$，故
$ f(x)=4/(2-x)^2 quad (0<=x<=1). $
]
]

#ezexam.question(label: n => [2011 数二 13])[
设平面区域 $D$ 由直线 $y=x$，圆 $x^2+y^2=2y$ 及 $y$ 轴所围成，则二重积分 $integral.double_D x y dif sigma=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$7/12$.
]
]

#ezexam.question(label: n => [2012 数三 16])[
计算二重积分 $integral.double_D e^x x y dif x dif y$，其中 $D$ 是以曲线 $y=sqrt(x),y=1/sqrt(x)$ 及 $y$ 轴为边界的无界区域.
#ezexam.solution(show-number: false)[
解
$ integral.double_D e^x x y dif x dif y&=integral_0^1 dif x integral_sqrt(x)^(1/sqrt(x))e^x x y dif y \
 &=1/2 integral_0^1 e^x(1-x^2)dif x=lr(1/2 e^x(1-x^2))|_0^1+integral_0^1 x e^x dif x \
 &=-1/2+lr(x e^x)|_0^1-integral_0^1 e^x dif x=1/2. $
]
]

#ezexam.question(label: n => [2012 数二 6])[
设区域 $D$ 由曲线 $y=sin x,x=±pi/2,y=1$ 围成，则 $integral.double_D(x y^5-1)dif x dif y=$
#choices([$pi$.],[2.],[$-2$.],[$-pi$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2012 数二 18])[
计算二重积分 $integral.double_D x y dif sigma$，其中区域 $D$ 由曲线 $r=1+cos theta (0<=theta<=pi)$ 与极轴围成.
#ezexam.solution(show-number: false)[
*解法1*
$ integral.double_D x y dif sigma&=integral.double_D r^3 cos theta sin theta dif r dif theta \
 &=integral_0^pi dif theta integral_0^(1+cos theta)r^3 cos theta sin theta dif r \
 &=1/4 integral_0^pi(1+cos theta)^4 cos theta sin theta dif theta \
 &=1/4 integral_0^pi(1+cos theta)^4[1-(1+cos theta)]dif(1+cos theta) \
 &=1/4[lr(1/5(1+cos theta)^5)|_0^pi-lr(1/6(1+cos theta)^6)|_0^pi] \
 &=1/4(-2^5/5+2^6/6)=16/15. $

*解法2*
$ integral.double_D x y dif sigma&=1/4 integral_0^pi(1+cos theta)^4 cos theta sin theta dif theta. $
令 $cos theta=t$，
$ &=1/4 integral_(-1)^1(1+t)^4 t dif t \
 &=1/4 integral_(-1)^1(t+4t^2+6t^3+4t^4+t^5)dif t \
 &=2integral_0^1(t^2+t^4)dif t=16/15. $
]
]

#ezexam.question(label: n => [2013 数二 6、数三 3])[
设 $D_k$ 是圆域 $D={(x,y) bar x^2+y^2<=1}$ 在第 $k$ 象限的部分，记 $I_k=integral.double_(D_k)(y-x)dif x dif y (k=1,2,3,4)$，则
#choices([$I_1>0$.],[$I_2>0$.],[$I_3>0$.],[$I_4>0$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2013 数二 17、数三 17])[
设平面区域 $D$ 由直线 $x=3y,y=3x$ 及 $x+y=8$ 围成，计算 $integral.double_D x^2 dif x dif y$.
#ezexam.solution(show-number: false)[
$ integral.double_D x^2 dif x dif y&=integral_0^2 dif x integral_(x/3)^(3x)x^2 dif y+integral_2^6 dif x integral_(x/3)^(8-x)x^2 dif y \
&=8/3 integral_0^2 x^3 dif x+integral_2^6(8x^2-4/3 x^3)dif x \
&=2/3 x^4|_0^2+(8/3 x^3-1/3 x^4)|_2^6=416/3. $
]
]

#ezexam.question(label: n => [2014 数二 17、数三 16])[
设平面区域 $D={(x,y) bar 1<=x^2+y^2<=4,x>=0,y>=0}$，计算 $integral.double_D (x sin(pi sqrt(x^2+y^2)))/(x+y)dif x dif y$.
#ezexam.solution(show-number: false)[
$ &integral.double_D (x sin(pi sqrt(x^2+y^2)))/(x+y)dif x dif y \
&=integral_0^(pi/2)(cos theta)/(cos theta+sin theta)dif theta dot integral_1^2 r sin(pi r)dif r. $
由于
$ &integral_0^(pi/2)(cos theta)/(cos theta+sin theta)dif theta \
&=integral_0^(pi/2)(sin theta)/(cos theta+sin theta)dif theta \
&=1/2 integral_0^(pi/2)(cos theta+sin theta)/(cos theta+sin theta)dif theta=pi/4, $
$ integral_1^2 r sin(pi r)dif r=1/pi(-r cos(pi r)+1/pi sin(pi r))|_1^2=-3/pi, $
故所求积分为 $-3/4$.
]
]

#ezexam.question(label: n => [2015 数一 4、数二 6])[
设 $D$ 是第一象限中由曲线 $2x y=1,4x y=1$ 与直线 $y=x,y=sqrt(3)x$ 围成的平面区域，函数 $f(x,y)$ 在 $D$ 上连续，则 $integral.double_D f(x,y)dif x dif y=$
#choices([$integral_(pi/4)^(pi/3)dif theta integral_(1/(2sin 2theta))^(1/(sin 2theta)) f(r cos theta,r sin theta)dif r$.], [$integral_(pi/4)^(pi/3)dif theta integral_(1/sqrt(2sin 2theta))^(1/sqrt(sin 2theta)) r f(r cos theta,r sin theta)dif r$.], [$integral_(pi/4)^(pi/3)dif theta integral_(1/(2sin 2theta))^(1/(sin 2theta)) r f(r cos theta,r sin theta)dif r$.], [$integral_(pi/4)^(pi/3)dif theta integral_(1/sqrt(2sin 2theta))^(1/sqrt(sin 2theta)) f(r cos theta,r sin theta)dif r$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2015 数三 3])[
设 $D={(x,y)|x^2+y^2<=2x,x^2+y^2<=2y}$，函数 $f(x,y)$ 在 $D$ 上连续，则 $integral.double_D f(x,y)dif x dif y=$
#choices([$integral_0^(pi/4)dif theta integral_0^(2cos theta)f(r cos theta,r sin theta)r dif r+integral_(pi/4)^(pi/2)dif theta integral_0^(2sin theta)f(r cos theta,r sin theta)r dif r$.], [$integral_0^(pi/4)dif theta integral_0^(2sin theta)f(r cos theta,r sin theta)r dif r+integral_(pi/4)^(pi/2)dif theta integral_0^(2cos theta)f(r cos theta,r sin theta)r dif r$.], [$2integral_0^1 dif x integral_(1-sqrt(1-x^2))^x f(x,y)dif y$.], [$2integral_0^1 dif x integral_x^sqrt(2x-x^2)f(x,y)dif y$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2015 数二 18、数三 16])[
计算二重积分 $integral.double_D x(x+y)dif x dif y$，其中 $D={(x,y)|x^2+y^2<=2,y>=x^2}$.
#ezexam.solution(show-number: false)[
因为区域 $D$ 关于 $y$ 轴对称，所以 $integral.double_D x y dif x dif y=0$.
$ integral.double_D x(x+y)dif x dif y&=integral.double_D x^2 dif x dif y \
&=2integral_0^1 dif x integral_(x^2)^sqrt(2-x^2)x^2 dif y \
&=2integral_0^1 x^2(sqrt(2-x^2)-x^2)dif x \
&=2integral_0^1 x^2 sqrt(2-x^2)dif x-2integral_0^1 x^4 dif x. $
令 $x=sqrt(2)sin t$，则
$ integral_0^1 x^2 sqrt(2-x^2)dif x&=integral_0^(pi/4)4sin^2 t cos^2 t dif t \
&=1/2 integral_0^(pi/4)(1-cos 4t)dif t=pi/8, $
又 $integral_0^1 x^4 dif x=1/5$，所以
$ integral.double_D x(x+y)dif x dif y=pi/4-2/5. $
]
]

#ezexam.question(label: n => [2016 数一 15])[
已知平面区域 $D={(r,theta)|2<=r<=2(1+cos theta),-pi/2<=theta<=pi/2}$，计算二重积分 $integral.double_D x dif x dif y$.
#ezexam.solution(show-number: false)[
$ integral.double_D x dif x dif y&=2integral_0^(pi/2)dif theta integral_2^(2(1+cos theta)) r^2 cos theta dif r \
&=16/3 integral_0^(pi/2)[(1+cos theta)^3-1]cos theta dif theta \
&=16/3 integral_0^(pi/2)(3cos^2 theta+3cos^3 theta+cos^4 theta)dif theta \
&=32/3+5pi. $
]
]

#ezexam.question(label: n => [2016 数三 3])[
设 $J_i=integral.double_ (D_i) root(3,x-y) dif x dif y$（$i=1,2,3$），其中
$ D_1={(x,y) bar.v 0<=x<=1,0<=y<=1}, \
D_2={(x,y) bar.v 0<=x<=1,0<=y<=sqrt(x)}, \
D_3={(x,y) bar.v 0<=x<=1,x^2<=y<=1}, $
则（　）.
#choices([$J_1<J_2<J_3$],[$J_3<J_1<J_2$],[$J_2<J_3<J_1$],[$J_2<J_1<J_3$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2016 数三 12])[
设 $D={(x,y) bar.v abs(x)<=y<=1,-1<=x<=1}$，则 $integral.double_D x^2 e^(-y^2) dif x dif y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/3-2/(3e)$.
]
]

#ezexam.question(label: n => [2016 数二 18])[
设 $D$ 是由直线 $y=1$，$y=x$，$y=-x$ 围成的有界区域，计算二重积分 $integral.double_D (x^2-x y-y^2)/(x^2+y^2) dif x dif y$.
#ezexam.solution(show-number: false)[
解　因为区域 $D$ 关于 $y$ 轴对称，所以 $integral.double_D (x y)/(x^2+y^2) dif x dif y=0$.
$ integral.double_D (x^2-x y-y^2)/(x^2+y^2) dif x dif y
 &=integral.double_D (x^2-y^2)/(x^2+y^2) dif x dif y \
 &=integral_(pi/4)^(3pi/4) dif theta integral_0^(1/sin theta)(r^2(cos^2 theta-sin^2 theta))/r^2 r dif r \
 &=1/2 integral_(pi/4)^(3pi/4) (csc^2 theta-2)dif theta \
 &=1/2[-cot theta-2theta]_(pi/4)^(3pi/4)=1-pi/2. $
]
]

#ezexam.question(label: n => [2017 数三 16])[
计算积分 $integral.double_D y^3/(1+x^2+y^4)^2 dif x dif y$，其中 $D$ 是第一象限中以曲线 $y=sqrt(x)$ 与 $x$ 轴为边界的无界区域.
#ezexam.solution(show-number: false)[
解
$ integral.double_D y^3/(1+x^2+y^4)^2 dif x dif y
 &=integral_0^(+infinity)dif x integral_0^(sqrt(x))y^3/(1+x^2+y^4)^2 dif y \
 &=1/4 integral_0^(+infinity)[-1/(1+x^2+y^4)]_0^(sqrt(x))dif x \
 &=1/4 integral_0^(+infinity)(1/(1+x^2)-1/(1+2x^2))dif x \
 &=1/4(arctan x|_0^(+infinity)-sqrt(2)/2 arctan(sqrt(2)x)|_0^(+infinity)) \
 &=(2-sqrt(2))/16 pi. $
]
]

#ezexam.question(label: n => [2017 数二 20])[
已知平面区域 $D={(x,y) bar.v x^2+y^2<=2y}$，计算二重积分 $integral.double_D (x+1)^2 dif x dif y$.
#ezexam.solution(show-number: false)[
解　$integral.double_D (x+1)^2 dif x dif y=integral.double_D (x^2+2x+1)dif x dif y$.
$D$ 的边界曲线在极坐标系下的方程为 $r=2sin theta$（$0<=theta<=pi$），所以
$ integral.double_D x^2 dif x dif y
 &=integral_0^pi dif theta integral_0^(2sin theta)r^3 cos^2 theta dif r \
 &=4integral_0^pi sin^4 theta cos^2 theta dif theta \
 &=integral_0^pi (1-cos 2theta)/2 dot sin^2 2theta dif theta \
 &=1/2 integral_0^pi sin^2 2theta dif theta-1/2 integral_0^pi cos 2theta sin^2 2theta dif theta \
 &=1/4 integral_0^pi(1-cos 4theta)dif theta=pi/4. $
又因为 $integral.double_D (2x+1)dif x dif y=integral.double_D 2x dif x dif y+integral.double_D 1 dif x dif y=0+pi=pi$，
所以 $integral.double_D (x+1)^2 dif x dif y=5pi/4$.
]
]

#ezexam.question(label: n => [2018 数三 16])[
设平面区域 $D$ 由曲线 $y=sqrt(3(1-x^2))$ 与直线 $y=sqrt(3)x$ 及 $y$ 轴围成，计算二重积分 $integral.double_D x^2 dif x dif y$.
#ezexam.solution(show-number: false)[
解
$ integral.double_D x^2 dif x dif y=integral_0^(1/sqrt(2)) dif x integral_(sqrt(3)x)^sqrt(3(1-x^2)) x^2 dif y \
 =sqrt(3) integral_0^(1/sqrt(2)) x^2(sqrt(1-x^2)-x) dif x \
 =sqrt(3) integral_0^(1/sqrt(2)) x^2 sqrt(1-x^2) dif x-sqrt(3) integral_0^(1/sqrt(2)) x^3 dif x. $
令 $x=sin t$，则
$ integral_0^(1/sqrt(2)) x^2 sqrt(1-x^2) dif x=integral_0^(pi/4) sin^2 t cos^2 t dif t \
 =1/8 integral_0^(pi/4) (1-cos 4t) dif t=pi/32. $
又 $integral_0^(1/sqrt(2)) x^3 dif x=1/16$，所以
$ integral.double_D x^2 dif x dif y=sqrt(3)/16 (pi/2-1). $
]
]

#ezexam.question(label: n => [2018 数二 17])[
设平面区域 $D$ 由曲线 $cases(x=t-sin t,y=1-cos t)$（$0<=t<=2pi$）与 $x$ 轴围成，计算二重积分 $integral.double_D (x+2y) dif x dif y$.
#ezexam.solution(show-number: false)[
解
$ integral.double_D (x+2y) dif x dif y \
 =integral.double_D (x-pi) dif x dif y+integral.double_D (2y+pi) dif x dif y. $
因为 $D$ 关于直线 $x=pi$ 对称，所以 $integral.double_D (x-pi) dif x dif y=0$. 设曲线 $cases(x=t-sin t,y=1-cos t)$（$0<=t<=2pi$）的直角坐标方程为 $y=y(x)$（$0<=x<=2pi$），则
$ integral.double_D (2y+pi) dif x dif y \
 =integral_0^(2pi) dif x integral_0^(y(x)) (2y+pi) dif y \
 =integral_0^(2pi) [y^2(x)+pi y(x)] dif x. $
又
$ integral_0^(2pi) y^2(x) dif x=integral_0^(2pi) (1-cos t)^3 dif t \
 =integral_0^(2pi) (1-3cos t+3cos^2 t-cos^3 t) dif t=5pi, \
 integral_0^(2pi) y(x) dif x=integral_0^(2pi) (1-cos t)^2 dif t \
 =integral_0^(2pi) (1-2cos t+cos^2 t) dif t=3pi, $
所以 $integral.double_D (x+2y) dif x dif y=pi(5+3pi)$.
]
]

#ezexam.question(label: n => [2019 数二 5])[
已知平面区域 $D={(x,y) | abs(x)+abs(y)<=pi/2}$，记 $I_1=integral.double_D sqrt(x^2+y^2)dif x dif y$，$I_2=integral.double_D sin sqrt(x^2+y^2)dif x dif y$，$I_3=integral.double_D (1-cos sqrt(x^2+y^2))dif x dif y$，则（　）.
#choices([$I_3<I_2<I_1$.],[$I_2<I_1<I_3$.],[$I_1<I_2<I_3$.],[$I_2<I_3<I_1$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2019 数二 18])[
已知平面区域 $D={(x,y) | abs(x)<=y,(x^2+y^2)^3<=y^4}$，计算二重积分 $integral.double_D (x+y)/sqrt(x^2+y^2)dif x dif y$.
#ezexam.solution(show-number: false)[
因为 $D$ 关于 $y$ 轴对称，含 $x$ 的积分为0. 设 $D_1$ 为 $D$ 在 $y$ 轴右侧的部分，极坐标下为 $pi/4<=theta<=pi/2$、$0<=r<=sin^2 theta$. 因而
$ I=2integral_(pi/4)^(pi/2)dif theta integral_0^(sin^2 theta) r sin theta dif r
=integral_(pi/4)^(pi/2)sin^5 theta dif theta
=-[cos theta-2/3 cos^3 theta+1/5 cos^5 theta]_(pi/4)^(pi/2)
=43sqrt(2)/120. $
]
]

#ezexam.question(label: n => [2020 数三 18])[
设 $D={(x,y) | x^2+y^2<=1,y>=0}$，连续函数 $f(x,y)$ 满足 $f(x,y)=y sqrt(1-x^2)+x integral.double_D f(x,y)dif x dif y$，求 $integral.double_D x f(x,y)dif x dif y$.
#ezexam.solution(show-number: false)[
令 $a=integral.double_D f(x,y)dif x dif y$. 因 $integral.double_D x dif x dif y=0$，
$ a=integral.double_D y sqrt(1-x^2)dif x dif y=integral_0^1(1-x^2)^(3/2)dif x
=integral_0^(pi/2)cos^4 t dif t=3pi/16. $
故 $f(x,y)=y sqrt(1-x^2)+3pi x/16$. 再利用关于 $y$ 轴的对称性，
$ integral.double_D x f(x,y)dif x dif y=3pi/16 integral_0^pi dif theta integral_0^1 r^3 cos^2 theta dif r=3pi^2/128. $
]
]

#ezexam.question(label: n => [2020 数二 19])[
设平面区域 $D$ 由直线 $x=1,x=2,y=x$ 与 $x$ 轴围成，计算 $integral.double_D sqrt(x^2+y^2)/x dif x dif y$.
#ezexam.solution(show-number: false)[
极坐标下 $0<=theta<=pi/4$、$1/(cos theta)<=r<=2/(cos theta)$. 因而
$ I=integral_0^(pi/4)dif theta integral_(1/(cos theta))^(2/(cos theta)) r/(cos theta)dif r
=3/2 integral_0^(pi/4)sec^3 theta dif theta. $
分部积分得 $integral_0^(pi/4)sec^3 theta dif theta=1/2[sqrt(2)+ln(sqrt(2)+1)]$，故
$ I=3/4[sqrt(2)+ln(sqrt(2)+1)]. $
]
]

#ezexam.question(label: n => [2021 数一 20])[
设 $D subset bold(R)^2$ 是有界单连通区域，$I(D)=integral.double_D (4-x^2-y^2)dif x dif y$ 取得最大值的积分区域为 $D_1$.

（1）求 $I(D_1)$ 的值；

（2）计算 $integral_(partial D_1) ((x e^(x^2+4y^2)+y)dif x+(4y e^(x^2+4y^2)-x)dif y)/(x^2+4y^2)$，其中 $partial D_1$ 是 $D_1$ 的正向边界.
#ezexam.solution(show-number: false)[
（1）被积函数在圆盘 $D_1={(x,y) | x^2+y^2<=4}$ 内非负，在其外非正，故最大积分区域为此圆盘，
$ I(D_1)=integral_0^(2pi)dif theta integral_0^2(4-r^2)r dif r=8pi. $
（2）取 $L:x^2+4y^2=1$，顺时针为正向. 记 $P=(x e^(x^2+4y^2)+y)/(x^2+4y^2)$，$Q=(4y e^(x^2+4y^2)-x)/(x^2+4y^2)$，则 $Q_x=P_y$. 在环域上由格林公式得原积分为 $-integral_L(e x+y)dif x+(4e y-x)dif y$，再在椭圆内部用格林公式得
$ I=-integral.double_(x^2+4y^2<=1)2dif x dif y=-pi. $
]
]

#ezexam.question(label: n => [2021 数三 19])[
设有界区域 $D$ 是圆 $x^2+y^2=1$ 和直线 $y=x$ 以及 $x$ 轴在第一象限围成的部分，计算二重积分 $integral.double_D e^((x+y)^2)(x^2-y^2)dif x dif y$.
#ezexam.solution(show-number: false)[
极坐标下 $0<=r<=1$、$0<=theta<=pi/4$，故
$ I=integral_0^1 dif r integral_0^(pi/4)e^(r^2(sin theta+cos theta)^2)r^3(cos^2 theta-sin^2 theta)dif theta
=1/2 integral_0^1 r dif r integral_0^(pi/4)e^(r^2(sin theta+cos theta)^2)dif(r^2(sin theta+cos theta)^2)
=1/2 integral_0^1 r(e^(2r^2)-e^(r^2))dif r=(e-1)^2/8. $
]
]

#ezexam.question(label: n => [2021 数二 21])[
设平面区域 $D$ 由曲线 $(x^2+y^2)^2=x^2-y^2$（$x>=0,y>=0$）与 $x$ 轴围成，计算二重积分 $integral.double_D x y dif x dif y$.
#ezexam.solution(show-number: false)[
极坐标下，边界曲线为 $r^2=cos 2theta$（$0<=theta<=pi/4$），因而
$ I=integral_0^(pi/4)dif theta integral_0^(sqrt(cos 2theta))r^3 cos theta sin theta dif r
=1/4 integral_0^(pi/4)cos theta sin theta cos^2 2theta dif theta
=-1/48[cos^3 2theta]_0^(pi/4)=1/48. $
]
]

#ezexam.question(label: n => [2022 数一 18、数二 19、数三 19])[
已知平面区域 $D={(x,y) | y-2<=x<=sqrt(4-y^2),0<=y<=2}$，计算 $I=integral.double_D (x-y)^2/(x^2+y^2)dif x dif y$.
#ezexam.solution(show-number: false)[
分析　本题考查二重积分、区域可加性及区域对称性. 解法1　按两象限分为
$ D_1={ (r,theta)|0<=r<=2,0<=theta<=pi/2}， $
$ D_2={ (r,theta)|0<=r<=2/(sin theta-cos theta),pi/2<=theta<=pi}. $
所以
$ I=integral_0^(pi/2)dif theta integral_0^2(cos theta-sin theta)^2 r dif r+integral_(pi/2)^pi dif theta integral_0^(2/(sin theta-cos theta))(cos theta-sin theta)^2 r dif r $
$ =2integral_0^(pi/2)(1-2sin theta cos theta)dif theta+integral_(pi/2)^pi 2dif theta=2pi-2. $

解法2　令 $D_1={(x,y)|y-2<=x<=0,0<=y<=2}$，$D_2={(x,y)|0<=x<=sqrt(4-y^2),0<=y<=2}$.
$ I=pi+2-integral.double_(D_1)2x y/(x^2+y^2)dif x dif y-integral.double_(D_2)2x y/(x^2+y^2)dif x dif y. $
第一项重积分用极坐标并令 $t=tan theta$，得
$ integral_(-infinity)^0 4t/((1+t^2)(1-t)^2)dif t=integral_(-infinity)^0[2/(1-t)^2-2/(1+t^2)]dif t=2-pi. $
第二项重积分为 $integral_0^(pi/2)4cos theta sin theta dif theta=2$，所以 $I=pi+2-(2-pi)-2=2pi-2$. 解法3　令 $D_1={(x,y)|2-x<=y<=sqrt(4-x^2),0<=x<=2}$，由对称性，
$ integral.double_D 2x y/(x^2+y^2)dif x dif y=integral.double_(D_1)2x y/(x^2+y^2)dif x dif y $
$ =integral_0^(pi/2)4cos theta sin theta dif theta-integral_0^(pi/2)4cos theta sin theta/(cos theta+sin theta)^2 dif theta=4-pi. $
于是 $I=pi+2-(4-pi)=2pi-2$. 解法4　直接用直角坐标：
$ integral.double_D 2x y/(x^2+y^2)dif x dif y=integral_0^2 y[ln 4-ln(2y^2-4y+4)]dif y $
$ =integral_0^2 y^2(y-1)/(y^2-2y+2)dif y=integral_0^2[y+1-2/(y^2-2y+2)]dif y=4-pi. $
所以 $I=2pi-2$. 典型错误　不利用 $ (x-y)^2/(x^2+y^2)=1-2x y/(x^2+y^2)$；不熟悉区域边界及极坐标积分限；漏写极坐标面积微元；原函数运算不熟练.
]
]

#ezexam.question(label: n => [2023 数三 19])[
已知平面区域 $D={(x,y) | (x-1)^2+y^2<=1}$，计算二重积分 $integral.double_D abs(sqrt(x^2+y^2)-1)dif x dif y$.
#ezexam.solution(show-number: false)[
分析　本题考查二重积分的区域可加性及选择坐标系. 解法1　记 $D_1$ 为 $D$ 内满足 $x^2+y^2<=1$ 的部分，$D_2$ 为 $D$ 内满足 $x^2+y^2>=1$ 的部分，则
$ I=integral.double_D(1-sqrt(x^2+y^2))dif x dif y+2integral.double_(D_2)(sqrt(x^2+y^2)-1)dif x dif y. $
极坐标下，
$ integral.double_D(1-sqrt(x^2+y^2))dif x dif y
=pi-integral_(-pi/2)^(pi/2)dif theta integral_0^(2cos theta)r^2 dif r=pi-32/9, $
$ integral.double_(D_2)(sqrt(x^2+y^2)-1)dif x dif y
=integral_(-pi/3)^(pi/3)dif theta integral_1^(2cos theta)(r-1)r dif r
=3sqrt(3)/2-5pi/9. $
故 $I=3sqrt(3)-(32+pi)/9$. 解法2　直接分区域，利用关于 $x$ 轴的对称性：
$ integral.double_(D_1)(1-sqrt(x^2+y^2))dif x dif y=2integral_0^(pi/3)dif theta integral_0^1(1-r)r dif r+2integral_(pi/3)^(pi/2)dif theta integral_0^(2cos theta)(1-r)r dif r $
$ =4pi/9+3sqrt(3)/2-32/9. $
另一区域的积分仍为 $3sqrt(3)/2-5pi/9$，相加得 $3sqrt(3)-(32+pi)/9$. 典型错误　不灵活使用区域可加性；忽略对称性；写错边界曲线的极坐标方程或积分限；漏写面积微元 $r dif r dif theta$.
]
]

#ezexam.question(label: n => [2023 数二 20])[
设平面有界区域 $D$ 位于第一象限，由曲线 $x^2+y^2-x y=1$、$x^2+y^2-x y=2$ 与直线 $y=sqrt(3)x,y=0$ 围成，计算 $integral.double_D 1/(3x^2+y^2)dif x dif y$.
#ezexam.solution(show-number: false)[
分析　本题考查二重积分的性质与计算. 极坐标下 $0<=theta<=pi/3$，$1/sqrt(1-cos theta sin theta)<=r<=sqrt(2)/sqrt(1-cos theta sin theta)$. 因而
$ I=ln 2/2 integral_0^(pi/3)dif theta/(3cos^2 theta+sin^2 theta)
=ln 2/2 integral_0^(sqrt(3))dif u/(3+u^2)
=sqrt(3)pi ln 2/24. $

典型错误　不熟悉所围区域；极坐标累次积分的积分限错误；漏记面积微元中的 $r$.
]
]

#ezexam.question(label: n => [2024 数一 17])[
已知平面区域 $D={(x,y) bar.v sqrt(1-y^2)<=x<=1,-1<=y<=1}$，计算 $integral.double_D x/sqrt(x^2+y^2) dif x dif y$.
#ezexam.solution(show-number: false)[
解　记 $D_1={(x,y) bar.v sqrt(1-y^2)<=x<=1,0<=y<=1}$，则
$ integral.double_D x/sqrt(x^2+y^2) dif x dif y=2 integral.double_(D_1) x/sqrt(x^2+y^2) dif x dif y $
$ =2 integral_0^(pi/4) cos theta dif theta integral_1^(1/cos theta) r dif r+2 integral_(pi/4)^(pi/2) cos theta dif theta integral_1^(1/sin theta) r dif r $
$ =integral_0^(pi/4) (1/cos^2 theta-1)cos theta dif theta+integral_(pi/4)^(pi/2) (1/sin^2 theta-1)cos theta dif theta $
$ =integral_0^(pi/4) (sec theta-cos theta) dif theta+integral_(pi/4)^(pi/2) (cos theta/sin^2 theta-cos theta) dif theta $
$ =-integral_0^(pi/2) cos theta dif theta+integral_0^(pi/4) sec theta dif theta+integral_(pi/4)^(pi/2) 1/sin^2 theta dif(sin theta) $
$ =-1+ln(sqrt(2)+1)+(-1+sqrt(2))=ln(sqrt(2)+1)+sqrt(2)-2. $
]
]

#ezexam.question(label: n => [2024 数二 17、数三 17])[
设平面有界区域 $D$ 位于第一象限，由曲线 $x y=1/3$，$x y=3$ 与直线 $y=1/3 x$，$y=3x$ 围成，计算 $integral.double_D (1+x-y) dif x dif y$.
#ezexam.solution(show-number: false)[
解　由于 $D$ 关于直线 $y=x$ 对称，所以 $integral.double_D x dif x dif y=integral.double_D y dif x dif y$. 令 $D_1={(x,y) bar.v 1/(3x)<=y<=3x,1/3<=x<=1}$，$D_2={(x,y) bar.v x/3<=y<=3/x,1<=x<=3}$.
$ integral.double_D (1+x-y) dif x dif y=integral.double_D dif x dif y $
$ =integral.double_(D_1) dif x dif y+integral.double_(D_2) dif x dif y $
$ =integral_(1/3)^1 dif x integral_(1/(3x))^(3x) dif y+integral_1^3 dif x integral_(x/3)^(3/x) dif y $
$ =integral_(1/3)^1 (3x-1/(3x)) dif x+integral_1^3 (3/x-x/3) dif x $
$ =(3/2 x^2-1/3 ln x)|_(1/3)^1+(3ln x-1/6 x^2)|_1^3=8/3 ln 3. $
]
]

#ezexam.question(label: n => [2025 数三 19])[
已知平面有界区域 $D={(x,y) bar.v y^2<=x,x^2<=y}$，计算二重积分 $integral.double_D (x-y+1)^2 dif x dif y$.
#ezexam.solution(show-number: false)[
解　由于 $D$ 关于直线 $y=x$ 对称，所以 $integral.double_D x dif x dif y=integral.double_D y dif x dif y$.
$ integral.double_D (x-y+1)^2 dif x dif y=integral.double_D (x-y)^2 dif x dif y+integral.double_D dif x dif y. $
$ integral.double_D (x-y)^2 dif x dif y=integral_0^1 dif x integral_(x^2)^(sqrt(x)) (x-y)^2 dif y $
$ =integral_0^1 dif x integral_(x^2)^(sqrt(x)) (2x^2-2x y) dif y=integral_0^1 (2x^2 y-x y^2)|_(x^2)^(sqrt(x)) dif x $
$ =integral_0^1 (2x^(5/2)-2x^4-x^2+x^5) dif x=4/7-2/5-1/3+1/6=1/210. $
又 $integral.double_D dif x dif y=integral_0^1 (sqrt(x)-x^2) dif x=1/3$，所以所求积分为 $1/210+1/3=71/210$.
]
]

#ezexam.question(label: n => [2025 数二 20])[
已知平面有界区域 $D={(x,y) bar.v x^2+y^2<=4x,x^2+y^2<=4y}$，计算 $integral.double_D (x-y)^2 dif x dif y$.
#ezexam.solution(show-number: false)[
解　设 $D_1={(x,y) bar.v y<=x,x^2+y^2<=4y}$，由对称性，
$ integral.double_D (x-y)^2 dif x dif y=2integral.double_(D_1) (x-y)^2 dif x dif y. $
$ integral.double_(D_1) (x-y)^2 dif x dif y=integral_0^(pi/4) dif theta integral_0^(4sin theta) r^3(cos theta-sin theta)^2 dif r $
$ =64integral_0^(pi/4)(1-2sin theta cos theta)sin^4 theta dif theta $
$ =64integral_0^(pi/4) sin^4 theta dif theta-128integral_0^(pi/4) sin^5 theta cos theta dif theta $
$ =16integral_0^(pi/4)(1-2cos 2theta+(1+cos 4theta)/2) dif theta-64/3 sin^6 theta|_0^(pi/4) $
$ =16(3pi/8-sin 2theta|_0^(pi/4)+(sin 4theta)/8|_0^(pi/4))-8/3=6pi-56/3. $
所以 $integral.double_D (x-y)^2 dif x dif y=12pi-112/3$.
]
]

#ezexam.question(label: n => [2026 数三 20])[
设平面区域 $D={(x,y) bar.v 0<=x<=1,0<=y<=1}$，计算二重积分 $integral.double_D y/(1+x^2+y^2)^(3/2) dif x dif y$.
#ezexam.solution(show-number: false)[
解　因为 $D={(x,y) bar.v 0<=x<=1,0<=y<=1}$，所以
$ integral.double_D y/(1+x^2+y^2)^(3/2) dif x dif y=integral_0^1 dif x integral_0^1 y/(1+x^2+y^2)^(3/2) dif y $
$ =1/2 integral_0^1 dif x integral_0^1 1/(1+x^2+y^2)^(3/2) dif (1+x^2+y^2) $
$ =integral_0^1 (1/sqrt(1+x^2)-1/sqrt(2+x^2)) dif x $
$ =[ln(x+sqrt(1+x^2))-ln(x+sqrt(2+x^2))]|_0^1=ln((2+sqrt(2))/(1+sqrt(3))). $
]
]

#ezexam.question(label: n => [2026 数二 7])[
设函数 $f(x,y)$ 在区域 $D={(x,y) bar.v 0<=x<=1,0<=y<=1}$ 上连续，且 $f(x,y)=f(y,x)$，则 $integral.double_D f(x,y) dif x dif y=$（　）.
#choices([$2lim_(n->infinity) sum_(i=1)^n sum_(j=n+1-i)^n f(i/n,j/n)1/n^2$],[$1/2 lim_(n->infinity) sum_(i=1)^n sum_(j=i)^n f(i/n,j/n)1/n^2$],[$2lim_(n->infinity) sum_(i=1)^(2n) sum_(j=1)^(2n+1-i) f(i/(2n),j/(2n))1/n^2$],[$1/2 lim_(n->infinity) sum_(i=1)^(2n) sum_(j=1)^i f(i/(2n),j/(2n))1/n^2$])
#ezexam.solution(show-number: false)[
D.
]
]
