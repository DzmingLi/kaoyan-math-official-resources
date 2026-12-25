#import "../../template.typ": collection
#show: collection.with(title: "多维随机变量及其分布分类汇编", subject: "多维随机变量及其分布")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：多维随机变量及其分布

#ezexam.question(label: n => [1990 数三 10])[
一电子仪器由两个部件构成，以 $X$ 和 $Y$ 分别表示两个部件的寿命（单位：千小时），已知 $X$ 和 $Y$ 的联合分布函数为：
$ F(x,y)=cases(1-e^(-0.5x)-e^(-0.5y)+e^(-0.5(x+y)) & (x>=0,y>=0),0 & "其他"). $
（1）问 $X$ 和 $Y$ 是否独立？

（2）求两个部件的寿命都超过100小时的概率 $alpha$.
]

#ezexam.question(label: n => [1991 数一 11])[
设二维随机变量 $(X,Y)$ 的概率密度为
$ f(x,y)=cases(2e^(-(x+2y))& x>0 comma y>0, 0& "其它"). $
求随机变量 $Z=X+2Y$ 的分布函数.
]

#ezexam.question(label: n => [1992 数三 十四])[
设二维随机变量 $(X,Y)$ 的概率密度为
$ f(x,y)=cases(e^(-y) & 0<x<y,0 & "其他"). $
（1）求随机变量 $X$ 的密度 $f_X(x)$；

（2）求概率 $P{X+Y<=1}$.
]

#ezexam.question(label: n => [1995 数四 12])[
已知随机变量 $X,Y$ 的联合概率密度为 $phi(x,y)=cases(4x y & quad 0<=x<=1 quad 0<=y<=1,0 & quad "其他")$，求 $X,Y$ 的联合分布函数 $F(x,y)$.
]

#ezexam.question(label: n => [1998 数一 1（5）])[
设平面区域 $D$ 由曲线 $y=1/x$ 及直线 $y=0,x=1,x=e^2$ 所围成，二维随机变量 $(X,Y)$ 在区域 $D$ 上服从均匀分布，则 $(X,Y)$ 关于 $X$ 的边缘概率密度在 $x=2$ 处的值为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [1999 数一 12])[
设随机变量 $X$ 与 $Y$ 相互独立，下表列出了二维随机变量 $(X,Y)$ 联合分布律及关于 $X$ 和关于 $Y$ 的边缘分布律中的部分数值，试将其余数值填入表中的空白处.
#table(columns:5, [$X slash Y$], [$y_1$], [$y_2$], [$y_3$], [$P{X=x_i}=p_(i dot)$], [$x_1$], [], [$frac(1,8)$], [], [], [$x_2$], [$frac(1,8)$], [], [], [], [$P{Y=y_j}=p_(dot j)$], [$frac(1,6)$], [], [], [1])
]

#ezexam.question(label: n => [1999 数四 11])[
设二维随机变量 $(X,Y)$ 在矩形 $G={(x,y)|0<=x<=2,0<=y<=1}$ 上服从均匀分布，试求边长为 $X$ 和 $Y$ 的矩形面积 $S$ 的概率密度 $f(s)$.
]

#ezexam.question(label: n => [1999 数四 12])[
已知随机变量 $X_1$ 和 $X_2$ 的概率分布
$ X_1 tilde mat(-1,0,1;frac(1,4),frac(1,2),frac(1,4)),quad X_2 tilde mat(0,1;frac(1,2),frac(1,2)), $
而且 $P{X_1 X_2=0}=1$.

（1）求 $X_1$ 和 $X_2$ 的联合分布；

（2）问 $X_1$ 和 $X_2$ 是否独立？为什么？
]

#ezexam.question(label: n => [2001 数一 11])[
设某班车起点站上客人数 $X$ 服从参数为 $lambda (lambda>0)$ 的泊松分布，每位乘客在中途下车的概率为 $p (0<p<1)$，且中途下车与否相互独立. 以 $Y$ 表示在中途下车的人数，求：

（1）在发车时有 $n$ 个乘客的条件下，中途有 $m$ 人下车的概率；

（2）二维随机变量 $(X,Y)$ 的概率分布.
]

#ezexam.question(label: n => [2001 数三 12])[
设随机变量 $X$ 和 $Y$ 的联合分布是正方形 $G={(x,y):1<=x<=3,1<=y<=3}$ 上的均匀分布，试求随机变量 $U=|X-Y|$ 的概率密度 $p(u)$.
]

#ezexam.question(label: n => [2003 数一 1（5）])[
设二维随机变量 $(X,Y)$ 的概率密度为
$ f(x,y)=cases(6x & 0<=x<=y<=1,0 & #text[其他]), $
则 $P{X+Y<=1}=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2003 数四 2（6）])[
设随机变量 $X$ 和 $Y$ 都服从正态分布，且它们不相关，则（　）.
#choices[$X$ 与 $Y$ 一定独立.][$(X,Y)$ 服从二维正态分布.][$X$ 与 $Y$ 未必独立.][$X+Y$ 服从一维正态分布.]
]

#ezexam.question(label: n => [2004 数四 23])[
设随机变量 $X$ 在区间 $(0,1)$ 内服从均匀分布，在 $X=x (0<x<1)$ 的条件下，随机变量 $Y$ 在区间 $(0,x)$ 内服从均匀分布，求：

（Ⅰ）随机变量 $X$ 和 $Y$ 的联合概率密度；

（Ⅱ）$Y$ 的概率密度；

（Ⅲ）概率 $P{X+Y>1}$.
]

#ezexam.question(label: n => [2005 数一 13])[
设二维随机变量 $(X,Y)$ 的概率分布为
#table(columns:3,[$X \ Y$],[0],[1],[0],[0.4],[$a$],[1],[$b$],[0.1])
已知随机事件 $\{X=0\}$ 与 $\{X+Y=1\}$ 相互独立，则
#choices([$a=0.2,b=0.3$.],[$a=0.4,b=0.1$.],[$a=0.3,b=0.2$.],[$a=0.1,b=0.4$.])
]

#ezexam.question(label: n => [2005 数一 22])[
设二维随机变量 $(X,Y)$ 的概率密度为
$ f(x,y)=cases(1 & 0<x<1,0<y<2x,0 & #text[其他]). $
求：（Ⅰ）$(X,Y)$ 的边缘概率密度 $f_X(x),f_Y(y)$；

（Ⅱ）$Z=2X-Y$ 的概率密度 $f_Z(z)$.
]

#ezexam.question(label: n => [2005 数三 6])[
设二维随机变量 $(X,Y)$ 的概率分布为
#table(columns:3,[$X$ / $Y$],[0],[1],[0],[0.4],[$a$],[1],[$b$],[0.1])
若随机事件 $\{X=0\}$ 与 $\{X+Y=1\}$ 相互独立，则 $a=$#fillin(len: 4em)[]，$b=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2005 数三 22、数四 22])[
设二维随机变量 $(X,Y)$ 的概率密度为
$ f(x,y)=cases(1 & 0<x<1,0<y<2x,0 & #text[其他]). $
求：（Ⅰ）$(X,Y)$ 的边缘概率密度 $f_X(x),f_Y(y)$；

（Ⅱ）$Z=2X-Y$ 的概率密度 $f_Z(z)$；

（Ⅲ）$P{Y<=1/2 | X<=1/2}$.
]

#ezexam.question(label: n => [2005 数四 13])[
设二维随机变量 $(X,Y)$ 的概率分布为
#table(columns:3,[$X$ / $Y$],[0],[1],[0],[0.4],[$a$],[1],[$b$],[0.1])
若随机事件 $\{X=0\}$ 与 $\{X+Y=1\}$ 相互独立，则
#choices([$a=0.2,b=0.3$.],[$a=0.1,b=0.4$.],[$a=0.3,b=0.2$.],[$a=0.4,b=0.1$.])
]

#ezexam.question(label: n => [2006 数一 22])[
设随机变量 $X$ 的概率密度为
$ f_X(x)=cases(1/2 & -1<x<0,1/4 & 0<=x<2,0 & #text[其他]), $
令 $Y=X^2$，$F(x,y)$ 为二维随机变量 $(X,Y)$ 的分布函数. 求：

（Ⅰ）$Y$ 的概率密度 $f_Y(y)$；

（Ⅱ）$F(-1/2,4)$.
]

#ezexam.question(label: n => [2007 数一 10、数三 10、数四 10])[
设随机变量 $(X,Y)$ 服从二维正态分布，且 $X$ 与 $Y$ 不相关，$f_X(x),f_Y(y)$ 分别表示 $X,Y$ 的概率密度，则在 $Y=y$ 的条件下，$X$ 的条件概率密度 $f_(X|Y)(x|y)$ 为
#choices([$f_X(x)$.],[$f_Y(y)$.],[$f_X(x)f_Y(y)$.],[$f_X(x)/f_Y(y)$.])
]

#ezexam.question(label: n => [2007 数一 23、数三 23、数四 23])[
设二维随机变量 $(X,Y)$ 的概率密度为
$ f(x,y)=cases(2-x-y & 0<x<1 quad 0<y<1,0 & "其他"). $
（Ⅰ）求 $P{X>2Y}$；

（Ⅱ）求 $Z=X+Y$ 的概率密度 $f_Z(z)$.
]

#ezexam.question(label: n => [2009 数一 22、数三 23])[
袋中有1个红球、2个黑球与3个白球. 现有放回地从袋中取两次，每次取一个球，以 $X,Y,Z$ 分别表示两次取球所取得的红球、黑球与白球的个数.

（Ⅰ）求 $P{X=1|Z=0}$；

（Ⅱ）求二维随机变量 $(X,Y)$ 的概率分布.
]

#ezexam.question(label: n => [2009 数三 22])[
设二维随机变量 $(X,Y)$ 的概率密度为 $f(x,y)=cases(e^(-x) quad 0<y<x,0 quad "其他")$.

（Ⅰ）求条件概率密度 $f_(Y|X)(y|x)$；

（Ⅱ）求条件概率 $P{X<=1|Y<=1}$.
]

#ezexam.question(label: n => [2010 数一 22、数三 22])[
设二维随机变量 $(X,Y)$ 的概率密度为 $f(x,y)=A e^(-2x^2+2x y-y^2),-infinity<x<+infinity,-infinity<y<+infinity$，求常数 $A$ 及条件概率密度 $f_(Y|X)(y|x)$.
]

#ezexam.question(label: n => [2011 数三 23])[
设二维随机变量 $(X,Y)$ 服从区域 $G$ 上的均匀分布，其中 $G$ 是由 $x-y=0,x+y=2$ 与 $y=0$ 所围成的三角形区域.
（Ⅰ）求 $X$ 的概率密度 $f_X(x)$；
（Ⅱ）求条件概率密度 $f_(X|Y)(x|y)$.
]

#ezexam.question(label: n => [2013 数三 22])[
设 $(X,Y)$ 是二维随机变量，$X$ 的边缘概率密度为 $f_X(x)=cases(3x^2 & 0<x<1,0 & "其他")$，在给定 $X=x (0<x<1)$ 的条件下 $Y$ 的条件概率密度为
$ f_(Y bar X)(y bar x)=cases((3y^2)/x^3 & 0<y<x,0 & "其他"). $
（Ⅰ）求 $(X,Y)$ 的概率密度 $f(x,y)$；

（Ⅱ）求 $Y$ 的边缘概率密度 $f_Y(y)$；

（Ⅲ）求 $P{X>2Y}$.
]

#ezexam.question(label: n => [2015 数一 14、数三 14])[
设二维随机变量 $(X,Y)$ 服从正态分布 $N(1,0;1,1;0)$，则 $P{X Y-Y<0}=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2016 数一 22、数三 22])[
设二维随机变量 $(X,Y)$ 在区域 $D={(x,y)|0<x<1,x^2<y<sqrt(x)}$ 上服从均匀分布，令 $U=cases(1 & X<=Y,0 & X>Y)$.

（Ⅰ）写出 $(X,Y)$ 的概率密度；

（Ⅱ）问 $U$ 与 $X$ 是否相互独立？并说明理由；

（Ⅲ）求 $Z=U+X$ 的分布函数 $F(z)$.
]

#ezexam.question(label: n => [2020 数一 22])[
设随机变量 $X_1,X_2,X_3$ 相互独立，其中 $X_1$ 与 $X_2$ 均服从标准正态分布，$X_3$ 的概率分布为 $P{X_3=0}=P{X_3=1}=1/2$. $Y=X_3 X_1+(1-X_3)X_2$.

（1）求二维随机变量 $(X_1,Y)$ 的分布函数，结果用标准正态分布函数 $Phi(x)$ 表示；

（2）证明随机变量 $Y$ 服从标准正态分布.
]

#ezexam.question(label: n => [2020 数三 8])[
设随机变量 $(X,Y)$ 服从二维正态分布 $N(0,0;1,4;-1/2)$，则下列随机变量中服从标准正态分布且与 $X$ 独立的是（　）.
#choices([$sqrt(5)/5(X+Y)$.],[$sqrt(5)/5(X-Y)$.],[$sqrt(3)/3(X+Y)$.],[$sqrt(3)/3(X-Y)$.])
]

#ezexam.question(label: n => [2025 数一 8])[
设二维随机变量 $(X,Y)$ 服从正态分布 $N(0,0;1,1;rho)$，其中 $rho in (-1,1)$. 若 $a,b$ 为满足 $a^2+b^2=1$ 的任意实数，则 $D(a X+b Y)$ 的最大值为（　）.
#choices([$1$.],[$2$.],[$1+abs(rho)$.],[$1+rho^2$.])
]
