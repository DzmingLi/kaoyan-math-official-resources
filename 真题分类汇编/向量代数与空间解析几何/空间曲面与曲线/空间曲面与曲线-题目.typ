#import "../../template.typ": collection
#show: collection.with(title: "空间曲面与曲线分类汇编", subject: "空间曲面与曲线")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：空间曲面与曲线

#ezexam.question(label: n => [1989 数一 2（2）])[
已知曲面 $z=4-x^2-y^2$ 上点 $P$ 处的切平面平行于平面 $2x+2y+z-1=0$，则点 $P$ 的坐标是（　）.
#choices([$(1,-1,2)$],[$(-1,1,2)$],[$(1,1,2)$],[$(-1,-1,2)$])
]

#ezexam.question(label: n => [1992 数一 7])[
在变力 $bold(F)=y z bold(i)+z x bold(j)+x y bold(k)$ 的作用下，质点由原点沿直线运动到椭球面 $x^2/a^2+y^2/b^2+z^2/c^2=1$ 第一卦限的点 $M(xi,eta,zeta)$，问当 $xi,eta,zeta$ 取何值时，力 $bold(F)$ 所作的功 $W$ 最大？并求出 $W$ 的最大值.
]

#ezexam.question(label: n => [1994 数一 1（2）、数二 1（2）])[
曲面 $z-e^z+2x y=3$ 在点 $(1,2,0)$ 处的切平面方程为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1994 数一 7、数二 7])[
已知点 $A$ 与 $B$ 的直角坐标分别为 $(1,0,0)$ 和 $(0,1,1)$，线段 $A B$ 绕 $z$ 轴旋转一周所成的旋转曲面为 $S$. 求由 $S$ 及两平面 $z=0$、$z=1$ 所围成的立体体积.
]

#ezexam.question(label: n => [1995 数二 3（2）])[
求曲面 $z=x^2/2+y^2$ 平行于平面 $2x+2y-z=0$ 的切平面方程.
]

#ezexam.question(label: n => [1997 数一 4（1）])[
设直线 $l:cases(x+y+b=0,x+a y-z-3=0)$ 在平面 $pi$ 上，而平面 $pi$ 与曲面 $z=x^2+y^2$ 相切于点 $(1,-2,5)$. 求 $a,b$ 之值.
]

#ezexam.question(label: n => [1998 数一 3])[
求直线 $l:frac(x-1,1)=y/1=frac(z-1,-1)$ 在平面 $pi:x-y+2z-1=0$ 上的投影直线 $l_0$ 的方程，并求 $l_0$ 绕 $y$ 轴旋转一周所成曲面的方程.
]

#ezexam.question(label: n => [2001 数一 2（2）])[
设函数 $f(x,y)$ 在点 $(0,0)$ 附近有定义，且 $f'_x (0,0)=3$，$f'_y (0,0)=1$，则（　）.
#choices[$dif z|_((0,0))=3dif x+dif y$.][曲面 $z=f(x,y)$ 在点 $(0,0,f(0,0))$ 的法向量为 $[3,1,1]$.][曲线 $cases(z=f(x,y),y=0)$ 在点 $(0,0,f(0,0))$ 的切向量为 $[1,0,3]$.][曲线 $cases(z=f(x,y),y=0)$ 在点 $(0,0,f(0,0))$ 的切向量为 $[3,0,1]$.]
]

#ezexam.question(label: n => [2003 数一 1（2）])[
曲面 $z=x^2+y^2$ 与平面 $2x+4y-z=0$ 平行的切平面的方程是#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2003 数二 9])[
有一平底容器，其内侧壁是由曲线 $x=phi(y) (y>=0)$ 绕 $y$ 轴旋转而成的旋转曲面（如图），容器的底面圆的半径为2 m. 根据设计要求，当以3 m³/min的速率向容器内注入液体时，液面的面积将以 $pi$ m²/min的速率均匀扩大（假设注入液体前，容器内无液体）.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 set-style(stroke:.7pt)
 line((-2.4,0),(2.7,0),mark:(end:">"));line((0,-.4),(0,3.7),mark:(end:">"))
 content((2.7,0),$x$,anchor:"north");content((0,3.7),$y$,anchor:"east");content((0,0),$O$,anchor:"north-west")
 for y in (0,1.5,3) {
  let r=calc.exp(y*.23)
  line(..range(0,61).map(i=>{let a=i*calc.pi/60;(r*calc.cos(a),y+.25*r*calc.sin(a))}),stroke:(dash:if y < 3 {"dashed"} else {"solid"}))
  line(..range(0,61).map(i=>{let a=calc.pi+i*calc.pi/60;(r*calc.cos(a),y+.25*r*calc.sin(a))}))
 }
 for s in (-1,1) {line(..range(0,61).map(i=>{let y=i/20;(s*calc.exp(y*.23),y)}))}
 line((0,1.5),(calc.exp(.345),1.5),stroke:(dash:"dashed"))
 content((0,1.5),$y$,anchor:"east");content((1.6,1.5),$x=phi(y)$,anchor:"west")
 content((-1,0),$-2$,anchor:"north-east");content((1,0),$2$,anchor:"north-west")
})
（1）根据 $t$ 时刻液面的面积，写出 $t$ 与 $phi(y)$ 之间的关系式；

（2）求曲线 $x=phi(y)$ 的方程.

（注：m表示长度单位米，min表示时间单位分.）
]

#ezexam.question(label: n => [2009 数一 17])[
椭球面 $S_1$ 是椭圆 $x^2/4+y^2/3=1$ 绕 $x$ 轴旋转而成，圆锥面 $S_2$ 是由过点 $(4,0)$ 且与椭圆 $x^2/4+y^2/3=1$ 相切的直线绕 $x$ 轴旋转而成.

（Ⅰ）求 $S_1$ 及 $S_2$ 的方程；

（Ⅱ）求 $S_1$ 与 $S_2$ 之间的立体体积.
]

#ezexam.question(label: n => [2013 数一 2])[
曲面 $x^2+cos(x y)+y z+x=0$ 在点 $(0,1,-1)$ 处的切平面方程为
#choices([$x-y+z=-2$.],[$x+y+z=0$.],[$x-2y+z=-3$.],[$x-y-z=0$.])
]

#ezexam.question(label: n => [2014 数一 9])[
曲面 $z=x^2(1-sin y)+y^2(1-sin x)$ 在点 $(1,0,1)$ 处的切平面方程为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2017 数一 19])[
设薄片型物体 $S$ 是圆锥面 $z=sqrt(x^2+y^2)$ 被柱面 $z^2=2x$ 割下的有限部分，其上任一点的密度为 $mu(x,y,z)=9sqrt(x^2+y^2+z^2)$. 记圆锥面与柱面的交线为 $C$.

（Ⅰ）求 $C$ 在 $x O y$ 平面上的投影曲线的方程；

（Ⅱ）求 $S$ 的质量 $M$.
]

#ezexam.question(label: n => [2018 数一 2])[
过点 $(1,0,0)$、$(0,1,0)$，且与曲面 $z=x^2+y^2$ 相切的平面为（　）.
#choices([$z=0$ 与 $x+y-z=1$], [$z=0$ 与 $2x+2y-z=2$], [$x=y$ 与 $x+y-z=1$], [$x=y$ 与 $2x+2y-z=2$])
]

#ezexam.question(label: n => [2019 数一 19])[
设 $Omega$ 是由锥面 $x^2+(y-z)^2=(1-z)^2$（$0<=z<=1$）与平面 $z=0$ 围成的锥体，求 $Omega$ 的形心坐标.
]

#ezexam.question(label: n => [2021 数二 19])[
设函数 $f(x)$ 满足 $integral f(x)/sqrt(x)dif x=x^2/6-x+C$，$L$ 为曲线 $y=f(x)$（$4<=x<=9$）. 记 $L$ 的长度为 $s$，$L$ 绕 $x$ 轴旋转所成旋转曲面的面积为 $A$，求 $s,A$.
]

#ezexam.question(label: n => [2023 数一 12])[
曲面 $z=x+2y+ln(1+x^2+y^2)$ 在点 $(0,0,0)$ 处的切平面方程为#fillin[].
]

#ezexam.question(label: n => [2024 数一 18])[
已知函数 $f(x,y)=x^3+y^3-(x+y)^2+3$，设 $T$ 是曲面 $z=f(x,y)$ 在点 $(1,1)$ 处的切平面，$D$ 为 $T$ 与坐标平面所围有界区域在 $x O y$ 平面上的投影.

（1）求 $T$ 的方程；

（2）求 $f(x,y)$ 在 $D$ 上的最大值和最小值.
]
