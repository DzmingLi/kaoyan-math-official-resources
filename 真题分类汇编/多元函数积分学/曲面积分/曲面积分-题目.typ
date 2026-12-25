#import "../../template.typ": collection
#show: collection.with(title: "曲面积分分类汇编", subject: "曲面积分")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：曲面积分

#ezexam.question(label: n => [1987 数一 6])[
计算曲面积分
$ I=integral.double_Sigma x(8y+1)dif y dif z+2(1-y^2)dif z dif x-4y z dif x dif y, $
其中 $Sigma$ 是由曲线 $cases(z=sqrt(y-1),x=0) (1<=y<=3)$ 绕 $y$ 轴旋转一周而成的曲面，其法向量与 $y$ 轴正向的夹角大于 $pi/2$.
]

#ezexam.question(label: n => [1988 数一 6])[
设 $Sigma$ 为曲面 $x^2+y^2+z^2=1$ 的外侧，计算曲面积分
$ I=integral.surf_Sigma x^3 dif y dif z+y^3 dif z dif x+z^3 dif x dif y. $
]

#ezexam.question(label: n => [1989 数一 9])[
设半径为 $R$ 的球面 $Sigma$ 的球心在定球面 $x^2+y^2+z^2=a^2 (a>0)$ 上，问当 $R$ 为何值时，球面 $Sigma$ 在定球面内部的那部分的面积最大？
]

#ezexam.question(label: n => [1990 数一 5])[
求曲面积分
$ I=integral.double_S y z dif z dif x+2dif x dif y $
其中 $S$ 是球面 $x^2+y^2+z^2=4$ 外侧在 $z>=0$ 的部分.
]

#ezexam.question(label: n => [1992 数一 5])[
计算曲面积分 $integral.double_Sigma(x^3+a z^2)dif y dif z+(y^3+a x^2)dif z dif x+(z^3+a y^2)dif x dif y$，其中 $Sigma$ 为上半球面 $z=sqrt(a^2-x^2-y^2)$ 的上侧.
]

#ezexam.question(label: n => [1993 数一 4、数二 4（2）])[
计算 $integral.double_Sigma 2x z dif y dif z+y z dif z dif x-z^2 dif x dif y$，其中 $Sigma$ 是由曲面 $z=sqrt(x^2+y^2)$ 与 $z=sqrt(2-x^2-y^2)$ 所围立体的表面外侧.
]

#ezexam.question(label: n => [1994 数一 4、数二 4（2）])[
计算曲面积分 $integral.double_S (x dif y dif z+z^2 dif x dif y)/(x^2+y^2+z^2)$，其中 $S$ 为柱面 $x^2+y^2=R^2$ 及平面 $z=R$、$z=-R$（$R>0$）所围成的封闭曲面的外侧.
]

#ezexam.question(label: n => [1995 数一 4（1）、数二 4（1）])[
计算曲面积分 $integral.double_Sigma z dif S$，其中 $Sigma$ 为锥面 $z=sqrt(x^2+y^2)$ 在柱体 $x^2+y^2<=2x$ 内的部分.
]

#ezexam.question(label: n => [1996 数一 4（1）])[
计算曲面积分 $integral.double_S (2x+z)dif y dif z+z dif x dif y$，其中 $S$ 为有向曲面 $z=x^2+y^2$（$0<=z<=1$），其法向量与 $z$ 轴正向的夹角为锐角.
]

#ezexam.question(label: n => [1998 数一 6])[
计算曲面积分
$ integral.double_Sigma frac(a x dif y dif z+(z+a)^2 dif x dif y,sqrt(x^2+y^2+z^2)), $
其中 $Sigma$ 是下半球面 $z=-sqrt(a^2-x^2-y^2)$ 的上侧，$a>0$.
]

#ezexam.question(label: n => [2004 数一 17])[
计算曲面积分
$ I=integral.double_Sigma 2x^3 dif y dif z+2y^3 dif z dif x+3(z^2-1) dif x dif y, $
其中 $Sigma$ 是曲面 $z=1-x^2-y^2 (z>=0)$ 的上侧.
]

#ezexam.question(label: n => [2005 数一 4])[
设 $Omega$ 是由锥面 $z=sqrt(x^2+y^2)$ 与半球面 $z=sqrt(R^2-x^2-y^2)$ 围成的空间区域，$Sigma$ 是 $Omega$ 的整个边界的外侧，则 $integral.double_Sigma x dif y dif z+y dif z dif x+z dif x dif y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2006 数一 3])[
设 $Sigma$ 是锥面 $z=sqrt(x^2+y^2) (0<=z<=1)$ 的下侧，则 $integral.double_Sigma x dif y dif z+2y dif z dif x+3(z-1)dif x dif y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2007 数一 14])[
设曲面 $Sigma:|x|+|y|+|z|=1$，则 $integral.surf_Sigma(x+|y|)dif S=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2007 数一 18])[
计算曲面积分
$ I=integral.double_Sigma x z dif y dif z+2z y dif z dif x+3x y dif x dif y, $
其中 $Sigma$ 为曲面 $z=1-x^2-y^2/4 (0<=z<=1)$ 的上侧.
]

#ezexam.question(label: n => [2008 数一 12])[
设曲面 $Sigma$ 是 $z=sqrt(4-x^2-y^2)$ 的上侧，则 $integral.double_Sigma x y dif y dif z+x dif z dif x+x^2 dif x dif y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2009 数一 19])[
计算曲面积分 $I=integral.surf_Sigma (x dif y dif z+y dif z dif x+z dif x dif y)/(x^2+y^2+z^2)^(3/2)$，其中 $Sigma$ 是曲面 $2x^2+2y^2+z^2=4$ 的外侧.
]

#ezexam.question(label: n => [2010 数一 19])[
设 $P$ 为椭球面 $S:x^2+y^2+z^2-y z=1$ 上的动点，若 $S$ 在点 $P$ 处的切平面与 $x O y$ 面垂直，求点 $P$ 的轨迹 $C$，并计算曲面积分 $I=integral.double_Sigma ((x+sqrt(3))|y-2z|)/(sqrt(4+y^2+z^2-4y z))dif S$，其中 $Sigma$ 是椭球面 $S$ 位于曲线 $C$ 上方的部分.
]

#ezexam.question(label: n => [2012 数一 12])[
设 $Sigma={(x,y,z)|x+y+z=1,x>=0,y>=0,z>=0}$，则 $integral.double_Sigma y^2 dif S=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2013 数一 19])[
设直线 $L$ 过点 $A(1,0,0)$ 和 $B(0,1,1)$，将 $L$ 绕 $z$ 轴旋转一周得到曲面 $Sigma$，由 $Sigma$ 与平面 $z=0,z=2$ 所围成的立体为 $Omega$. 求：

（Ⅰ）曲面 $Sigma$ 的方程；

（Ⅱ）立体 $Omega$ 的形心坐标.
]

#ezexam.question(label: n => [2014 数一 18])[
设 $Sigma$ 为曲面 $z=x^2+y^2 (z<=1)$ 的上侧，计算曲面积分
$ I=integral.double_Sigma(x-1)^3 dif y dif z+(y-1)^3 dif z dif x+(z-1)dif x dif y. $
]

#ezexam.question(label: n => [2016 数一 18])[
设有界区域 $Omega$ 由平面 $2x+y+2z=2$ 与三个坐标平面围成，$Sigma$ 为 $Omega$ 整个表面的外侧，计算曲面积分
$ I=integral.double_Sigma (x^2+1)dif y dif z-2y dif z dif x+3z dif x dif y. $
]

#ezexam.question(label: n => [2018 数一 17])[
设 $Sigma$ 是曲面 $x=sqrt(1-3y^2-3z^2)$ 的前侧，计算曲面积分
$ I=integral.double_Sigma x dif y dif z+(y^3+2) dif z dif x+z^3 dif x dif y. $
]

#ezexam.question(label: n => [2019 数一 12])[
设 $Sigma$ 为曲面 $x^2+y^2+4z^2=4$（$z>=0$）的上侧，则 $integral.double_Sigma sqrt(4-x^2-4z^2)dif x dif y=$#fillin[].
]

#ezexam.question(label: n => [2020 数一 18])[
设 $Sigma$ 为曲面 $z=sqrt(x^2+y^2)$（$1<=x^2+y^2<=4$）的下侧，$f(x)$ 是连续函数，计算
$ I=integral.double_Sigma [x f(x y)+2x-y]dif y dif z+[y f(x y)+2y+x]dif z dif x+[z f(x y)+z]dif x dif y. $
]

#ezexam.question(label: n => [2021 数一 14])[
设 $Sigma$ 为空间区域 ${(x,y,z) | x^2+4y^2<=4,0<=z<=2}$ 表面的外侧，则曲面积分 $integral.double_Sigma x^2 dif y dif z+y^2 dif z dif x+z dif x dif y=$#fillin[].
]

#ezexam.question(label: n => [2022 数一 19])[
已知 $Sigma$ 为曲面 $4x^2+y^2+z^2=1$（$x>=0,y>=0,z>=0$）的上侧，$L$ 为 $Sigma$ 的边界曲线，其正向与 $Sigma$ 的正法向量满足右手法则，计算曲线积分 $I=integral_L (y z^2-cos z)dif x+2x z^2 dif y+(2x y z+x sin z)dif z$.
]

#ezexam.question(label: n => [2023 数一 19])[
设空间有界区域 $Omega$ 由柱面 $x^2+y^2=1$ 与平面 $z=0$ 和 $x+z=1$ 围成，$Sigma$ 为 $Omega$ 边界面的外侧，计算曲面积分 $I=integral.surf_Sigma 2x z dif y dif z+x z cos y dif z dif x+3y z sin x dif x dif y$.
]

#ezexam.question(label: n => [2025 数一 20])[
设 $Sigma$ 是由直线 $cases(x=0,y=0)$ 绕直线 $cases(x=t,y=t,z=t)$（$t$ 为参数）旋转一周得到的曲面，$Sigma_1$ 是 $Sigma$ 介于平面 $x+y+z=0$ 与 $x+y+z=1$ 之间部分的外侧. 计算曲面积分 $I=integral.double_(Sigma_1) x dif y dif z+(y+1) dif z dif x+(z+2) dif x dif y$.
]
