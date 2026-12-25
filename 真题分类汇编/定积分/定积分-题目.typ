#import "../template.typ": collection
#show: collection.with(title: "积分分类汇编", subject: "定积分汇编")
#import "@preview/ezexam:0.3.1" as ezexam
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：定积分


*新增真题* 

#ezexam.question(label: n => [1987 数二 1（4）])[
$integral f'(x)dif x=$ #fillin(len: 4em)[]，$integral_a^b f'(2x)dif x=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1987 数二 7])[
求 $integral_0^1 x arcsin x dif x$.
]

#ezexam.question(label: n => [1987 数四 6])[
求 $integral_(1/2)^1 e^(sqrt(2x-1))dif x$.
]

#ezexam.question(label: n => [1988 数二 1（4）])[
$integral_0^4 e^(sqrt(x))dif x=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1988 数二 6])[
设 $x>=-1$，求 $integral_(-1)^x(1-abs(t))dif t$.
]

#ezexam.question(label: n => [1988 数三 4、数四 6])[
求 $integral_0^3 1/((1+x)sqrt(x))dif x$.
]

#ezexam.question(label: n => [1989 数二 1（2）])[
$integral_0^pi t sin t dif t=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数二 3（5）])[
已知 $f(2)=1/2,f'(2)=0$ 及 $integral_0^2 f(x)dif x=1$，求 $integral_0^1 x^2 f''(2x)dif x$.
]

#ezexam.question(label: n => [1989 数三 5])[
已知函数
$ f(x)=cases(x & 0<=x<=1,2-x & 1<x<=2), $
试计算下列各题.

（1）$S_0=integral_0^2 f(x)e^(-x)dif x$；（4分）

（2）$S_1=integral_2^4 f(x-2)e^(-x)dif x$；（2分）

（3）$S_n=integral_(2n)^(2n+2)f(x-2n)e^(-x)dif x (n=2,3,dots)$；（1分）

（4）$S=sum_(n=0)^infinity S_n$.（2分）
]

#ezexam.question(label: n => [1990 数一 3（1）])[
求 $integral_0^1 (ln(1+x))/(2-x)^2 dif x$.
]

#ezexam.question(label: n => [1990 数二 1（3）])[
$integral_0^1 x sqrt(1-x)dif x=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1990 数二 6])[
设 $f(x)=integral_1^x (ln t)/(1+t)dif t$，其中 $x>0$，求 $f(x)+f(1/x)$.
]

#ezexam.question(label: n => [1992 数一 3（3）、数二 4])[
设 $f(x)=cases(1+x^2 & x<=0,e^(-x) & x>0)$，求 $integral_1^3 f(x-2)dif x$.
]

#ezexam.question(label: n => [1992 数二 1（4）])[
$integral_1^(+infinity)(dif x)/(x(x^2+1))=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数二 3（4）])[
求 $integral_0^pi sqrt(1-sin x)dif x$.
]

*直接积分求值*

#ezexam.question(label: n => [1991 数三 3（2）])[
计算 $integral_1^4 (dif x)/(x(1+sqrt(x)))$.
]

#ezexam.question(label: n => [1991 数五 4])[
（5分）

求定积分 $I=integral_(-1)^1 (2x+abs(x)+1)^2 dif x$.
]

#ezexam.question(label: n => [1993 数三 3（3）])[
求 $integral_0^(pi/4) x/(1+cos 2x)dif x$.
]

#ezexam.question(label: n => [1994 数三 3（2）])[
计算 $integral_0^1 x(1-x^4)^(3/2)dif x$.
]

#ezexam.question(label: n => [1994 数四 1（1）、数五 1（1）])[
$integral_(-2)^2 (x+abs(x))/(2+x^2)dif x=$ ＿＿＿＿.
]

#ezexam.question(label: n => [1996 数三 1（2）])[
$integral_(-1)^1 (x+sqrt(1-x^2))^2 dif x=$ ＿＿＿＿.
]

#ezexam.question(label: n => [1996 数三 3（1）])[
计算 $integral_0^(ln 2)sqrt(1-e^(-2x))dif x$.
]

#ezexam.question(label: n => [2000 数一 1（1）])[
$integral_0^1 sqrt(2x-x^2)dif x=$ #underline[　　　].
]

#ezexam.question(label: n => [2001 数二 1（3）])[
$integral_(-pi/2)^(pi/2) (x^3+sin^2 x)cos^2 x dif x=$#h(3em).
]

#ezexam.question(label: n => [2003 数四 1（2）])[
$integral_(-1)^1 (|x|+x)e^(-|x|) dif x=$#h(3em).
]

#ezexam.question(label: n => [2004 数三 3、数四 3])[
设 $f(x)=cases(x e^(x^2) & -1/2<=x<1/2,-1 & x>=1/2)$，则 $integral_(1/2)^2 f(x-1)dif x=$#h(3em).
]

#ezexam.question(label: n => [2005 数二 3])[
定积分 $integral_0^1 (x dif x)/((2-x^2)sqrt(1-x^2))=$#h(3em).
]

#ezexam.question(label: n => [2007 数一 11])[
$integral_1^2 1/x^3 e^(1/x)dif x=$#h(3em).
]

#ezexam.question(label: n => [2008 数二 17])[
（本题满分9分）
计算 $integral_0^1 (x^2 arcsin x)/sqrt(1-x^2)dif x$.
]

#ezexam.question(label: n => [2010 数一 10])[
$integral_0^(pi^2)sqrt(x)cos sqrt(x)dif x=$ \_\_\_\_.
]

#ezexam.question(label: n => [2012 数一 10])[
$integral_0^2 x sqrt(2x-x^2)dif x=$#h(3em).
]

#ezexam.question(label: n => [2015 数一 10])[
$integral_(-pi/2)^(pi/2)((sin x)/(1+cos x)+abs(x))dif x=$ #underline[　　　].
]

#ezexam.question(label: n => [2017 数三 9])[
$integral_(-pi)^pi (sin^3 x+sqrt(pi^2-x^2))dif x=$＿＿＿＿.
]

*反常积分求值*

#ezexam.question(label: n => [1991 数二 4（1）])[
求 $integral_3^(+infinity) (dif x)/((x-1)^4 sqrt(x^2-2x))$.
]

#ezexam.question(label: n => [1991 数三 1（3）])[
$integral_1^(+infinity)(ln x)/x^2 dif x=$ ＿＿＿＿.
]

#ezexam.question(label: n => [1993 数三 3（4）])[
求 $integral_0^(+infinity)x/(1+x)^3 dif x$.
]

#ezexam.question(label: n => [1994 数四 4])[
（5分）

设函数 $y=y(x)$ 满足条件 $cases(y''+4y'+4y=0,y(0)=2, y'(0)=-4)$，求广义积分 $integral_0^infinity y(x)dif x$.
]

#ezexam.question(label: n => [1996 数四 5、数五 5])[
计算 $integral_0^infinity (x e^(-x))/(1+e^(-x))^2 dif x$.
]

#ezexam.question(label: n => [1997 数二 1（4）])[
$integral_0^infinity (dif x)/(x^2+4x+8)=$ ＿＿＿＿.
]

#ezexam.question(label: n => [1998 数二 6])[
（本题满分6分）

计算积分 $integral_(frac(1,2))^(frac(3,2)) frac(dif x,sqrt(|x-x^2|))$.
]

#ezexam.question(label: n => [1999 数二 4])[
（本题满分6分）

计算 $integral_1^(+infinity) frac(arctan x,x^2)dif x$.
]

#ezexam.question(label: n => [2000 数二 1（3）])[
$integral_2^(+infinity)frac(dif x,(x+7)sqrt(x-2))=$ #underline[　　　].
]

#ezexam.question(label: n => [2000 数三 1（2）])[
$integral_1^(+infinity)frac(dif x,e^x+e^(2-x))=$ #underline[　　　].
]

#ezexam.question(label: n => [2000 数四 4])[
（本题满分6分）计算 $I=integral_1^(+infinity)frac(dif x,e^(1+x)+e^(3-x))$.
]

#ezexam.question(label: n => [2002 数一 1（1）])[
$integral_e^(+infinity) (dif x)/(x ln^2 x)=$#h(3em).
]

#ezexam.question(label: n => [2006 数二 3])[
反常积分 $integral_0^(+infinity)(x dif x)/(1+x^2)^2=$#h(3em).
]

#ezexam.question(label: n => [2011 数二 12])[
设函数 $f(x)=cases(lambda e^(-lambda x) & x>0,0 & x<=0),lambda>0$，则 $integral_(-infinity)^(+infinity)x f(x)dif x=$ \_\_\_\_.
]

#ezexam.question(label: n => [2013 数一 12、数三 11])[
$integral_1^infinity (ln x)/(1+x)^2 dif x=$#h(3em).
]

#ezexam.question(label: n => [2014 数二 9])[
$integral_(-infinity)^1 1/(x^2+2x+5)dif x=$#h(3em).
]

#ezexam.question(label: n => [2016 数一 16])[
（本题满分 10 分）设函数 $y(x)$ 满足方程 $y''+2y'+k y=0$，其中 $0<k<1$.

（Ⅰ）证明：反常积分 $integral_0^infinity y(x)dif x$ 收敛；

（Ⅱ）若 $y(0)=1,y'(0)=1$，求 $integral_0^infinity y(x)dif x$ 的值.
]

#ezexam.question(label: n => [2017 数二 11])[
$integral_0^(+infinity)ln(1+x)/(1+x)^2 dif x=$＿＿＿＿.
]

#ezexam.question(label: n => [2018 数二 11])[
$integral_5^(+infinity) 1/(x^2-4x+3) dif x=$\_\_\_\_\_\_.
]

*由函数关系求积分*

#ezexam.question(label: n => [1991 数三 8])[
（9分）

设函数 $f(x)$ 在 $(-infinity,+infinity)$ 内满足 $f(x)=f(x-pi)+sin x$，且 $f(x)=x$，$x in [0,pi)$.计算 $integral_pi^(3pi) f(x)dif x$.
]

#ezexam.question(label: n => [1995 数三 7])[
设 $f(x)=integral_0^x (sin t)/(pi-t)dif t$，计算 $integral_0^pi f(x)dif x$.
]

#ezexam.question(label: n => [1995 数四 8、数五 5])[
设 $f(x),g(x)$ 在区间 $[-a,a]$（$a>0$）上连续，$g(x)$ 为偶函数，且 $f(x)+f(-x)=A$（$A$ 为常数）.

（1）证明 $integral_(-a)^a f(x)g(x)dif x=A integral_0^a g(x)dif x$；

（2）利用（1）的结论计算 $integral_(-pi/2)^(pi/2)abs(sin x)arctan(e^x)dif x$.
]

#ezexam.question(label: n => [1997 数三 1（2）])[
若 $f(x)=1/(1+x^2)+sqrt(1-x^2)integral_0^1 f(x)dif x$，则 $integral_0^1 f(x)dif x=$ ＿＿＿＿.
]

#ezexam.question(label: n => [1997 数四 1（2）])[
设 $f(x)=1/(1+x^2)+x^3 integral_0^1 f(x)dif x$，则 $integral_0^1 f(x)dif x=$ ＿＿＿＿.
]

#ezexam.question(label: n => [1999 数三 1（1）])[
设 $f(x)$ 有一个原函数 $frac(sin x,x)$，则 $integral_(frac(pi,2))^pi x f'(x)dif x=$ #underline[　　　].
]

#ezexam.question(label: n => [1999 数三 7])[
（本题满分6分）设函数 $f(x)$ 连续，且 $integral_0^x t f(2x-t)dif t=frac(1,2)arctan x^2$.已知 $f(1)=1$，求 $integral_1^2 f(x)dif x$ 的值.
]

#ezexam.question(label: n => [1999 数四 7])[
（本题满分6分）已知 $f(x)$ 连续，$integral_0^x t f(x-t)dif t=1-cos x$，求 $integral_0^(frac(pi,2)) f(x)dif x$ 的值.
]

#ezexam.question(label: n => [2001 数二 7])[
（本题满分7分）设函数 $f(x),g(x)$ 满足 $f'(x)=g(x),g'(x)=2e^x-f(x)$，且 $f(0)=0,g(0)=2$，求 $integral_0^pi [g(x)/(1+x)-f(x)/(1+x)^2] dif x$.
]

#ezexam.question(label: n => [2005 数一 17、数二 17])[
如下图所示，曲线 $C$ 的方程为 $y=f(x)$，点 $(3,2)$ 是它的一个拐点，直线 $l_1$ 与 $l_2$ 分别是曲线 $C$ 在点 $(0,0)$ 与 $(3,2)$ 处的切线，其交点为 $(2,4)$.设函数 $f(x)$ 具有三阶连续导数，计算定积分 $integral_0^3(x^2+x)f'''(x)dif x$.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 for i in range(1,6) {line((i,0),(i,5),stroke:.3pt);line((0,i),(5,i),stroke:.3pt)}
 line((-.4,0),(5.6,0),mark:(end:">"));line((0,-.4),(0,5.7),mark:(end:">"))
 line((0,0),(2.4,4.8));line((1.6,4.8),(4,0))
 bezier((0,0),(3,2),(.7,1.4),(2,4));bezier((3,2),(4.3,1.3),(3.4,1.2),(3.8,1.2))
 for i in range(1,5){content((i,-.1),[ #i ],anchor:"north");content((-.1,i),[ #i ],anchor:"east")}
 content((-.1,-.1),$O$,anchor:"north-east");content((5.6,0),$x$,anchor:"north");content((0,5.7),$y$,anchor:"east");content((2.5,4.5),$l_1$);content((1.4,4.5),$l_2$);content((1.2,1.5),$C$);content((4.1,1.7),$y=f(x)$)
})
]

#ezexam.question(label: n => [2008 数二 2、数三 2、数四 4])[
如图，曲线段的方程为 $y=f(x)$，函数 $f(x)$ 在区间 $[0,a]$ 上有连续的导数，则定积分 $integral_0^a x f'(x)dif x$ 等于（　）.
#import "@preview/cetz:0.5.2": canvas, draw
#canvas({
 import draw: *
 line((-0.3,0),(3.8,0),mark:(end:"stealth"));line((0,-0.3),(0,3.8),mark:(end:"stealth"))
 line((0,3),(3,3),(3,0));line((0,0.6),(3,3));bezier((0,0.6),(3,3),(0.9,2.2),(1.9,3))
 content((3.9,0),$x$);content((0,4),$y$);content((-0.2,-0.2),$O$)
 content((3.65,3.1),$A(a,f(a))$);content((3,-0.35),$B(a,0)$)
 content((-0.9,3),$C(0,f(a))$);content((-0.2,0.6),$D$);content((0.8,2.7),$y=f(x)$)
})
#choices([曲边梯形 $A B O D$ 的面积], [梯形 $A B O D$ 的面积], [曲边三角形 $A C D$ 的面积], [三角形 $A C D$ 的面积])
]

#ezexam.question(label: n => [2008 数三 10])[
设 $f(x+1/x)=(x+x^3)/(1+x^4)$，则 $integral_2^(2sqrt(2)) f(x)dif x=$#h(2cm).
]

#ezexam.question(label: n => [2013 数一 15])[
（本题满分10分）设 $f(x)=integral_1^x (ln(t+1))/t dif t$，求 $integral_0^1 f(x)/sqrt(x)dif x$.
]

#ezexam.question(label: n => [2016 数二 21])[
（本题满分11分）
已知函数 $f(x)$ 在 $[0,3pi/2]$ 上连续，在 $(0,3pi/2)$ 内是函数 $cos x/(2x-3pi)$ 的一个原函数，且 $f(0)=0$.

（Ⅰ）求 $f(x)$ 在区间 $[0,3pi/2]$ 上的平均值；

（Ⅱ）证明 $f(x)$ 在区间 $(0,3pi/2)$ 内存在唯一零点.
]

#ezexam.question(label: n => [2018 数一 10])[
设函数 $f(x)$ 具有 2 阶连续导数.若曲线 $y=f(x)$ 过点 $(0,0)$ 且与曲线 $y=2^x$ 在点 $(1,2)$ 处相切，则 $integral_0^1 x f''(x) dif x=$\_\_\_\_\_\_.
]

*含参数的积分条件*

#ezexam.question(label: n => [1993 数四 4、数五 4])[
（7分）

已知 $lim_(x arrow infinity)((x-a)/(x+a))^x=integral_a^(+infinity)4x^2 e^(-2x)dif x$，求常数 $a$ 的值.
]

#ezexam.question(label: n => [1995 数五 1（1）])[
设 $lim_(x arrow infinity)((1+x)/x)^(a x)=integral_(-infinity)^a t e^t dif t$，则 $a=$ ＿＿＿＿.
]

#ezexam.question(label: n => [2009 数二 10])[
已知 $integral_(-infinity)^(+infinity)e^(k|x|)dif x=1$，则 $k=$ \_\_\_\_.
]

#ezexam.question(label: n => [2014 数三 11])[
设 $integral_0^a x e^(2x)dif x=1/4$，则 $a=$#h(3em).
]

#ezexam.question(label: n => [2018 数二 16])[
（本题满分 10 分）

已知连续函数 $f(x)$ 满足 $integral_0^x f(t) dif t+integral_0^x t f(x-t) dif t=a x^2$.

（Ⅰ）求 $f(x)$；

（Ⅱ）若 $f(x)$ 在区间 $[0,1]$ 上的平均值为 1，求 $a$ 的值.
]

*变限积分表达式*

#ezexam.question(label: n => [1991 数三 2（2）])[
设函数 $f(x)=cases(x^2,&0<=x<=1,2-x,&1<x<=2)$，记 $F(x)=integral_0^x f(t)dif t$（$0<=x<=2$），则
#choices(
[$F(x)=cases(x^3/3,&0<=x<=1,1/3+2x-x^2/2,&1<x<=2)$.],
[$F(x)=cases(x^3/3,&0<=x<=1,-7/6+2x-x^2/2,&1<x<=2)$.],
[$F(x)=cases(x^3/3,&0<=x<=1,x^3/3+2x-x^2/2,&1<x<=2)$.],
[$F(x)=cases(x^3/3,&0<=x<=1,2x-x^2/2,&1<x<=2)$.])
]

#ezexam.question(label: n => [1993 数三 2（3）])[
已知 $f(x)=cases(x^2 & 0<=x<1, 1 & 1<=x<=2)$，设 $F(x)=integral_1^x f(t)dif t$（$0<=x<=2$），则 $F(x)$ 为（　）.
#choices[$cases(x^3/3 & 0<=x<1, x & 1<=x<=2)$][$cases(x^3/3-1/3 & 0<=x<1, x & 1<=x<=2)$][$cases(x^3/3 & 0<=x<1, x-1 & 1<=x<=2)$][$cases(x^3/3-1/3 & 0<=x<1, x-1 & 1<=x<=2)$]
]

#ezexam.question(label: n => [2000 数二 4])[
（本题满分5分）设 $x O y$ 平面上有正方形 $D={(x,y)|0<=x<=1,0<=y<=1}$ 及直线 $l:x+y=t$（$t>=0$），若 $S(t)$ 表示正方形 $D$ 位于直线 $l$ 左下方部分的面积，试求 $integral_0^x S(t)dif t$（$x>=0$）.
]

#ezexam.question(label: n => [2002 数二 4])[
（本题满分7分）设 $f(x)=cases(2x+3/2 x^2 & -1<=x<0,(x e^x)/(e^x+1)^2 & 0<=x<=1)$，求函数 $F(x)=integral_(-1)^x f(t) dif t$ 的表达式.
]

*补充题目*

#ezexam.question(label: n => [1987 数一 2（2）])[
设 $f(x)$ 为已知连续函数，$I=t integral_0^(s/t) f(t x)dif x$，其中 $t>0,s>0$，则 $I$ 的值（　）.
#choices([依赖于 $s$ 和 $t$.],[依赖于 $s,t$ 和 $x$.],[依赖于 $t,x$，不依赖于 $s$.],[依赖于 $s$，不依赖于 $t$.])
]

#ezexam.question(label: n => [1987 数三 1（2）、数四 1（3）])[
$integral_(-pi)^pi x^4 sin x dif x=0$.（　）
]

#ezexam.question(label: n => [1987 数二 2（4）])[
设 $I=t integral_0^(s/t)f(t x)dif x$，其中 $f(x)$ 连续，$s>0,t>0$，则 $I$ 的值（　）.
#choices([依赖于 $s,t$.],[依赖于 $s,t,x$.],[依赖于 $t,x$，不依赖于 $s$.],[依赖于 $s$，不依赖于 $t$.])
]

#ezexam.question(label: n => [1988 数一 1（2）、数二 1（5）])[
设 $f(x)$ 连续且 $integral_0^(x^3-1)f(t)dif t=x$，则 $f(7)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1988 数三 1（3）、数四 1（3）])[
对任意实数 $a$，等式 $integral_0^a f(x)dif x=-integral_0^a f(a-x)dif x$ 总成立.（　）
]

#ezexam.question(label: n => [1988 数三 7、数四 8])[
求 $integral_0^(pi/6)dif y integral_y^(pi/6)(cos x)/x dif x$.
]

#ezexam.question(label: n => [1988 数二 2（2）])[
若 $f(x)$ 与 $g(x)$ 在 $(-infinity,+infinity)$ 上皆可导，且 $f(x)<g(x)$，则必有（　）.
#choices([$f(-x)>g(-x)$],[$f'(x)<g'(x)$],[$lim_(x->x_0)f(x)<lim_(x->x_0)g(x)$],[$integral_0^x f(t)dif t>integral_0^x g(t)dif t$])
]

#ezexam.question(label: n => [1989 数一 1（2）、数二 1（5）])[
设 $f(x)$ 是连续函数，且 $f(x)=x+2integral_0^1 f(t)dif t$，则 $f(x)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数一 5、数二 5])[
设 $f(x)=sin x-integral_0^x(x-t)f(t)dif t$，其中 $f$ 为连续函数，求 $f(x)$.
]

#ezexam.question(label: n => [1989 数三 6])[
假设函数 $f(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内可导，且 $f'(x)<=0$. 记
$ F(x)=1/(x-a)integral_a^x f(t)dif t $
证明在 $(a,b)$ 内，$F'(x)<=0$.
]

#ezexam.question(label: n => [1990 数一 1（4）])[
积分 $integral_0^2 dif x integral_x^2 e^(-y^2)dif y$ 的值等于 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1990 数三 3（1）])[
求函数 $I(x)=integral_e^x (ln t)/(t^2-2t+1)dif t$ 在区间 $[e,e^2]$ 上的最大值.
]

#ezexam.question(label: n => [1990 数二 1（4）])[
下列两个积分的大小关系是：$integral_(-2)^(-1)e^(-x^3)dif x$ #fillin(len: 4em)[] $integral_(-2)^(-1)e^(x^3)dif x$.
]

#ezexam.question(label: n => [1991 数一 2（2）、数二 2（2）])[
若连续函数 $f(x)$ 满足关系式 $f(x)=integral_0^(2x) f(t/2) dif t+ln 2$，则 $f(x)$ 等于
#choices([$e^x ln 2$.],[$e^(2x) ln 2$.],[$e^x+ln 2$.],[$e^(2x)+ln 2$.])
]

#ezexam.question(label: n => [1991 数一 6、数二 6])[
设函数 $f(x)$ 在 $[0,1]$ 上连续，$(0,1)$ 内可导，且 $3 integral_(2/3)^1 f(x)dif x=f(0)$，证明在 $(0,1)$ 内存在一点 $c$，使 $f'(c)=0$.
]

#ezexam.question(label: n => [1992 数三 6])[
求连续函数 $f(x)$，使它满足 $f(x)+2integral_0^x f(t)dif t=x^2$.
]

#ezexam.question(label: n => [1992 数四 5])[
求连续函数 $f(x)$ 使它满足 $integral_0^1 f(t x)dif t=f(x)+x sin x$.
]

#ezexam.question(label: n => [1993 数三 8])[
设 $f'(x)$ 在 $[0,a]$ 上连续，且 $f(0)=0$，证明：
$ abs(integral_0^a f(x)dif x)<=(M a^2)/2, quad M=max_(0<=x<=a)abs(f'(x)). $
]

#ezexam.question(label: n => [1994 数一 2（1）、数二 2（1）、数三 2（5）])[
设 $M=integral_(-pi/2)^(pi/2)(sin x)/(1+x^2)cos^4 x dif x$，$N=integral_(-pi/2)^(pi/2)(sin^3 x+cos^4 x)dif x$，$P=integral_(-pi/2)^(pi/2)(x^2 sin^3 x-cos^4 x)dif x$，则有（　）.
#choices[$N<P<M$][$M<P<N$][$N<M<P$][$P<M<N$]
]

#ezexam.question(label: n => [1994 数三 1（3）])[
$(dif)/(dif x)(integral_0^(cos 3x)f(t)dif t)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1994 数三 7])[
设 $f(x)$ 在 $[0,1]$ 上连续且递减，证明：当 $0<lambda<1$ 时，$integral_0^lambda f(x)dif x>=lambda integral_0^1 f(x)dif x$.
]

#ezexam.question(label: n => [1994 数五 2（2）])[
设函数 $f(x)$ 在闭区间 $[a,b]$ 上连续，且 $f(x)>0$，则方程 $integral_a^x f(t)dif t+integral_b^x 1/f(t)dif t=0$ 在开区间 $(a,b)$ 内的根有（　）.
#choices[0个][1个][2个][无穷多个]
]

#ezexam.question(label: n => [1995 数一 1（2）、数二 1（2）])[
$(dif)/(dif x)integral_(x^2)^0 x cos(t^2)dif t=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1995 数一 3（2）])[
设函数 $f(x)$ 在区间 $[0,1]$ 上连续，并设 $integral_0^1 f(x)dif x=A$，求 $integral_0^1 dif x integral_x^1 f(x)f(y)dif y$.
]

#ezexam.question(label: n => [1995 数三 4])[
求函数 $f(x)=integral_0^(x^2)(2-t)e^(-t)dif t$ 的最大值和最小值.
]

#ezexam.question(label: n => [1995 数四 4])[
已知连续函数 $f(x)$ 满足 $f(x)=integral_0^(3x)f(t/3)dif t+e^(2x)$，求 $f(x)$.
]

#ezexam.question(label: n => [1996 数五 8])[
设 $f(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内可导，且 $1/(b-a)integral_a^b f(x)dif x=f(b)$. 求证：在 $(a,b)$ 内至少存在一点 $xi$，使 $f'(xi)=0$.
]

#ezexam.question(label: n => [1997 数一 2（2）])[
设在区间 $[a,b]$ 上 $f(x)>0$、$f'(x)<0$、$f''(x)>0$. 令 $S_1=integral_a^b f(x)dif x$、$S_2=f(b)(b-a)$、$S_3=1/2 [f(a)+f(b)](b-a)$，则（　）.
#choices[$S_1<S_2<S_3$][$S_2<S_1<S_3$][$S_3<S_1<S_2$][$S_2<S_3<S_1$]
]

#ezexam.question(label: n => [1997 数一 2（3）、数二 2（4）])[
设 $F(x)=integral_x^(x+2pi)e^(sin t)sin t dif t$，则 $F(x)$（　）.
#choices[为正常数][为负常数][恒为零][不为常数]
]

#ezexam.question(label: n => [1997 数一 5])[
设 $f(x)$ 连续，$phi(x)=integral_0^1 f(x t)dif t$，且 $lim_(x arrow 0)f(x)/x=A$（$A$ 为常数）. 求 $phi'(x)$ 并讨论 $phi'(x)$ 在 $x=0$ 处的连续性.
]

#ezexam.question(label: n => [1997 数二 2（2）])[
设在区间 $[a,b]$ 上 $f(x)>0$、$f'(x)<0$、$f''(x)>0$. 令 $S_1=integral_a^b f(x)dif x$、$S_2=f(b)(b-a)$、$S_3=1/2 [f(a)+f(b)](b-a)$，则（　）.
#choices[$S_1<S_2<S_3$][$S_2<S_3<S_1$][$S_3<S_1<S_2$][$S_2<S_1<S_3$]
]

#ezexam.question(label: n => [1997 数二 7])[
已知函数 $f(x)$ 连续，且 $lim_(x arrow 0)f(x)/x=2$. 设 $phi(x)=integral_0^1 f(x t)dif t$，求 $phi'(x)$，并讨论 $phi'(x)$ 的连续性.
]

#ezexam.question(label: n => [1998 数一 1（3）])[
设 $l$ 为椭圆 $x^2/4+y^2/3=1$，其周长记为 $a$，则 $integral.cont_l (2x y+3x^2+4y^2) dif s=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1998 数一 2（1）])[
设 $f(x)$ 连续，则 $frac(dif,dif x) integral_0^x t f(x^2-t^2) dif t=$ （　）.
#choices[$x f(x^2)$.][$-x f(x^2)$.][$2x f(x^2)$.][$-2x f(x^2)$.]
]

#ezexam.question(label: n => [1998 数二 1（4）])[
设 $f(x)$ 连续，则 $frac(dif,dif x) integral_0^x t f(x^2-t^2) dif t=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1999 数一 1（2）])[
$frac(dif,dif x)integral_0^x sin(x-t)^2 dif t=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2000 数一 9、数二 8])[
设函数 $f(x)$ 在 $[0,pi]$ 上连续，且 $integral_0^pi f(x)dif x=0$，$integral_0^pi f(x)cos x dif x=0$. 试证：在 $(0,pi)$ 内至少存在两个不同的点 $xi_1,xi_2$，使 $f(xi_1)=f(xi_2)=0$.
]

#ezexam.question(label: n => [2000 数三 8])[
设函数 $f(x)$ 在 $[0,pi]$ 上连续，且 $integral_0^pi f(x)dif x=0$，$integral_0^pi f(x)cos x dif x=0$. 试证明：在 $(0,pi)$ 内至少存在两个不同的点 $xi_1,xi_2$，使 $f(xi_1)=f(xi_2)=0$.
]

#ezexam.question(label: n => [2000 数二 11])[
函数 $f(x)$ 在 $[0,+infinity)$ 上可导，$f(0)=1$，且满足等式
$ f'(x)+f(x)-frac(1,x+1)integral_0^x f(t)dif t=0, $
（1）求导数 $f'(x)$；

（2）证明：当 $x>=0$ 时，成立不等式：$e^(-x)<=f(x)<=1$.
]

#ezexam.question(label: n => [2001 数一 1（3）])[
交换二次积分的积分次序：$integral_(-1)^0 dif y integral_2^(1-y) f(x,y)dif x=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2001 数三 7])[
设 $f(x)$ 在 $[0,1]$ 上连续，在 $(0,1)$ 内可导，且满足
$ f(1)=k integral_0^(1/k) x e^(1-x) f(x) dif x quad (k>1), $
证明至少存在一点 $xi in (0,1)$，使得 $f'(xi)=(1-xi^(-1))f(xi)$.
]

#ezexam.question(label: n => [2001 数四 7])[
设 $f(x)$ 在区间 $[0,1]$ 上连续，在 $(0,1)$ 内可导，且满足
$ f(1)=3integral_0^(1/3) e^(1-x^2) f(x) dif x, $
证明存在 $xi in (0,1)$，使得 $f'(xi)=2xi f(xi)$.
]

#ezexam.question(label: n => [2002 数三 8、数四 8])[
设函数 $f(x),g(x)$ 在 $[a,b]$ 上连续，且 $g(x)>0$. 利用闭区间上连续函数性质，证明存在一点 $xi in [a,b]$，使
$ integral_a^b f(x)g(x) dif x=f(xi)integral_a^b g(x) dif x. $
]

#ezexam.question(label: n => [2003 数二 2（5）])[
设 $I_1=integral_0^(pi/4) (tan x)/x dif x,I_2=integral_0^(pi/4) x/(tan x) dif x$，则（　）.
#choices[$I_1>I_2>1$.][$1>I_1>I_2$.][$I_2>I_1>1$.][$1>I_2>I_1$.]
]

#ezexam.question(label: n => [2003 数二 10])[
设函数 $f(x)$ 在闭区间 $[a,b]$ 上连续，在开区间 $(a,b)$ 内可导，且 $f'(x)>0$. 若极限 $lim_(x->a^+) f(2x-a)/(x-a)$ 存在，证明：

（1）在 $(a,b)$ 内 $f(x)>0$；

（2）在 $(a,b)$ 内存在点 $xi$，使
$ (b^2-a^2)/(integral_a^b f(x) dif x)=(2xi)/f(xi); $
（3）在 $(a,b)$ 内存在与（2）中 $xi$ 相异的点 $eta$，使
$ f'(eta)(b^2-a^2)=(2xi)/(xi-a) integral_a^b f(x) dif x. $
]

#ezexam.question(label: n => [2004 数三 17])[
设 $f(x),g(x)$ 在 $[a,b]$ 上连续，且满足
$ integral_a^x f(t)dif t>=integral_a^x g(t)dif t,quad x in [a,b), \
integral_a^b f(t)dif t=integral_a^b g(t)dif t. $
证明：$integral_a^b x f(x)dif x<=integral_a^b x g(x)dif x$.
]

#ezexam.question(label: n => [2005 数三 19、数四 19])[
设 $f(x),g(x)$ 在 $[0,1]$ 上的导数连续，且 $f(0)=0,f'(x)>=0,g'(x)>=0$. 证明：对任意 $a in [0,1]$，有
$ integral_0^a g(x)f'(x)dif x+integral_0^1 f(x)g'(x)dif x>=f(a)g(1). $
]

#ezexam.question(label: n => [2006 数一 8、数二 11])[
设 $f(x,y)$ 为连续函数，则 $integral_0^(pi/4)dif theta integral_0^1 f(r cos theta,r sin theta)r dif r$ 等于
#choices([$integral_0^(sqrt(2)/2)dif x integral_x^(sqrt(1-x^2))f(x,y)dif y$.],[$integral_0^(sqrt(2)/2)dif x integral_0^(sqrt(1-x^2))f(x,y)dif y$.],[$integral_0^(sqrt(2)/2)dif y integral_y^(sqrt(1-y^2))f(x,y)dif x$.],[$integral_0^(sqrt(2)/2)dif y integral_0^(sqrt(1-y^2))f(x,y)dif x$.])
]

#ezexam.question(label: n => [2006 数二 2])[
设函数 $f(x)=cases(1/x^3 integral_0^x sin(t^2)dif t & x!=0,a & x=0)$ 在 $x=0$ 处连续，则 $a=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2006 数四 9])[
设函数 $f(x),g(x)$ 在 $[0,1]$ 上连续，且 $f(x)<=g(x)$，则对任意的 $c in (0,1)$，必有
#choices([$integral_(1/2)^c f(x)dif x>=integral_(1/2)^c g(x)dif x$.],[$integral_(1/2)^c f(x)dif x<=integral_(1/2)^c g(x)dif x$.],[$integral_c^1 f(x)dif x>=integral_c^1 g(x)dif x$.],[$integral_c^1 f(x)dif x<=integral_c^1 g(x)dif x$.])
]

#ezexam.question(label: n => [2007 数一 3、数二 3、数三 3、数四 3])[
如下图，连续函数 $y=f(x)$ 在区间 $[-3,-2],[2,3]$ 上的图形分别是直径为1的上、下半圆周，在区间 $[-2,0],[0,2]$ 上的图形分别是直径为2的下、上半圆周. 设 $F(x)=integral_0^x f(t)dif t$，则下列结论正确的是
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 line((-3.4,0),(3.7,0),mark:(end:">"));line((0,-1.3),(0,1.6),mark:(end:">"))
 for (c,r,s) in ((-2.5,.5,1),(-1,1,-1),(1,1,1),(2.5,.5,-1)) {
  let pts=range(81).map(i=>{let t=i*180deg/80;(c - r*calc.cos(t),s*r*calc.sin(t))})
  line(..pts)
 }
 for i in (-3,-2,-1,1,2,3){content((i,-.1),[#i],anchor:"north")}
 content((-.1,-.1),$O$,anchor:"north-east");content((3.7,0),$x$,anchor:"north");content((0,1.6),$y$,anchor:"east")
})
#choices([$F(3)=-3/4 F(-2)$.],[$F(3)=5/4 F(2)$.],[$F(-3)=3/4 F(2)$.],[$F(-3)=-5/4 F(-2)$.])
]

#ezexam.question(label: n => [2007 数二 8、数三 4、数四 4])[
设函数 $f(x,y)$ 连续，则二次积分 $integral_(pi/2)^pi dif x integral_(sin x)^1 f(x,y)dif y$ 等于
#choices([$integral_0^1 dif y integral_(pi+arcsin y)^pi f(x,y)dif x$.],[$integral_0^1 dif y integral_(pi-arcsin y)^pi f(x,y)dif x$.],[$integral_0^1 dif y integral_(pi/2)^(pi+arcsin y) f(x,y)dif x$.],[$integral_0^1 dif y integral_(pi/2)^(pi-arcsin y) f(x,y)dif x$.])
]

#ezexam.question(label: n => [2007 数四 20])[
设函数 $f(x)$ 具有连续的一阶导数，且满足
$ f(x)=integral_0^x (x^2-t^2)f'(t)dif t+x^2, $
求 $f(x)$ 的表达式.
]

#ezexam.question(label: n => [2008 数三 1、数四 2])[
设函数 $f(x)$ 在区间 $[-1,1]$ 上连续，则 $x=0$ 是函数 $g(x)=(integral_0^x f(t)dif t)/x$ 的（　）.
#choices([跳跃间断点], [可去间断点], [无穷间断点], [振荡间断点])
]

#ezexam.question(label: n => [2008 数二 20])[
（Ⅰ）证明积分中值定理：若函数 $f(x)$ 在闭区间 $[a,b]$ 上连续，则至少存在一点 $eta in [a,b]$，使得 $integral_a^b f(x)dif x=f(eta)(b-a)$；

（Ⅱ）若函数 $phi(x)$ 具有二阶导数，且满足 $phi(2)>phi(1)$，$phi(2)>integral_2^3 phi(x)dif x$，则至少存在一点 $xi in (1,3)$，使得 $phi''(xi)<0$.
]

#ezexam.question(label: n => [2008 数四 11])[
$integral_1^e dif x integral_0^1 x^y ln x dif y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2008 数四 16])[
设函数 $f(x)=integral_0^1 abs(t(t-x))dif t$（$0<x<1$），求 $f(x)$ 的极值、单调区间及曲线 $y=f(x)$ 的凹凸区间.
]

#ezexam.question(label: n => [2009 数一 3、数二 6、数三 4])[
设函数 $y=f(x)$ 在区间 $[-1,3]$ 上的图形如下，则函数 $F(x)=integral_0^x f(t)dif t$ 的图形为
#import "@preview/cetz:0.5.2": canvas, draw
#canvas({
 import draw: *
 line((-1.3,0),(3.4,0),mark:(end:">"));line((0,-1.5),(0,2.7),mark:(end:">"))
 line((-1,1),(0,1));circle((0,1),radius:.04,fill:white)
 bezier((0,-1),(1,0),(.4,-.7),(.8,-.3));bezier((1,0),(2,2),(1.3,1.1),(1.6,1.7))
 line((2,0),(3,0));circle((2,0),radius:.04,fill:white)
 line((-1,0),(-1,1),stroke:(dash:"dashed"));line((2,0),(2,2),stroke:(dash:"dashed"))
 for i in (-1,1,2,3){content((i,-.15),[#i])}
 content((-.2,-.2),$O$);content((-.15,1),[1]);content((-.15,2),[2]);content((-.2,-1),[−1]);content((3.4,-.15),$x$);content((-.2,2.7),$f(x)$)
})
#let graph-option(k) = canvas({
 import draw: *
 scale(.7)
 line((-1.3,0),(3.4,0),mark:(end:">"));line((0,-1.3),(0,1.8),mark:(end:">"))
 let h=if k==2 {1} else {0}
 line((-1,if k==0 {1} else if k==2 {0} else {-1}),(0,h))
 bezier((0,h),(1,h - 0.75),(.45,h - 0.45),(.75,h - 0.85))
 bezier((1,h - 0.75),(2,if k==1 {.5} else if k==2 {1.5} else {.5}),(1.35,h - 0.7),(1.7,h + 0.05))
 if k==1 {line((2,0),(3,0));line((2,0),(2,.5),stroke:(dash:"dashed"))} else {line((2,if k==2 {1.5} else {.5}),(3,if k==2 {1.5} else {.5}))}
 for i in (-1,1,2,3){content((i,-.12),[#i])}
 content((-.15,-.15),$O$);content((3.4,-.1),$x$);content((-.2,1.8),$F(x)$)
})
#choices(columns: 2, box(graph-option(0)), box(graph-option(1)), box(graph-option(2)), box(graph-option(3)))
]

#ezexam.question(label: n => [2009 数三 3])[
使不等式 $integral_1^x (sin t)/t dif t>ln x$ 成立的 $x$ 的范围是
#choices([$(0,1)$.],[$(1,pi/2)$.],[$(pi/2,pi)$.],[$(pi,+infinity)$.])
]

#ezexam.question(label: n => [2009 数二 4])[
设函数 $f(x,y)$ 连续，则 $integral_1^2 dif x integral_x^2 f(x,y)dif y+integral_1^2 dif y integral_2^(4-y)f(x,y)dif x=$
#choices([$integral_1^2 dif x integral_1^(4-x)f(x,y)dif y$.],[$integral_1^2 dif x integral_x^(4-x)f(x,y)dif y$.],[$integral_1^2 dif y integral_1^(4-y)f(x,y)dif x$.],[$integral_1^2 dif y integral_y^2 f(x,y)dif x$.])
]

#ezexam.question(label: n => [2010 数一 16、数二 15])[
求函数 $f(x)=integral_1^(x^2)(x^2-t)e^(-t^2)dif t$ 的单调区间与极值.
]

#ezexam.question(label: n => [2010 数三 19])[
设函数 $f(x)$ 在 $[0,3]$ 上连续，在 $(0,3)$ 内存在二阶导数，且 $2f(0)=integral_0^2 f(x)dif x=f(2)+f(3)$.

（Ⅰ）证明存在 $eta in(0,2)$，使 $f(eta)=f(0)$；

（Ⅱ）证明存在 $xi in(0,3)$，使 $f''(xi)=0$.
]

#ezexam.question(label: n => [2011 数一 4、数二 6、数三 4])[
设 $I=integral_0^(pi/4)ln(sin x)dif x,J=integral_0^(pi/4)ln(cot x)dif x,K=integral_0^(pi/4)ln(cos x)dif x$，则 $I,J,K$ 的大小关系为
#choices([$I<J<K$.],[$I<K<J$.],[$J<I<K$.],[$K<I<J$.])
]

#ezexam.question(label: n => [2012 数一 4、数二 4])[
设 $I_k=integral_0^(k pi)e^(x^2)sin x dif x (k=1,2,3)$，则有
#choices([$I_1<I_2<I_3$.],[$I_3<I_2<I_1$.],[$I_2<I_3<I_1$.],[$I_2<I_1<I_3$.])
]

#ezexam.question(label: n => [2012 数三 3])[
设函数 $f(t)$ 连续，则二次积分 $integral_0^(pi/2)dif theta integral_(2cos theta)^2 f(r^2)r dif r=$
#choices([$integral_0^2 dif x integral_sqrt(2x-x^2)^sqrt(4-x^2)sqrt(x^2+y^2)f(x^2+y^2)dif y$.],[$integral_0^2 dif x integral_sqrt(2x-x^2)^sqrt(4-x^2)f(x^2+y^2)dif y$.],[$integral_0^2 dif y integral_(1+sqrt(1-y^2))^sqrt(4-y^2)sqrt(x^2+y^2)f(x^2+y^2)dif x$.],[$integral_0^2 dif y integral_(1+sqrt(1-y^2))^sqrt(4-y^2)f(x^2+y^2)dif x$.])
]

#ezexam.question(label: n => [2012 数二 19、数三 19])[
已知函数 $f(x)$ 满足方程 $f''(x)+f'(x)-2f(x)=0$ 及 $f''(x)+f(x)=2e^x$.

（Ⅰ）求 $f(x)$ 的表达式；

（Ⅱ）求曲线 $y=f(x^2)integral_0^x f(-t^2)dif t$ 的拐点.
]

#ezexam.question(label: n => [2013 数一 4])[
设 $L_1,L_2,L_3,L_4$ 分别为圆周 $x^2+y^2=1$、圆周 $x^2+y^2=2$、椭圆 $x^2+2y^2=2$ 和椭圆 $2x^2+y^2=2$，方向均为逆时针方向. 记 $I_i=integral_(L_i)(y+y^3/6)dif x+(2x-x^3/3)dif y$，则 $I_1,I_2,I_3,I_4$ 中最大的为
#choices([$I_1$.],[$I_2$.],[$I_3$.],[$I_4$.])
]

#ezexam.question(label: n => [2014 数一 3])[
设 $f(x,y)$ 是连续函数，则 $integral_0^1 dif y integral_(-sqrt(1-y^2))^(1-y)f(x,y)dif x=$
#choices([$integral_0^1 dif x integral_0^(x-1)f(x,y)dif y+integral_(-1)^0 dif x integral_0^(sqrt(1-x^2))f(x,y)dif y$.],[$integral_0^1 dif x integral_0^(1-x)f(x,y)dif y+integral_(-1)^0 dif x integral_(-sqrt(1-x^2))^0 f(x,y)dif y$.],[$integral_0^(pi/2)dif theta integral_0^(1/(cos theta+sin theta))f(r cos theta,r sin theta)dif r+integral_(pi/2)^pi dif theta integral_0^1 f(r cos theta,r sin theta)dif r$.],[$integral_0^(pi/2)dif theta integral_0^(1/(cos theta+sin theta))f(r cos theta,r sin theta)r dif r+integral_(pi/2)^pi dif theta integral_0^1 f(r cos theta,r sin theta)r dif r$.])
]

#ezexam.question(label: n => [2014 数一 4])[
若 $integral_(-pi)^pi(x-a_1 cos x-b_1 sin x)^2 dif x=min_(a,b in bold(upright(R))){integral_(-pi)^pi(x-a cos x-b sin x)^2 dif x}$，则 $a_1 cos x+b_1 sin x=$
#choices([$2sin x$.],[$2cos x$.],[$2pi sin x$.],[$2pi cos x$.])
]

#ezexam.question(label: n => [2014 数三 12])[
二次积分 $integral_0^1 dif y integral_y^1(e^(x^2)/x-e^(y^2))dif x=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2014 数二 19、数三 19])[
设函数 $f(x),g(x)$ 在区间 $[a,b]$ 上连续，且 $f(x)$ 单调增加，$0<=g(x)<=1$. 证明：

（Ⅰ）$0<=integral_a^x g(t)dif t<=x-a,x in [a,b]$；

（Ⅱ）$integral_a^(a+integral_a^b g(t)dif t)f(x)dif x<=integral_a^b f(x)g(x)dif x$.
]

#ezexam.question(label: n => [2015 数二 11、数三 10])[
设函数 $f(x)$ 连续，$phi(x)=integral_0^(x^2)x f(t)dif t$. 若 $phi(1)=1,phi'(1)=5$，则 $f(1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2015 数二 19])[
已知函数 $f(x)=integral_x^1 sqrt(1+t^2)dif t+integral_1^(x^2)sqrt(1+t)dif t$，求 $f(x)$ 零点的个数.
]

#ezexam.question(label: n => [2016 数三 18])[
设函数 $f(x)$ 连续，且满足
$ integral_0^x f(x-t)dif t=integral_0^x(x-t)f(t)dif t+e^(-x)-1, $
求 $f(x)$.
]

#ezexam.question(label: n => [2017 数二 2])[
设二阶可导函数 $f(x)$ 满足 $f(1)=f(-1)=1$，$f(0)=-1$，且 $f''(x)>0$，则（　）.
#choices([$integral_(-1)^1 f(x)dif x>0$],[$integral_(-1)^1 f(x)dif x<0$],[$integral_(-1)^0 f(x)dif x>integral_0^1 f(x)dif x$],[$integral_(-1)^0 f(x)dif x<integral_0^1 f(x)dif x$])
]

#ezexam.question(label: n => [2017 数二 13])[
$integral_0^1 dif y integral_y^1 tan x/x dif x=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2018 数一 4、数二 5、数三 3])[
设 $M=integral_(-pi/2)^(pi/2) (1+x)^2/(1+x^2) dif x$，$N=integral_(-pi/2)^(pi/2) (1+x)/e^x dif x$，$K=integral_(-pi/2)^(pi/2) (1+sqrt(cos x)) dif x$，则（　）.
#choices([$M>N>K$], [$M>K>N$], [$K>M>N$], [$K>N>M$])
]

#ezexam.question(label: n => [2018 数二 4、数三 2])[
设函数 $f(x)$ 在 $[0,1]$ 上二阶可导，且 $integral_0^1 f(x) dif x=0$，则（　）.
#choices([当 $f'(x)<0$ 时，$f(1/2)<0$.], [当 $f''(x)<0$ 时，$f(1/2)<0$.], [当 $f'(x)>0$ 时，$f(1/2)<0$.], [当 $f''(x)>0$ 时，$f(1/2)<0$.])
]

#ezexam.question(label: n => [2018 数二 6])[
$integral_(-1)^0 dif x integral_(-x)^(2-x^2) (1-x y) dif y+integral_0^1 dif x integral_x^(2-x^2) (1-x y) dif y=$（　）.
#choices([$5/3$], [$5/6$], [$7/3$], [$7/6$])
]

#ezexam.question(label: n => [2019 数一 18、数三 19])[
设 $a_n=integral_0^1 x^n sqrt(1-x^2)dif x$（$n=0,1,2,dots$）.

（1）证明：数列 $a_n$ 单调减少，且 $a_n=(n-1)/(n+2)a_(n-2)$（$n=2,3,dots$）；

（2）求 $lim_(n->infinity)a_n/a_(n-1)$.
]

#ezexam.question(label: n => [2019 数三 11])[
已知函数 $f(x)=integral_1^x sqrt(1+t^4)dif t$，则 $integral_0^1 x^3 f(x)dif x=$#fillin[].
]

#ezexam.question(label: n => [2019 数二 13])[
设函数 $f(x)=x integral_1^x (sin t^2)/t dif t$，则 $integral_0^1 f(x)dif x=$#fillin[].
]

#ezexam.question(label: n => [2019 数二 21])[
已知函数 $f(x)$ 在 $[0,1]$ 上具有二阶导数，且 $f(0)=0,f(1)=1$，$integral_0^1 f(x)dif x=1$. 证明：

（1）存在 $xi in (0,1)$，使得 $f'(xi)=0$；

（2）存在 $eta in (0,1)$，使得 $f''(eta)<-2$.
]

#ezexam.question(label: n => [2020 数一 1、数二 1])[
当 $x->0^+$ 时，下列无穷小量中最高阶的是（　）.
#choices([$integral_0^x(e^(t^2)-1)dif t$.],[$integral_0^x ln(1+sqrt(t^3))dif t$.],[$integral_0^(sin x)sin t^2 dif t$.],[$integral_0^(1-cos x)sqrt(sin^3 t)dif t$.])
]

#ezexam.question(label: n => [2020 数三 3])[
设奇函数 $f(x)$ 在 $(-infinity,+infinity)$ 上具有连续导数，则（　）.
#choices([$integral_0^x [cos f(t)+f'(t)]dif t$ 是奇函数.],[$integral_0^x [cos f(t)+f'(t)]dif t$ 是偶函数.],[$integral_0^x [cos f'(t)+f(t)]dif t$ 是奇函数.],[$integral_0^x [cos f'(t)+f(t)]dif t$ 是偶函数.])
]

#ezexam.question(label: n => [2020 数二 3])[
求 $integral_0^1 (arcsin sqrt(x))/sqrt(x(1-x))dif x=$（　）.
#choices([$pi^2/4$.],[$pi^2/8$.],[$pi/4$.],[$pi/8$.])
]

#ezexam.question(label: n => [2020 数二 10])[
求 $integral_0^1 dif y integral_(sqrt(y))^1 sqrt(x^3+1)dif x=$#fillin[].
]

#ezexam.question(label: n => [2020 数二 16])[
已知函数 $f(x)$ 连续且 $lim_(x->0)f(x)/x=1$，$g(x)=integral_0^1 f(x t)dif t$，求 $g'(x)$ 并证明 $g'(x)$ 在 $x=0$ 处连续.
]

#ezexam.question(label: n => [2020 数二 20])[
设函数 $f(x)=integral_1^x e^(t^2)dif t$.

（1）证明：存在 $xi in (1,2)$，使得 $f(xi)=(2-xi)e^(xi^2)$；

（2）证明：存在 $eta in (1,2)$，使得 $f(2)=ln 2 dot eta e^(eta^2)$.
]

#ezexam.question(label: n => [2021 数一 17、数二 17])[
求极限 $lim_(x->0)[(1+integral_0^x e^(t^2)dif t)/(e^x-1)-1/(sin x)]$.
]

#ezexam.question(label: n => [2021 数二 1、数三 1])[
当 $x->0$ 时，$integral_0^(x^2)(e^(t^3)-1)dif t$ 是 $x^7$ 的（　）.
#choices([低阶无穷小.],[等价无穷小.],[高阶无穷小.],[同阶但非等价无穷小.])
]

#ezexam.question(label: n => [2021 数三 12])[
求 $integral_(sqrt(5))^5 x/sqrt(abs(x^2-9))dif x=$#fillin[].
]

#ezexam.question(label: n => [2021 数二 14])[
已知函数 $f(t)=integral_1^(t^2)dif x integral_(sqrt(x))^t sin(x/y)dif y$，则 $f'(pi/2)=$#fillin[].
]

#ezexam.question(label: n => [2022 数一 4、数二 7、数三 4])[
已知 $I_1=integral_0^1 x/(2(1+cos x))dif x$，$I_2=integral_0^1 ln(1+x)/(1+cos x)dif x$，$I_3=integral_0^1 2x/(1+sin x)dif x$，则（　）.
#choices([$I_1<I_2<I_3$.],[$I_2<I_1<I_3$.],[$I_1<I_3<I_2$.],[$I_3<I_2<I_1$.])
]

#ezexam.question(label: n => [2022 数一 12])[
求 $integral_1^(e^2)(ln x)/sqrt(x)dif x=$#fillin[].
]

#ezexam.question(label: n => [2022 数一 20、数二 21])[
设函数 $f(x)$ 在 $(-infinity,+infinity)$ 内具有2阶连续导数. 证明：$f''(x)>=0$ 的充分必要条件是：对不同的实数 $a,b$，$f((a+b)/2)<=1/(b-a)integral_a^b f(x)dif x$.
]

#ezexam.question(label: n => [2022 数二 4、数三 3])[
设函数 $f(t)$ 连续，令 $F(x,y)=integral_0^(x-y)(x-y-t)f(t)dif t$，则（　）.
#choices([$F_x=F_y,F_(x x)=F_(y y)$.],[$F_x=F_y,F_(x x)=-F_(y y)$.],[$F_x=-F_y,F_(x x)=F_(y y)$.],[$F_x=-F_y,F_(x x)=-F_(y y)$.])
]

#ezexam.question(label: n => [2022 数三 12])[
求 $integral_0^2 (2x-4)/(x^2+2x+4)dif x=$#fillin[].
]

#ezexam.question(label: n => [2022 数二 2])[
求 $integral_0^2 dif y integral_y^2 y/sqrt(1+x^3)dif x=$（　）.
#choices([$sqrt(2)/6$.],[$1/3$.],[$sqrt(2)/3$.],[$2/3$.])
]

#ezexam.question(label: n => [2022 数二 13])[
求 $integral_0^1 (2x+3)/(x^2-x+1)dif x=$#fillin[].
]

#ezexam.question(label: n => [2023 数一 14、数二 15])[
设连续函数 $f(x)$ 满足 $f(x+2)-f(x)=x$，$integral_0^2 f(x)dif x=0$，则 $integral_1^3 f(x)dif x=$#fillin[].
]

#ezexam.question(label: n => [2024 数一 1])[
已知函数 $f(x)=integral_0^x e^(cos t) dif t$，$g(x)=integral_0^(sin x) e^(t^2) dif t$，则（　）.
#choices([$f(x)$ 是奇函数，$g(x)$ 是偶函数.],[$f(x)$ 是偶函数，$g(x)$ 是奇函数.],[$f(x)$ 与 $g(x)$ 均是奇函数.],[$f(x)$ 与 $g(x)$ 均是周期函数.])
]

#ezexam.question(label: n => [2024 数一 19、数二 21、数三 20])[
设函数 $f(x)$ 具有2阶导数，且 $f'(0)=f'(1)$，$abs(f''(x))<=1$. 证明：

（1）当 $x in (0,1)$ 时，$abs(f(x)-f(0)(1-x)-f(1)x)<=x(1-x)/2$；

（2）$abs(integral_0^1 f(x) dif x-(f(0)+f(1))/2)<=1/12$.
]

#ezexam.question(label: n => [2024 数三 2])[
设 $I=integral_a^(a+k pi) abs(sin x) dif x$，$k$ 为整数，则 $I$ 的值（　）.
#choices([只与 $a$ 有关.],[只与 $k$ 有关.],[与 $a,k$ 均有关.],[与 $a,k$ 均无关.])
]

#ezexam.question(label: n => [2024 数二 6、数三 3])[
设 $f(x,y)$ 是连续函数，则 $integral_(pi/6)^(pi/2) dif x integral_(sin x)^1 f(x,y) dif y=$（　）.
#choices([$integral_(1/2)^1 dif y integral_(pi/6)^(arcsin y) f(x,y) dif x$],[$integral_(1/2)^1 dif y integral_(arcsin y)^(pi/2) f(x,y) dif x$],[$integral_0^(1/2) dif y integral_(pi/6)^(arcsin y) f(x,y) dif x$],[$integral_0^(1/2) dif y integral_(arcsin y)^(pi/2) f(x,y) dif x$])
]

#ezexam.question(label: n => [2024 数三 11])[
当 $x->0$ 时，$integral_0^x ((1+t^2)sin t^2)/(1+cos^2 t) dif t$ 与 $x^k$ 是同阶无穷小，则 $k=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2024 数二 3])[
设函数 $f(x)=integral_0^(sin x) sin t^3 dif t$，$g(x)=integral_0^x f(t) dif t$，则（　）.
#choices([$f(x)$ 是奇函数，$g(x)$ 是奇函数.],[$f(x)$ 是奇函数，$g(x)$ 是偶函数.],[$f(x)$ 是偶函数，$g(x)$ 是偶函数.],[$f(x)$ 是偶函数，$g(x)$ 是奇函数.])
]

#ezexam.question(label: n => [2025 数一 1、数二 2、数三 2])[
已知函数 $f(x)=integral_0^x e^(t^2) sin t dif t$，$g(x)=integral_0^x e^(t^2) dif t dot sin^2 x$，则（　）.
#choices([$x=0$ 是 $f(x)$ 的极值点，也是 $g(x)$ 的极值点.],[$x=0$ 是 $f(x)$ 的极值点，$(0,0)$ 是曲线 $y=g(x)$ 的拐点.],[$x=0$ 是 $g(x)$ 的极值点，$(0,0)$ 是曲线 $y=f(x)$ 的拐点.],[$(0,0)$ 是曲线 $y=f(x)$ 的拐点，也是曲线 $y=g(x)$ 的拐点.])
]

#ezexam.question(label: n => [2025 数一 4、数二 5])[
设函数 $f(x,y)$ 连续，则 $integral_(-2)^2 dif x integral_(4-x^2)^4 f(x,y) dif y=$（　）.
#choices([$integral_0^4 [integral_(-2)^(-sqrt(4-y)) f(x,y) dif x+integral_(sqrt(4-y))^2 f(x,y) dif x] dif y$],[$integral_0^4 [integral_(-2)^(sqrt(4-y)) f(x,y) dif x+integral_(-sqrt(4-y))^2 f(x,y) dif x] dif y$],[$integral_0^4 [integral_(-2)^(-sqrt(4-y)) f(x,y) dif x+integral_2^(sqrt(4-y)) f(x,y) dif x] dif y$],[$2integral_0^4 dif y integral_(-sqrt(4-y))^2 f(x,y) dif x$])
]

#ezexam.question(label: n => [2025 数一 17、数二 17、数三 17])[
计算 $integral_0^1 1/((x+1)(x^2-2x+2)) dif x$.
]

#ezexam.question(label: n => [2025 数三 4])[
设函数 $f(x)$ 连续，则 $integral_0^1 dif y integral_0^y f(x) dif x=$（　）.
#choices([$integral_0^1 x f(x) dif x$],[$integral_0^1 (1+x)f(x) dif x$],[$integral_0^1 (x-1)f(x) dif x$],[$integral_0^1 (1-x)f(x) dif x$])
]

#ezexam.question(label: n => [2026 数一 20])[
设可导函数 $f(x)$ 严格单调递增且满足 $integral_(-1)^1 f(x) dif x=0$. 记 $a=integral_0^1 f(x) dif x$.

（1）证明 $a>0$；

（2）令 $F(x)=a(1-x^2)+integral_1^x f(t) dif t$，证明：存在 $xi in (-1,1)$，使得 $F''(xi)=0$.
]

#ezexam.question(label: n => [2026 数二 6、数三 3])[
已知函数 $f(x)=integral_1^(x^3) e^t/(1+t^2) dif t$，$f$ 的反函数为 $g$，则（　）.
#choices([$g(0)=1,g'(0)=3/2 e$.],[$g(0)=1,g'(0)=2/(3e)$.],[$g(1)=0,g'(1)=3/2 e$.],[$g(1)=0,g'(1)=2/(3e)$.])
]

#ezexam.question(label: n => [2026 数三 4])[
设 $t$ 时刻某证券的交易单价为 $p(t)$，某机构持有该证券的份额为 $q(t)$. 若该机构在 $t in [0,T]$ 持续购入一定份额该证券，则这些证券的平均购入价格为（　）.
#choices([$1/T integral_0^T p(t) dif t$],[$1/(q(T)-q(0)) integral_0^T p(t) dif t$],[$1/T integral_0^T p(t)q'(t) dif t$],[$1/(q(T)-q(0)) integral_0^T p(t)q'(t) dif t$])
]

#ezexam.question(label: n => [2026 数三 11])[
$integral_0^1 x(x-1)(x-1/2) dif x=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2026 数二 18、数三 18])[
已知函数 $g(x)$ 连续. 设 $f(x)=integral_0^(x^2) g(x t) dif t$，求 $f'(x)$ 的表达式，并判断 $f'(x)$ 在 $x=0$ 处的连续性.
]

#ezexam.question(label: n => [2026 数二 17])[
计算 $I=integral_(-1)^1 dif x integral_(abs(x))^(sqrt(2-x^2)) y sin sqrt(x^2+y^2) dif y$.
]
