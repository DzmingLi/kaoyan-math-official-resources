#import "../../template.typ": collection
#show: collection.with(title: "空间平面与直线分类汇编", subject: "空间平面与直线")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：空间平面与直线

#ezexam.question(label: n => [1987 数一 1（2）])[
由曲线 $y=ln x$ 与两直线 $y=e+1-x$ 及 $y=0$ 所围成的平面图形的面积是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1987 数一 1（3）])[
与两直线 $cases(x=1,y=-1+t,z=2+t)$ 及 $(x+1)/1=(y+2)/2=(z+1)/1$ 都平行且过原点的平面方程为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1988 数一 4])[
设函数 $f(x)$ 在区间 $[a,b]$ 上连续，且在 $(a,b)$ 内有 $f'(x)>0$，证明：在 $(a,b)$ 内存在唯一的 $xi$，使曲线 $y=f(x)$ 与两直线 $y=f(xi),x=a$ 所围平面图形面积 $S_1$ 是曲线 $y=f(x)$ 与两直线 $y=f(xi),x=b$ 所围平面图形面积 $S_2$ 的3倍.
]

#ezexam.question(label: n => [1990 数一 1（1）])[
过点 $M(1,2,-1)$ 且与直线 $cases(x=-t+2,y=3t-4,z=t-1)$ 垂直的平面方程是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1990 数三 1（3）、数四 1（3）])[
曲线 $y=x^2$ 与直线 $y=x+2$ 所围成的平面图形的面积为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1991 数一 1（3）、数二 1（3）])[
已知两条直线的方程是
$ l_1: (x-1)/1=(y-2)/0=(z-3)/(-1), quad l_2:(x+2)/2=(y-1)/1=z/1. $
则过 $l_1$ 且平行于 $l_2$ 的平面方程是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1993 数一 1（2）、数二 1（2）])[
由曲线 $cases(3x^2+2y^2=12,z=0)$ 绕 $y$ 轴旋转一周得到的旋转面在点 $(0,sqrt(3),sqrt(2))$ 处的指向外侧的单位法向量为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1993 数一 2（3）、数二 2（3）])[
设有直线 $l_1:(x-1)/1=(y-5)/(-2)=(z+8)/1$ 与 $l_2:cases(x-y=6,2y+z=3)$，则 $l_1$ 与 $l_2$ 的夹角为（　）.
#choices[$pi/6$][$pi/4$][$pi/3$][$pi/2$]
]

#ezexam.question(label: n => [1995 数一 2（1）、数二 2（1）])[
设有直线 $L:cases(x+3y+2z+1=0,2x-y-10z+3=0)$ 及平面 $pi:4x-2y+z-2=0$，则直线 $L$（　）.
#choices[平行于 $pi$][在 $pi$ 上][垂直于 $pi$][与 $pi$ 斜交]
]

#ezexam.question(label: n => [1996 数一 1（2）])[
设一平面经过原点及点 $(6,-3,2)$，且与平面 $4x-y+2z=8$ 垂直，则此平面方程为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2000 数二 10])[
设曲线 $y=a x^2$（$a>0,x>=0$）与 $y=1-x^2$ 交于点 $A$，过坐标原点 $O$ 和点 $A$ 的直线与曲线 $y=a x^2$ 围成一平面图形. 问 $a$ 为何值时，该图形绕 $x$ 轴旋转一周所得的旋转体体积最大？最大体积是多少？
]

#ezexam.question(label: n => [2001 数三 6])[
已知抛物线 $y=p x^2+q x$（其中 $p<0,q>0$）在第一象限内与直线 $x+y=5$ 相切，且此抛物线与 $x$ 轴所围成的平面图形的面积为 $S$.（1）问 $p$ 和 $q$ 为何值时，$S$ 达到最大值？（2）求出此最大值.
]

#ezexam.question(label: n => [2002 数三 6])[
设 $D_1$ 是由抛物线 $y=2x^2$ 和直线 $x=a,x=2$ 及 $y=0$ 所围成的平面区域；$D_2$ 是由抛物线 $y=2x^2$ 和直线 $y=0,x=a$ 所围成的平面区域，其中 $0<a<2$.

（1）试求 $D_1$ 绕 $x$ 轴旋转而成的旋转体体积 $V_1$；$D_2$ 绕 $y$ 轴旋转而成的旋转体体积 $V_2$；

（2）问当 $a$ 为何值时，$V_1+V_2$ 取得最大值？试求此最大值.
]

#ezexam.question(label: n => [2003 数一 10、数二 12])[
已知平面上三条不同直线的方程分别为
$ l_1:a x+2b y+3c=0, \
l_2:b x+2c y+3a=0, \
l_3:c x+2a y+3b=0. $
试证这三条直线交于一点的充分必要条件为 $a+b+c=0$.
]

#ezexam.question(label: n => [2006 数一 4])[
点 $(2,1,0)$ 到平面 $3x+4y+5z=0$ 的距离 $d=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2011 数三 12])[
曲线 $y=sqrt(x^2-1)$，直线 $x=2$ 及 $x$ 轴所围的平面图形绕 $x$ 轴旋转所成的旋转体的体积为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2012 数三 12])[
由曲线 $y=4/x$ 和直线 $y=x$ 及 $y=4x$ 在第一象限中围成的平面图形的面积为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2013 数二 16、数三 16])[
设 $D$ 是由曲线 $y=x^(1/3)$、直线 $x=a (a>0)$ 及 $x$ 轴所围成的平面图形，$V_x,V_y$ 分别是 $D$ 绕 $x$ 轴、$y$ 轴旋转一周所得旋转体的体积. 若 $V_y=10V_x$，求 $a$ 的值.
]

#ezexam.question(label: n => [2013 数二 21])[
设曲线 $L$ 的方程为 $y=1/4 x^2-1/2 ln x (1<=x<=e)$.

（Ⅰ）求 $L$ 的弧长；

（Ⅱ）设 $D$ 是由曲线 $L$、直线 $x=1,x=e$ 及 $x$ 轴所围平面图形，求 $D$ 的形心的横坐标.
]

#ezexam.question(label: n => [2015 数二 16])[
设 $A>0,D$ 是由曲线段 $y=A sin x$（$0<=x<=pi/2$）及直线 $y=0,x=pi/2$ 所围成的平面区域，$V_1,V_2$ 分别表示 $D$ 绕 $x$ 轴与绕 $y$ 轴旋转所成旋转体的体积. 若 $V_1=V_2$，求 $A$ 的值.
]
