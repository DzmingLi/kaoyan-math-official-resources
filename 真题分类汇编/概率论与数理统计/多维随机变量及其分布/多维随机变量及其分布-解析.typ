#import "../../template.typ": collection
#show: collection.with(title: "多维随机变量及其分布分类汇编", subject: "多维随机变量及其分布")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：多维随机变量及其分布

#ezexam.question(label: n => [1990 数三 10])[
一电子仪器由两个部件构成，以 $X$ 和 $Y$ 分别表示两个部件的寿命（单位：千小时），已知 $X$ 和 $Y$ 的联合分布函数为：
$ F(x,y)=cases(1-e^(-0.5x)-e^(-0.5y)+e^(-0.5(x+y)) & (x>=0,y>=0),0 & "其他"). $
（1）问 $X$ 和 $Y$ 是否独立？

（2）求两个部件的寿命都超过100小时的概率 $alpha$.
#ezexam.solution(show-number: false)[
解法一：（1）边缘分布函数分别为
$ F_X(x)=cases(1-e^(-0.5x) & x>=0,0 & x<0), quad F_Y(y)=cases(1-e^(-0.5y) & y>=0,0 & y<0). $
因 $F(x,y)=F_X(x)F_Y(y)$，所以 $X,Y$ 独立.
（2）$100$ 小时为 $0.1$ 千小时，故
$ P{X>0.1,Y>0.1}=[1-F_X(0.1)][1-F_Y(0.1)]=e^(-0.05)e^(-0.05)=e^(-0.1). $
解法二：（1）联合密度为
$ f(x,y)=cases(0.25e^(-0.5(x+y)) & x>=0 quad y>=0,0 & "其他"). $
积分得
$ f_X(x)=cases(0.5e^(-0.5x) & x>=0,0 & x<0), quad f_Y(y)=cases(0.5e^(-0.5y) & y>=0,0 & y<0). $
因为 $f(x,y)=f_X(x)f_Y(y)$，所以独立.
（2）所求概率为
$ integral_(0.1)^(+infinity)dif x integral_(0.1)^(+infinity)0.25e^(-0.5(x+y))dif y=e^(-0.1). $
]
]

#ezexam.question(label: n => [1991 数一 11])[
设二维随机变量 $(X,Y)$ 的概率密度为
$ f(x,y)=cases(2e^(-(x+2y))& x>0 comma y>0, 0& "其它"). $
求随机变量 $Z=X+2Y$ 的分布函数.
#ezexam.solution(show-number: false)[
当 $z<=0$ 时，$F_Z(z)=0$. 当 $z>0$ 时，
$ F_Z(z)=P(X+2Y<=z)=integral_0^z dif x integral_0^((z-x)/2)2e^(-(x+2y))dif y
=integral_0^z(e^(-x)-e^(-z))dif x=1-e^(-z)-z e^(-z). $
因此
$ F_Z(z)=cases(0& z<=0,1-e^(-z)-z e^(-z)& z>0). $
]
]

#ezexam.question(label: n => [1992 数三 十四])[
设二维随机变量 $(X,Y)$ 的概率密度为
$ f(x,y)=cases(e^(-y) & 0<x<y,0 & "其他"). $
（1）求随机变量 $X$ 的密度 $f_X(x)$；

（2）求概率 $P{X+Y<=1}$.
#ezexam.solution(show-number: false)[
分析：用边缘密度公式求 $f_X(x)$，对 $y$ 积分应注意 $y>x$. 求概率的关键是根据密度的非零区域与 $x+y<=1$ 正确确定积分区域.
（1）$x>0$ 时，$f_X(x)=integral_x^(+infinity)e^(-y)dif y=e^(-x)$；$x<=0$ 时为零. 故
$ f_X(x)=cases(e^(-x) & x>0,0 & x<=0). $
（2）
#align(center)[#image("assets/1992-数三-1992-数学三-联合密度积分区域.svg",width:40%)]
$ P{X+Y<=1}&=integral_0^(1/2)dif x integral_x^(1-x)e^(-y)dif y \
&=-integral_0^(1/2)[e^(-(1-x))-e^(-x)]dif x=1+e^(-1)-2e^(-1/2). $
]
]

#ezexam.question(label: n => [1995 数四 12])[
已知随机变量 $X,Y$ 的联合概率密度为 $phi(x,y)=cases(4x y & quad 0<=x<=1 quad 0<=y<=1,0 & quad "其他")$，求 $X,Y$ 的联合分布函数 $F(x,y)$.
#ezexam.solution(show-number: false)[
在单位正方形内，$F(x,y)=integral_0^x dif u integral_0^y 4u v dif v=x^2 y^2$. 其余情况按积分上界截断，得
$ F(x,y)=cases(0 & quad x<0 "或" y<0,x^2 y^2 & quad 0<=x<=1 quad 0<=y<=1,x^2 & quad 0<=x<=1 quad y>1,y^2 & quad x>1 quad 0<=y<=1,1 & quad x>1 quad y>1). $
]
]

#ezexam.question(label: n => [1998 数一 1（5）])[
设平面区域 $D$ 由曲线 $y=1/x$ 及直线 $y=0,x=1,x=e^2$ 所围成，二维随机变量 $(X,Y)$ 在区域 $D$ 上服从均匀分布，则 $(X,Y)$ 关于 $X$ 的边缘概率密度在 $x=2$ 处的值为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/4$.
]
]

#ezexam.question(label: n => [1999 数一 12])[
设随机变量 $X$ 与 $Y$ 相互独立，下表列出了二维随机变量 $(X,Y)$ 联合分布律及关于 $X$ 和关于 $Y$ 的边缘分布律中的部分数值，试将其余数值填入表中的空白处.
#table(columns:5, [$X slash Y$], [$y_1$], [$y_2$], [$y_3$], [$P{X=x_i}=p_(i dot)$], [$x_1$], [], [$frac(1,8)$], [], [], [$x_2$], [$frac(1,8)$], [], [], [], [$P{Y=y_j}=p_(dot j)$], [$frac(1,6)$], [], [], [1])
#ezexam.solution(show-number: false)[
#table(columns:5, [$X slash Y$], [$y_1$], [$y_2$], [$y_3$], [$P{X=x_i}=p_(i dot)$], [$x_1$], [$frac(1,24)$], [$frac(1,8)$], [$frac(1,12)$], [$frac(1,4)$], [$x_2$], [$frac(1,8)$], [$frac(3,8)$], [$frac(1,4)$], [$frac(3,4)$], [$P{Y=y_j}=p_(dot j)$], [$frac(1,6)$], [$frac(1,2)$], [$frac(1,3)$], [1])
注：每个正确答数给1分.
]
]

#ezexam.question(label: n => [1999 数四 11])[
设二维随机变量 $(X,Y)$ 在矩形 $G={(x,y)|0<=x<=2,0<=y<=1}$ 上服从均匀分布，试求边长为 $X$ 和 $Y$ 的矩形面积 $S$ 的概率密度 $f(s)$.
#ezexam.solution(show-number: false)[
二维随机变量 $(X,Y)$ 的概率密度为
$ psi(x,y)=cases(frac(1,2) quad "若" (x,y)in G,0 quad "若" (x,y)in.not G). $
设 $F(s)=P{S<=s}$ 为 $S$ 的分布函数，则

当 $s<=0$ 时，$F(s)=0$；

当 $s>=2$ 时，$F(s)=1$. （2分）

现在，设 $0<s<2$，曲线 $x y=s$ 与矩形 $G$ 的上边交于点 $(s,1)$；位于曲线 $x y=s$ 上方的点满足 $x y>s$，位于下方的点满足 $x y<s$，于是
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 set-style(stroke:0.6pt)
 line((-0.15,0),(3.4,0),mark:(end:">"));line((0,-0.15),(0,2.5),mark:(end:">"))
 line((0,1.5),(2.7,1.5),(2.7,0))
 line(..range(0,81).map(i=>{let x=0.38+i*2.72/80;(x,0.81/x)}))
 line((0.54,0),(0.54,1.5),stroke:(dash:"dashed"))
 content((3.4,-0.16),$x$);content((-0.15,2.5),$y$);content((-0.15,-0.16),$O$)
 content((0.54,-0.17),$s$);content((2.7,-0.17),$2$);content((-0.16,1.5),$1$)
 content((0.85,2.3),$x y=s$);content((1.7,1),$x y>s$);content((1,0.33),$x y<s$)
})
$ F(s)=P{S<=s}=P{X Y<=s}=1-P{X Y>s} quad "（4分）" $
$ &=1-integral.double_(x y>s) frac(1,2)dif x dif y=1-frac(1,2)integral_s^2 dif x integral_(s/x)^1 dif y \
&=frac(s,2)(1+ln 2-ln s). quad "（6分）" $
于是，
$ f(s)=cases(frac(1,2)(ln 2-ln s) quad "若" 0<s<2,0 quad "若" s<=0 "或" s>=2). quad "（9分）" $
]
]

#ezexam.question(label: n => [1999 数四 12])[
已知随机变量 $X_1$ 和 $X_2$ 的概率分布
$ X_1 tilde mat(-1,0,1;frac(1,4),frac(1,2),frac(1,4)),quad X_2 tilde mat(0,1;frac(1,2),frac(1,2)), $
而且 $P{X_1 X_2=0}=1$.

（1）求 $X_1$ 和 $X_2$ 的联合分布；

（2）问 $X_1$ 和 $X_2$ 是否独立？为什么？
#ezexam.solution(show-number: false)[
*解法1* （1）由 $P{X_1 X_2=0}=1$，可见
$ P{X_1=-1,X_2=1}=P{X_1=1,X_2=1}=0. quad "（2分）" $
易见
$ P{X_1=-1,X_2=0}&=P{X_1=-1}=frac(1,4); \
P{X_1=0,X_2=1}&=P{X_2=1}=frac(1,2); \
P{X_1=1,X_2=0}&=P{X_1=1}=frac(1,4); quad "（4分）" $
$ P{X_1=0,X_2=0}=1-(frac(1,4)+frac(1,2)+frac(1,4))=0. $
于是，得 $X_1$ 和 $X_2$ 的联合分布
#table(columns:5,[$X_2$ ∖ $X_1$],[$-1$],[0],[1],[$sum$],[0],[$frac(1,4)$],[0],[$frac(1,4)$],[$frac(1,2)$],[1],[0],[$frac(1,2)$],[0],[$frac(1,2)$],[$sum$],[$frac(1,4)$],[$frac(1,2)$],[$frac(1,4)$],[1])
（6分）

（2）由以上结果，可见
$ P{X_1=0,X_2=0}=0, $
$ P{X_1=0}P{X_2=0}=frac(1,4)!=0, $
于是，$X_1$ 和 $X_2$ 不独立. （8分）

注：考生只要用类似于（2）中的例子正确说明 $X_1$ 与 $X_2$ 不独立，均给2分.

*解法2* （1）由 $P{X_1 X_2=0}=1$，可见
$ P{X_1=-1,X_2=1}=P{X_1=1,X_2=1}=0. quad "（2分）" $
因此，$X_1$ 和 $X_2$ 的联合分布有如下结构：
#table(columns:5,[$X_2$ ∖ $X_1$],[$-1$],[0],[1],[$sum$],[0],[$p_(11)$],[$p_(21)$],[$p_(31)$],[$frac(1,2)$],[1],[0],[$p_(22)$],[0],[$frac(1,2)$],[$sum$],[$frac(1,4)$],[$frac(1,2)$],[$frac(1,4)$],[1])
（4分）

于是，由上表易见 $X_1$ 和 $X_2$ 的联合分布为：
#table(columns:5,[$X_2$ ∖ $X_1$],[$-1$],[0],[1],[$sum$],[0],[$frac(1,4)$],[0],[$frac(1,4)$],[$frac(1,2)$],[1],[0],[$frac(1,2)$],[0],[$frac(1,2)$],[$sum$],[$frac(1,4)$],[$frac(1,2)$],[$frac(1,4)$],[1])
（6分）

（2）同解法1. （8分）
]
]

#ezexam.question(label: n => [2001 数一 11])[
设某班车起点站上客人数 $X$ 服从参数为 $lambda (lambda>0)$ 的泊松分布，每位乘客在中途下车的概率为 $p (0<p<1)$，且中途下车与否相互独立. 以 $Y$ 表示在中途下车的人数，求：

（1）在发车时有 $n$ 个乘客的条件下，中途有 $m$ 人下车的概率；

（2）二维随机变量 $(X,Y)$ 的概率分布.
#ezexam.solution(show-number: false)[
*解* （1）$P{Y=m|X=n}=C_n^m p^m (1-p)^(n-m)$，$0<=m<=n,n=0,1,2,dots$.

（2）
$ P{X=n,Y=m} &= P{Y=m|X=n}P{X=n} \
&= C_n^m p^m (1-p)^(n-m) dot e^(-lambda)/(n!) lambda^n, \
&quad 0<=m<=n,n=0,1,2,dots. $
]
]

#ezexam.question(label: n => [2001 数三 12])[
设随机变量 $X$ 和 $Y$ 的联合分布是正方形 $G={(x,y):1<=x<=3,1<=y<=3}$ 上的均匀分布，试求随机变量 $U=|X-Y|$ 的概率密度 $p(u)$.
#ezexam.solution(show-number: false)[
*解* 由条件知 $X$ 和 $Y$ 的联合密度为
$ f(x,y)=cases(1/4 & #text[若] 1<=x<=3,1<=y<=3,0 & #text[其他]). $
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 line((1,1),(2.35,1),(3,1.65),(3,3),(1.65,3),(1,2.35),close:true,fill:rgb("eeeeee"))
 rect((1,1),(3,3));line((-.6,0),(4.2,0),mark:(end:">"));line((0,-.5),(0,3.7),mark:(end:">"))
 line((.75,2.1),(1.95,3.3));line((2.05,.7),(3.35,2))
 line((0,1),(1,1),stroke:(dash:"dashed"));line((0,3),(1,3),stroke:(dash:"dashed"));line((1,0),(1,1),stroke:(dash:"dashed"));line((3,0),(3,1),stroke:(dash:"dashed"))
 for v in (1,2,3) {content((v,-.2),[#v]);content((-.18,v),[#v])}
 content((-.17,-.17),$O$);content((4.25,-.12),$x$);content((-.12,3.8),$y$)
 content((2.7,3.42),$y-x=u$);content((4,1.9),$y-x=-u$);content((2,2.05),$|x-y|<=u$)
})
以 $F(u)=P{U<=u} (-infinity<u<infinity)$ 表示随机变量 $U$ 的分布函数. 显然，当 $u<=0$ 时，$F(u)=0$；当 $u>=2$ 时，$F(u)=1$. 设 $0<u<2$，则
$ F(u)&=integral.double_(|x-y|<=u) f(x,y) dif x dif y \
&=integral.double_(|x-y|<=u) 1/4 dif x dif y \
&=1/4 [4-(2-u)^2]=1-1/4 (2-u)^2. $
于是，随机变量的密度为
$ p(u)=cases(1/2 (2-u) & #text[若] 0<u<2,0 & #text[其他]). $
]
]

#ezexam.question(label: n => [2003 数一 1（5）])[
设二维随机变量 $(X,Y)$ 的概率密度为
$ f(x,y)=cases(6x & 0<=x<=y<=1,0 & #text[其他]), $
则 $P{X+Y<=1}=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/4$.
]
]

#ezexam.question(label: n => [2003 数四 2（6）])[
设随机变量 $X$ 和 $Y$ 都服从正态分布，且它们不相关，则（　）.
#choices[$X$ 与 $Y$ 一定独立.][$(X,Y)$ 服从二维正态分布.][$X$ 与 $Y$ 未必独立.][$X+Y$ 服从一维正态分布.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2004 数四 23])[
设随机变量 $X$ 在区间 $(0,1)$ 内服从均匀分布，在 $X=x (0<x<1)$ 的条件下，随机变量 $Y$ 在区间 $(0,x)$ 内服从均匀分布，求：

（Ⅰ）随机变量 $X$ 和 $Y$ 的联合概率密度；

（Ⅱ）$Y$ 的概率密度；

（Ⅲ）概率 $P{X+Y>1}$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$X$ 的概率密度为 $f_X(x)=cases(1 & 0<x<1,0 & #text[其他])$. 在 $X=x (0<x<1)$ 的条件下，$Y$ 的条件密度为
$ f_(Y|X)(y|x)=cases(1/x & 0<y<x,0 & #text[其他]). $
当 $0<y<x<1$ 时，随机变量 $X$ 和 $Y$ 的联合概率密度为
$ f(x,y)=f_X(x)f_(Y|X)(y|x)=1/x, $
在其他点 $(x,y)$ 处，有 $f(x,y)=0$，即 $f(x,y)=cases(1/x & 0<y<x<1,0 & #text[其他])$.

（Ⅱ）当 $0<y<1$ 时，$Y$ 的概率密度为
$ f_Y(y)=integral_(-infinity)^(+infinity)f(x,y)dif x=integral_y^1 1/x dif x=-ln y; $
当 $y<=0$ 或 $y>=1$ 时，$f_Y(y)=0$. 因此 $f_Y(y)=cases(-ln y & 0<y<1,0 & #text[其他])$.

（Ⅲ）所求概率
$ P{X+Y>1}&=integral.double_(x+y>1)f(x,y)dif x dif y \
&=integral_(1/2)^1 dif x integral_(1-x)^x 1/x dif y \
&=integral_(1/2)^1(2-1/x)dif x=1-ln 2. $
]
]

#ezexam.question(label: n => [2005 数一 13])[
设二维随机变量 $(X,Y)$ 的概率分布为
#table(columns:3,[$X \ Y$],[0],[1],[0],[0.4],[$a$],[1],[$b$],[0.1])
已知随机事件 $\{X=0\}$ 与 $\{X+Y=1\}$ 相互独立，则
#choices([$a=0.2,b=0.3$.],[$a=0.4,b=0.1$.],[$a=0.3,b=0.2$.],[$a=0.1,b=0.4$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2005 数一 22])[
设二维随机变量 $(X,Y)$ 的概率密度为
$ f(x,y)=cases(1 & 0<x<1,0<y<2x,0 & #text[其他]). $
求：（Ⅰ）$(X,Y)$ 的边缘概率密度 $f_X(x),f_Y(y)$；

（Ⅱ）$Z=2X-Y$ 的概率密度 $f_Z(z)$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）当 $0<x<1$ 时，$f_X(x)=integral_(-infinity)^(+infinity)f(x,y)dif y=integral_0^(2x)dif y=2x$；当 $x<=0$ 或 $x>=1$ 时，$f_X(x)=0$，即 $f_X(x)=cases(2x & 0<x<1,0 & #text[其他])$. 当 $0<y<2$ 时，$f_Y(y)=integral_(-infinity)^(+infinity)f(x,y)dif x=integral_(y/2)^1 dif x=1-y/2$；当 $y<=0$ 或 $y>=2$ 时，$f_Y(y)=0$，即 $f_Y(y)=cases(1-y/2 & 0<y<2,0 & #text[其他])$.

（Ⅱ）解法1　当 $z<=0$ 时，$F_Z(z)=0$；当 $0<z<2$ 时，
$ F_Z(z)=P{2X-Y<=z}=integral.double_(2x-y<=z)f(x,y)dif x dif y=z-z^2/4; $
当 $z>=2$ 时，$F_Z(z)=1$，所以 $f_Z(z)=cases(1-z/2 & 0<z<2,0 & #text[其他])$. 解法2　$f_Z(z)=integral_(-infinity)^(+infinity)f(x,2x-z)dif x$，其中 $f(x,2x-z)=cases(1 & 0<x<1,0<z<2x,0 & #text[其他])$. 当 $z<=0$ 或 $z>=2$ 时，$f_Z(z)=0$；当 $0<z<2$ 时，$f_Z(z)=integral_(z/2)^1 dif x=1-z/2$，即 $f_Z(z)=cases(1-z/2 & 0<z<2,0 & #text[其他])$.
]
]

#ezexam.question(label: n => [2005 数三 6])[
设二维随机变量 $(X,Y)$ 的概率分布为
#table(columns:3,[$X$ / $Y$],[0],[1],[0],[0.4],[$a$],[1],[$b$],[0.1])
若随机事件 $\{X=0\}$ 与 $\{X+Y=1\}$ 相互独立，则 $a=$#fillin(len: 4em)[]，$b=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$a=0.4,b=0.1$.
]
]

#ezexam.question(label: n => [2005 数三 22、数四 22])[
设二维随机变量 $(X,Y)$ 的概率密度为
$ f(x,y)=cases(1 & 0<x<1,0<y<2x,0 & #text[其他]). $
求：（Ⅰ）$(X,Y)$ 的边缘概率密度 $f_X(x),f_Y(y)$；

（Ⅱ）$Z=2X-Y$ 的概率密度 $f_Z(z)$；

（Ⅲ）$P{Y<=1/2 | X<=1/2}$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）当 $0<x<1$ 时，$f_X(x)=integral_(-infinity)^(+infinity)f(x,y)dif y=integral_0^(2x)dif y=2x$；当 $x<=0$ 或 $x>=1$ 时，$f_X(x)=0$，即 $f_X(x)=cases(2x & 0<x<1,0 & #text[其他])$. 当 $0<y<2$ 时，$f_Y(y)=integral_(-infinity)^(+infinity)f(x,y)dif x=integral_(y/2)^1 dif x=1-y/2$；当 $y<=0$ 或 $y>=2$ 时，$f_Y(y)=0$，即 $f_Y(y)=cases(1-y/2 & 0<y<2,0 & #text[其他])$.

（Ⅱ）解法1　当 $z<=0$ 时，$F_Z(z)=0$；当 $0<z<2$ 时，
$ F_Z(z)=P{2X-Y<=z}=integral.double_(2x-y<=z)f(x,y)dif x dif y=z-z^2/4; $
当 $z>=2$ 时，$F_Z(z)=1$，所以 $f_Z(z)=cases(1-z/2 & 0<z<2,0 & #text[其他])$. 解法2　$f_Z(z)=integral_(-infinity)^(+infinity)f(x,2x-z)dif x$，其中 $f(x,2x-z)=cases(1 & 0<x<1,0<z<2x,0 & #text[其他])$. 当 $z<=0$ 或 $z>=2$ 时，$f_Z(z)=0$；当 $0<z<2$ 时，$f_Z(z)=integral_(z/2)^1 dif x=1-z/2$，即 $f_Z(z)=cases(1-z/2 & 0<z<2,0 & #text[其他])$.
（Ⅲ）$P{Y<=1/2 | X<=1/2}=(P{X<=1/2,Y<=1/2})/(P{X<=1/2})=(3/16)/(1/4)=3/4$.
]
]

#ezexam.question(label: n => [2005 数四 13])[
设二维随机变量 $(X,Y)$ 的概率分布为
#table(columns:3,[$X$ / $Y$],[0],[1],[0],[0.4],[$a$],[1],[$b$],[0.1])
若随机事件 $\{X=0\}$ 与 $\{X+Y=1\}$ 相互独立，则
#choices([$a=0.2,b=0.3$.],[$a=0.1,b=0.4$.],[$a=0.3,b=0.2$.],[$a=0.4,b=0.1$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2006 数一 22])[
设随机变量 $X$ 的概率密度为
$ f_X(x)=cases(1/2 & -1<x<0,1/4 & 0<=x<2,0 & #text[其他]), $
令 $Y=X^2$，$F(x,y)$ 为二维随机变量 $(X,Y)$ 的分布函数. 求：

（Ⅰ）$Y$ 的概率密度 $f_Y(y)$；

（Ⅱ）$F(-1/2,4)$.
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
$ F(-1/2,4)=P{X<=-1/2,Y<=4}=P{X<=-1/2,X^2<=4} \
=P{X<=-1/2,-2<=X<=2}=P{-2<=X<=-1/2} \
=P{-1<X<=-1/2}=1/4. $
]
]

#ezexam.question(label: n => [2007 数一 10、数三 10、数四 10])[
设随机变量 $(X,Y)$ 服从二维正态分布，且 $X$ 与 $Y$ 不相关，$f_X(x),f_Y(y)$ 分别表示 $X,Y$ 的概率密度，则在 $Y=y$ 的条件下，$X$ 的条件概率密度 $f_(X|Y)(x|y)$ 为
#choices([$f_X(x)$.],[$f_Y(y)$.],[$f_X(x)f_Y(y)$.],[$f_X(x)/f_Y(y)$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2007 数一 23、数三 23、数四 23])[
设二维随机变量 $(X,Y)$ 的概率密度为
$ f(x,y)=cases(2-x-y & 0<x<1 quad 0<y<1,0 & "其他"). $
（Ⅰ）求 $P{X>2Y}$；

（Ⅱ）求 $Z=X+Y$ 的概率密度 $f_Z(z)$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）
$ P{X>2Y}=integral.double_(x>2y)f(x,y)dif x dif y \
=integral_0^1 dif x integral_0^(x/2)(2-x-y)dif y \
=integral_0^1(x-5/8 x^2)dif x=7/24. $
（Ⅱ）$f_Z(z)=integral_(-infinity)^(+infinity)f(x,z-x)dif x$，其中
$ f(x,z-x)=cases(2-x-(z-x) & 0<x<1 quad 0<z-x<1,0 & "其他") \
=cases(2-z & 0<x<1 quad 0<z-x<1,0 & "其他"). $
当 $z<=0$ 或 $z>=2$ 时，$f_Z(z)=0$；

当 $0<z<1$ 时，$f_Z(z)=integral_0^z(2-z)dif x=z(2-z)$；

当 $1<=z<2$ 时，$f_Z(z)=integral_(z-1)^1(2-z)dif x=(2-z)^2$，即 $Z$ 的概率密度为
$ f_Z(z)=cases(z(2-z) & 0<z<1,(2-z)^2 & 1<=z<2,0 & "其他"). $
]
]

#ezexam.question(label: n => [2009 数一 22、数三 23])[
袋中有1个红球、2个黑球与3个白球. 现有放回地从袋中取两次，每次取一个球，以 $X,Y,Z$ 分别表示两次取球所取得的红球、黑球与白球的个数.

（Ⅰ）求 $P{X=1|Z=0}$；

（Ⅱ）求二维随机变量 $(X,Y)$ 的概率分布.
#ezexam.solution(show-number: false)[
解　（Ⅰ）
$ P{X=1|Z=0}=(P{X=1,Z=0})/(P{Z=0}) \
=(binom(2,1) dot 1/6 dot 1/3)/((1/2)^2)=4/9. $
（Ⅱ）由题意知 $X$ 与 $Y$ 的所有可能取值均为0，1，2.
$(X,Y)$ 的概率分布为
#table(columns:4,[$X slash Y$],[0],[1],[2],[0],[$1/4$],[$1/3$],[$1/9$],[1],[$1/6$],[$1/9$],[0],[2],[$1/36$],[0],[0])
]
]

#ezexam.question(label: n => [2009 数三 22])[
设二维随机变量 $(X,Y)$ 的概率密度为 $f(x,y)=cases(e^(-x) quad 0<y<x,0 quad "其他")$.

（Ⅰ）求条件概率密度 $f_(Y|X)(y|x)$；

（Ⅱ）求条件概率 $P{X<=1|Y<=1}$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$X$ 的概率密度
$ f_X(x)=integral_(-infinity)^(+infinity)f(x,y)dif y \
=cases(integral_0^x e^(-x)dif y quad x>0,0 quad x<=0) \
=cases(x e^(-x) quad x>0,0 quad x<=0). $
当 $x>0$ 时，$Y$ 的条件概率密度
$ f_(Y|X)(y|x)=(f(x,y))/(f_X(x))=cases(1/x quad 0<y<x,0 quad "其他"). $
（Ⅱ）$Y$ 的概率密度
$ f_Y(y)=integral_(-infinity)^(+infinity)f(x,y)dif x=cases(e^(-y) quad y>0,0 quad y<=0). $
$ P{X<=1|Y<=1}=(P{X<=1,Y<=1})/(P{Y<=1}) \
=(integral_(-infinity)^1 integral_(-infinity)^1 f(x,y)dif x dif y)/(integral_0^1 e^(-y)dif y) \
=(integral_0^1 dif x integral_0^x e^(-x)dif y)/(1-e^(-1))=(e-2)/(e-1). $
]
]

#ezexam.question(label: n => [2010 数一 22、数三 22])[
设二维随机变量 $(X,Y)$ 的概率密度为 $f(x,y)=A e^(-2x^2+2x y-y^2),-infinity<x<+infinity,-infinity<y<+infinity$，求常数 $A$ 及条件概率密度 $f_(Y|X)(y|x)$.
#ezexam.solution(show-number: false)[
解　因
$ f_X(x)=integral_(-infinity)^(+infinity)f(x,y)dif y \
=A integral_(-infinity)^(+infinity)e^(-2x^2+2x y-y^2)dif y \
=A integral_(-infinity)^(+infinity)e^(-(y-x)^2-x^2)dif y \
=A e^(-x^2)integral_(-infinity)^(+infinity)e^(-(y-x)^2)dif y \
=A sqrt(pi)e^(-x^2),quad -infinity<x<+infinity, $
所以 $1=integral_(-infinity)^(+infinity)f_X(x)dif x=A sqrt(pi)integral_(-infinity)^(+infinity)e^(-x^2)dif x=A pi$，从而 $A=1/pi$. 当 $x in(-infinity,+infinity)$ 时，
$ f_(Y|X)(y|x)=(f(x,y))/(f_X(x)) \
=(1/pi e^(-2x^2+2x y-y^2))/(1/sqrt(pi)e^(-x^2)) \
=1/sqrt(pi)e^(-x^2+2x y-y^2)=1/sqrt(pi)e^(-(x-y)^2),quad -infinity<y<+infinity. $
]
]

#ezexam.question(label: n => [2011 数三 23])[
设二维随机变量 $(X,Y)$ 服从区域 $G$ 上的均匀分布，其中 $G$ 是由 $x-y=0,x+y=2$ 与 $y=0$ 所围成的三角形区域.
（Ⅰ）求 $X$ 的概率密度 $f_X(x)$；
（Ⅱ）求条件概率密度 $f_(X|Y)(x|y)$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$(X,Y)$ 的概率密度为
$ f(x,y)=cases(1 & (x,y)in G,0 & "其他"). $
$X$ 的概率密度为 $f_X(x)=integral_(-infinity)^(+infinity)f(x,y)dif y$. 当 $x<0$ 或 $x>2$ 时，$f_X(x)=0$；
当 $0<=x<=1$ 时，$f_X(x)=integral_0^x dif y=x$；
当 $1<x<=2$ 时，$f_X(x)=integral_0^(2-x)dif y=2-x$. 综上所述，有
$ f_X(x)=cases(x & 0<=x<=1,2-x & 1<x<=2,0 & "其他"). $
（Ⅱ）$Y$ 的概率密度为
$ f_Y(y)=integral_(-infinity)^(+infinity)f(x,y)dif x=cases(integral_y^(2-y)dif x & 0<=y<=1,0 & "其他") $
$ =cases(2(1-y) & 0<=y<=1,0 & "其他"). $
在 $Y=y(0<=y<1)$ 时，$X$ 的条件概率密度为
$ f_(X|Y)(x|y)=f(x,y)/f_Y(y)=cases(1/(2(1-y)) & y<x<2-y,0 & "其他"). $
]
]

#ezexam.question(label: n => [2013 数三 22])[
设 $(X,Y)$ 是二维随机变量，$X$ 的边缘概率密度为 $f_X(x)=cases(3x^2 & 0<x<1,0 & "其他")$，在给定 $X=x (0<x<1)$ 的条件下 $Y$ 的条件概率密度为
$ f_(Y bar X)(y bar x)=cases((3y^2)/x^3 & 0<y<x,0 & "其他"). $
（Ⅰ）求 $(X,Y)$ 的概率密度 $f(x,y)$；

（Ⅱ）求 $Y$ 的边缘概率密度 $f_Y(y)$；

（Ⅲ）求 $P{X>2Y}$.
#ezexam.solution(show-number: false)[
（Ⅰ）由题设得 $(X,Y)$ 的概率密度为
$ f(x,y)=f_X(x)f_(Y bar X)(y bar x)=cases((9y^2)/x & 0<y<x quad 0<x<1,0 & "其他"). $

（Ⅱ）$Y$ 的边缘概率密度为
$ f_Y(y)=cases(integral_y^1(9y^2)/x dif x & 0<y<1,0 & "其他") \
=cases(-9y^2 ln y & 0<y<1,0 & "其他"). $

（Ⅲ）$P{X>2Y}=integral.double_(x>2y)f(x,y)dif x dif y=integral_0^1 dif x integral_0^(x/2)(9y^2)/x dif y=1/8$.
]
]

#ezexam.question(label: n => [2015 数一 14、数三 14])[
设二维随机变量 $(X,Y)$ 服从正态分布 $N(1,0;1,1;0)$，则 $P{X Y-Y<0}=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/2$.
]
]

#ezexam.question(label: n => [2016 数一 22、数三 22])[
设二维随机变量 $(X,Y)$ 在区域 $D={(x,y)|0<x<1,x^2<y<sqrt(x)}$ 上服从均匀分布，令 $U=cases(1 & X<=Y,0 & X>Y)$.

（Ⅰ）写出 $(X,Y)$ 的概率密度；

（Ⅱ）问 $U$ 与 $X$ 是否相互独立？并说明理由；

（Ⅲ）求 $Z=U+X$ 的分布函数 $F(z)$.
#ezexam.solution(show-number: false)[
（Ⅰ）$(X,Y)$ 的概率密度为 $f(x,y)=cases(3 & (x,y)in D,0 & "其他")$.
（Ⅱ）对于 $0<t<1$，
$ P{U<=0,X<=t}&=P{X>Y,X<=t}=integral_0^t dif x integral_(x^2)^x 3dif y=3/2 t^2-t^3, \
P{U<=0}&=P{X>Y}=1/2, \
P{X<=t}&=integral_0^t dif x integral_(x^2)^sqrt (x)3dif y=2t^(3/2)-t^3. $
由于 $P{U<=0,X<=t}!=P{U<=0}P{X<=t}$，所以 $U$ 与 $X$ 不相互独立.
（Ⅲ）当 $z<0$ 时，$F(z)=0$；当 $0<=z<1$ 时，
$ F(z)&=P{Z<=z}=P{U+X<=z}=P{U=0,X<=z} \
&=P{X>Y,X<=z}=3/2 z^2-z^3; $
当 $1<=z<2$ 时，
$ F(z)&=P{U+X<=z}=P{U=0,X<=z}+P{U=1,X<=z-1} \
&=1/2+2(z-1)^(3/2)-3/2(z-1)^2; $
当 $z>=2$ 时，$F(z)=P{U+X<=z}=1$. 所以
$ F(z)=cases(0 & z<0,3/2 z^2-z^3 & 0<=z<1,1/2+2(z-1)^(3/2)-3/2(z-1)^2 & 1<=z<2,1 & z>=2). $
]
]

#ezexam.question(label: n => [2020 数一 22])[
设随机变量 $X_1,X_2,X_3$ 相互独立，其中 $X_1$ 与 $X_2$ 均服从标准正态分布，$X_3$ 的概率分布为 $P{X_3=0}=P{X_3=1}=1/2$. $Y=X_3 X_1+(1-X_3)X_2$.

（1）求二维随机变量 $(X_1,Y)$ 的分布函数，结果用标准正态分布函数 $Phi(x)$ 表示；

（2）证明随机变量 $Y$ 服从标准正态分布.
#ezexam.solution(show-number: false)[
（1）由全概率公式及独立性，
$ F(x,y)=1/2 P{X_1<=x,X_2<=y}+1/2 P{X_1<=x,X_1<=y}
=1/2 Phi(x)Phi(y)+1/2 Phi(min{x,y}). $
（2）令 $x->+infinity$，得 $F_Y(y)=Phi(y)$，故 $Y$ 服从标准正态分布.
]
]

#ezexam.question(label: n => [2020 数三 8])[
设随机变量 $(X,Y)$ 服从二维正态分布 $N(0,0;1,4;-1/2)$，则下列随机变量中服从标准正态分布且与 $X$ 独立的是（　）.
#choices([$sqrt(5)/5(X+Y)$.],[$sqrt(5)/5(X-Y)$.],[$sqrt(3)/3(X+Y)$.],[$sqrt(3)/3(X-Y)$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2025 数一 8])[
设二维随机变量 $(X,Y)$ 服从正态分布 $N(0,0;1,1;rho)$，其中 $rho in (-1,1)$. 若 $a,b$ 为满足 $a^2+b^2=1$ 的任意实数，则 $D(a X+b Y)$ 的最大值为（　）.
#choices([$1$.],[$2$.],[$1+abs(rho)$.],[$1+rho^2$.])
#ezexam.solution(show-number: false)[
C.
]
]
