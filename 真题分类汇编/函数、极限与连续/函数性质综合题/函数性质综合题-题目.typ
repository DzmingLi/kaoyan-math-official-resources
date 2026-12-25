#import "../../template.typ": collection
#show: collection.with(title: "函数性质综合题分类汇编", subject: "函数性质综合题")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：函数性质综合题

*复合、反函数与积分*

#ezexam.question(label: n => [1995 数三 3（3）])[
设 $f(x^2-1)=ln(x^2/(x^2-2))$，且 $f(phi(x))=ln x$，求 $integral phi(x)dif x$.
]

#ezexam.question(label: n => [1996 数三 5])[
设 $f(x)=cases(1-2x^2 & quad x<-1,x^3 & quad -1<=x<=2,12x-16 & quad x>2)$.

（1）写出反函数 $g(x)$ 的表达式；

（2）$g(x)$ 是否有间断点、不可导点？若有，指出这些点.
]

#ezexam.question(label: n => [2001 数二 6])[
设函数 $f(x)$ 在 $[0,+infinity)$ 上可导，$f(0)=0$，且其反函数为 $g(x)$. 若
$ integral_0^(f(x)) g(t) dif t=x^2 e^x, $
求 $f(x)$.
]

#ezexam.question(label: n => [2007 数二 17])[
设 $f(x)$ 是区间 $[0,pi/4]$ 上的单调、可导函数，且满足
$ integral_0^(f(x)) f^(-1)(t)dif t=integral_0^x t (cos t-sin t)/(sin t+cos t)dif t, $
其中 $f^(-1)$ 是 $f$ 的反函数，求 $f(x)$.
]

#ezexam.question(label: n => [2008 数三 10])[
设 $f(x+1/x)=(x+x^3)/(1+x^4)$，则 $integral_2^(2sqrt(2)) f(x)dif x=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2014 数二 20])[
设函数 $f(x)=x/(1+x),x in [0,1]$. 定义函数列：$f_1(x)=f(x),f_2(x)=f(f_1(x)),dots,f_n(x)=f(f_(n-1)(x)),dots$. 记 $S_n$ 是由曲线 $y=f_n(x)$、直线 $x=1$ 及 $x$ 轴所围平面图形的面积，求极限 $lim_(n->infinity)n S_n$.
]

*奇偶性、周期性与导数、积分*

#ezexam.question(label: n => [1993 数三 2（5）])[
若 $f(x)=-f(-x)$，在 $(0,+infinity)$ 内 $f'(x)>0$、$f''(x)>0$，则 $f(x)$ 在 $(-infinity,0)$ 内（　）.
#choices[$f'(x)<0,f''(x)<0$][$f'(x)<0,f''(x)>0$][$f'(x)>0,f''(x)<0$][$f'(x)>0,f''(x)>0$]
]

#ezexam.question(label: n => [1995 数四 8、数五 5])[
设 $f(x),g(x)$ 在区间 $[-a,a]$（$a>0$）上连续，$g(x)$ 为偶函数，且 $f(x)+f(-x)=A$（$A$ 为常数）.

（1）证明 $integral_(-a)^a f(x)g(x)dif x=A integral_0^a g(x)dif x$；

（2）利用（1）的结论计算 $integral_(-pi/2)^(pi/2)abs(sin x)arctan(e^x)dif x$.
]

#ezexam.question(label: n => [1997 数三 2（2）、数四 2（2）])[
若 $f(-x)=f(x)$（$-infinity<x<+infinity$），在 $(-infinity,0)$ 内 $f'(x)>0$ 且 $f''(x)<0$，则在 $(0,+infinity)$ 内有（　）.
#choices[$f'(x)>0,f''(x)<0$][$f'(x)>0,f''(x)>0$][$f'(x)<0,f''(x)<0$][$f'(x)<0,f''(x)>0$]
]

#ezexam.question(label: n => [1997 数四 7])[
设函数 $f(x)$ 在 $(-infinity,+infinity)$ 内连续，且 $F(x)=integral_0^x (x-2t)f(t)dif t$. 试证：

（1）若 $f(x)$ 为偶函数，则 $F(x)$ 也是偶函数；

（2）若 $f(x)$ 单调不增，则 $F(x)$ 单调不减.
]

#ezexam.question(label: n => [1998 数三 2（1）、数四 2（1）])[
设周期函数 $f(x)$ 在 $(-infinity,+infinity)$ 内可导，周期为4. 又 $lim_(x -> 0) frac(f(1)-f(1-x),2x)=-1$，则曲线 $y=f(x)$ 在点 $(5,f(5))$ 处的切线的斜率为（　）.
#choices[$frac(1,2)$.][0.][$-1$.][$-2$.]
]

#ezexam.question(label: n => [1999 数一 2（1）、数二 2（3）、数三 2（1）、数四 2（1）])[
设 $f(x)$ 是连续函数，$F(x)$ 是 $f(x)$ 的原函数，则（　）.
#choices[当 $f(x)$ 是奇函数时，$F(x)$ 必是偶函数.][当 $f(x)$ 是偶函数时，$F(x)$ 必是奇函数.][当 $f(x)$ 是周期函数时，$F(x)$ 必是周期函数.][当 $f(x)$ 是单调增函数时，$F(x)$ 必是单调增函数.]
]

#ezexam.question(label: n => [2000 数二 9])[
已知 $f(x)$ 是周期为5的连续函数，它在 $x=0$ 的某个邻域内满足关系式
$ f(1+sin x)-3f(1-sin x)=8x+alpha(x), $
其中 $alpha(x)$ 是当 $x->0$ 时比 $x$ 高阶的无穷小，且 $f(x)$ 在 $x=1$ 处可导，求曲线 $y=f(x)$ 在点 $(6,f(6))$ 处的切线方程.
]

#ezexam.question(label: n => [2002 数二 2（2）])[
设 $f(x)$ 为连续函数，则下列函数中必为偶函数的是（　）.
#choices[$integral_0^x f(t^2) dif t$.][$integral_0^x f^2(t) dif t$.][$integral_0^x t[f(t)-f(-t)] dif t$.][$integral_0^x t[f(t)+f(-t)] dif t$.]
]

#ezexam.question(label: n => [2002 数四 2（2）])[
设函数 $f(x)$ 连续，则在下列变上限定积分定义的函数中，必为偶函数的是（　）.
#choices[$integral_0^x t[f(t)+f(-t)] dif t$.][$integral_0^x t[f(t)-f(-t)] dif t$.][$integral_0^x f(t^2) dif t$.][$integral_0^x f^2(t) dif t$.]
]

#ezexam.question(label: n => [2004 数二 17])[
设 $f(x)=integral_x^(x+pi/2)|sin t|dif t$，

（Ⅰ）证明 $f(x)$ 是以 $pi$ 为周期的周期函数；

（Ⅱ）求 $f(x)$ 的值域.
]

#ezexam.question(label: n => [2005 数一 8、数二 8])[
设 $F(x)$ 是连续函数 $f(x)$ 的一个原函数，“$M<=>N$”表示“$M$ 的充分必要条件是 $N$”，则必有
#choices([$F(x)$ 是偶函数 $<=>$ $f(x)$ 是奇函数.],[$F(x)$ 是奇函数 $<=>$ $f(x)$ 是偶函数.],[$F(x)$ 是周期函数 $<=>$ $f(x)$ 是周期函数.],[$F(x)$ 是单调函数 $<=>$ $f(x)$ 是单调函数.])
]

#ezexam.question(label: n => [2006 数二 8])[
设 $f(x)$ 是奇函数，除 $x=0$ 外处处连续，$x=0$ 是其第一类间断点，则 $integral_0^x f(t)dif t$ 是
#choices[连续的奇函数.][连续的偶函数.][在 $x=0$ 间断的奇函数.][在 $x=0$ 间断的偶函数.]
]

#ezexam.question(label: n => [2008 数一 18])[
设 $f(x)$ 是连续函数，

（Ⅰ）利用定义证明函数 $F(x)=integral_0^x f(t)dif t$ 可导，且 $F'(x)=f(x)$；

（Ⅱ）当 $f(x)$ 是以2为周期的周期函数时，证明函数 $G(x)=2integral_0^x f(t)dif t-x integral_0^2 f(t)dif t$ 也是以2为周期的周期函数.
]

#ezexam.question(label: n => [2008 数三 18、数四 19])[
设 $f(x)$ 是周期为2的连续函数.

（Ⅰ）证明对任意的实数 $t$，有 $integral_t^(t+2) f(x)dif x=integral_0^2 f(x)dif x$；

（Ⅱ）证明 $G(x)=integral_0^x [2f(t)-integral_t^(t+2) f(s)dif s]dif t$ 是周期为2的周期函数.
]

#ezexam.question(label: n => [2008 数四 3])[
设 $f(x)$ 是连续的奇函数，$g(x)$ 是连续的偶函数，区域 $D={(x,y)bar 0<=x<=1,-sqrt(x)<=y<=sqrt(x)}$，则以下结论正确的是（　）.
#choices([$integral.double_D f(y)g(x)dif x dif y=0$], [$integral.double_D f(x)g(y)dif x dif y=0$], [$integral.double_D [f(x)+g(y)]dif x dif y=0$], [$integral.double_D [f(y)+g(x)]dif x dif y=0$])
]

#ezexam.question(label: n => [2014 数一 10、数二 10])[
设 $f(x)$ 是周期为4的可导奇函数，且 $f'(x)=2(x-1),x in [0,2]$，则 $f(7)=$#fillin(len: 4em)[].
]

*有界性与导数*

#ezexam.question(label: n => [2002 数一 2（3）、数二 2（4）])[
设函数 $y=f(x)$ 在 $(0,+infinity)$ 内有界且可导，则（　）.
#choices[当 $lim_(x->+infinity) f(x)=0$ 时，必有 $lim_(x->+infinity) f'(x)=0$.][当 $lim_(x->+infinity) f'(x)$ 存在时，必有 $lim_(x->+infinity) f'(x)=0$.][当 $lim_(x->0^+) f(x)=0$ 时，必有 $lim_(x->0^+) f'(x)=0$.][当 $lim_(x->0^+) f'(x)$ 存在时，必有 $lim_(x->0^+) f'(x)=0$.]
]

#ezexam.question(label: n => [2005 数三 11、数四 11])[
以下四个命题中，正确的是
#choices([若 $f'(x)$ 在 $(0,1)$ 内连续，则 $f(x)$ 在 $(0,1)$ 内有界.],[若 $f(x)$ 在 $(0,1)$ 内连续，则 $f(x)$ 在 $(0,1)$ 内有界.],[若 $f'(x)$ 在 $(0,1)$ 内有界，则 $f(x)$ 在 $(0,1)$ 内有界.],[若 $f(x)$ 在 $(0,1)$ 内有界，则 $f'(x)$ 在 $(0,1)$ 内有界.])
]

*单调性与导数、积分*

#ezexam.question(label: n => [1987 数二 5（1）])[
证明：设 $f(x)$ 在 $(a,b)$ 内可导，且 $f'(x)>0$，则 $f(x)$ 在 $(a,b)$ 内单调增加.
]

#ezexam.question(label: n => [1987 数四 1（2）])[
若 $f(x)$ 在 $(a,b)$ 内严格单调增加，则 $x in (a,b)$ 时，总有 $f'(x)>0$.（　）
]

#ezexam.question(label: n => [1991 数四 8])[
试证明函数 $f(x)=(1+1/x)^x$ 在区间 $(0,+infinity)$ 内单调增加.
]

#ezexam.question(label: n => [1993 数一 1（1）、数二 1（1）、数三 1（3）])[
函数 $F(x)=integral_1^x (2-1/sqrt(t))dif t$（$x>0$）的单调减少区间为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1994 数四 8])[
假设 $f(x)$ 在 $[a,infinity)$ 上连续，$f''(x)$ 在 $(a,infinity)$ 内存在且大于零，记 $F(x)=(f(x)-f(a))/(x-a)$（$x>a$）. 证明 $F(x)$ 在 $(a,infinity)$ 内单调增加.
]

#ezexam.question(label: n => [1995 数三 2（3）])[
设 $f(x)$ 在 $(-infinity,+infinity)$ 内可导，且对任意 $x_1>x_2$ 都有 $f(x_1)>f(x_2)$，则（　）.
#choices[对任意 $x$，$f'(x)>0$][对任意 $x$，$f'(-x)<=0$][函数 $f(-x)$ 单调增加][函数 $-f(-x)$ 单调增加]
]

#ezexam.question(label: n => [1997 数三 6])[
设函数 $f(x)$ 在 $[0,+infinity)$ 上连续、单调不减且 $f(0)>=0$. 试证函数
$ F(x)=cases(1/x integral_0^x t^n f(t)dif t & quad x>0,0 & quad x=0) $
在 $[0,+infinity)$ 上连续且单调不减，其中 $n>0$.
]

*补充题目*

#ezexam.question(label: n => [1987 数三 2（1）])[
下列函数在其定义域内连续的是（　）.
#choices([$f(x)=ln x+sin x$],[$f(x)=cases(sin x & x<=0,cos x & x>0)$],[$f(x)=cases(x+1 & x<0,0 & x=0,x-1 & x>0)$],[$f(x)=cases(1/sqrt(abs(x)) & x!=0,0 & x=0)$])
]

#ezexam.question(label: n => [1987 数四 2（1）])[
下列函数在其定义域内连续的是（　）.
#choices([$f(x)=1/x$],[$f(x)=cases(sin x & x<=0,cos x & x>0)$],[$f(x)=cases(x+1 & x<0,0 & x=0,x-1 & x>0)$],[$f(x)=cases(1/abs(x) & x!=0,0 & x=0)$])
]

#ezexam.question(label: n => [1988 数二 1（1）])[
设 $f(x)=cases(2x+a & x<=0,e^x(sin x+cos x) & x>0)$ 在 $(-infinity,+infinity)$ 内连续，则 $a=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数二 1（6）])[
设 $f(x)=cases(a+b x^2 & x<=0,(sin(b x))/x & x>0)$ 在 $x=0$ 处连续，则常数 $a$ 与 $b$ 应满足的关系是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数三 3])[
设函数 $f(x)=cases((ln cos(x-1))/(1-sin(pi/2 x)) & x!=1,1 & x=1)$，问函数 $f(x)$ 在 $x=1$ 处是否连续？若不连续，修改函数在 $x=1$ 处的定义使之连续.
]

#ezexam.question(label: n => [1994 数三 1（1）])[
若 $f(x)=cases((sin 2x+e^(2a x)-1)/x & quad x≠0,a & quad x=0)$ 在 $(-infinity,+infinity)$ 上连续，则 $a=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1995 数MBA 1（1）])[
设 $f(x)=cases(2ln(1+x)/x & quad x!=0,A & quad x=0)$ 在 $x=0$ 处连续，则 $A=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1995 数三 2（1）])[
设 $f(x)$ 和 $phi(x)$ 在 $(-infinity,+infinity)$ 内有定义，$f(x)$ 为连续函数，且 $f(x)≠0$，$phi(x)$ 有间断点，则（　）.
#choices[$phi(f(x))$ 必有间断点][$(phi(x))^2$ 必有间断点][$f(phi(x))$ 必有间断点][$phi(x)/f(x)$ 必有间断点]
]

#ezexam.question(label: n => [1997 数二 1（1）])[
已知 $f(x)=cases((cos x)^(x^(-2)) & quad x≠0,a & quad x=0)$ 在 $x=0$ 处连续，则 $a=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1998 数三 5、数四 6])[
设某酒厂有一批新酿的好酒，如果现在（假定 $t=0$）就售出，总收入为 $R_0$（元）. 如果窖藏起来待来日按陈酒价格出售，$t$ 年末总收入为
$ R=R_0 e^(frac(2,5)sqrt(t)). $
假定银行的年利率为 $r$，并以连续复利计息，试求窖藏多少年售出可使总收入的现值最大. 并求 $r=0.06$ 时的 $t$ 值.
]

#ezexam.question(label: n => [1998 数二 3])[
求函数 $f(x)=(1+x)^(frac(x,tan(x-frac(pi,4))))$ 在区间 $(0,2pi)$ 内的间断点，并判断其类型.
]

#ezexam.question(label: n => [2002 数二 1（1）])[
函数 $f(x)=cases((1-e^(tan x))/(arcsin(x/2)) & x>0,a e^(2x) & x<=0)$ 在 $x=0$ 处连续，则 $a=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2003 数三 3])[
设
$ f(x)=1/(pi x)+1/(sin pi x)-1/(pi(1-x)),x in [1/2,1). $
试补充定义 $f(1)$ 使得 $f(x)$ 在 $[1/2,1]$ 上连续.
]

#ezexam.question(label: n => [2003 数二 3])[
设函数
$ f(x)=cases(ln(1+a x^3)/(x-arcsin x) & x<0,6 & x=0,(e^(a x)+x^2-a x-1)/(x sin(x/4)) & x>0), $
问 $a$ 为何值时，$f(x)$ 在 $x=0$ 处连续；$a$ 为何值时，$x=0$ 是 $f(x)$ 的可去间断点？
]

#ezexam.question(label: n => [2003 数四 3])[
设 $f(x)=1/(sin pi x)-1/(pi x)-1/(pi(1-x)),x in (0,1/2]$，试补充定义 $f(0)$，使得 $f(x)$ 在 $[0,1/2]$ 上连续.
]

#ezexam.question(label: n => [2003 数四 7])[
设 $y=f(x)$ 是第一象限内连接点 $A(0,1),B(1,0)$ 的一段连续曲线，$M(x,y)$ 为该曲线上任意一点，点 $C$ 为 $M$ 在 $x$ 轴上的投影，$O$ 为坐标原点. 若梯形 $O C M A$ 的面积与曲边三角形 $C B M$ 的面积之和为 $x^3/6+1/3$，求 $f(x)$ 的表达式.
]

#ezexam.question(label: n => [2005 数三 7、数四 7])[
当 $a$ 取下列哪个值时，函数 $f(x)=2x^3-9x^2+12x-a$ 恰有两个不同的零点？
#choices[2.][4.][6.][8.]
]

#ezexam.question(label: n => [2005 数二 12])[
设 $f(x)=1/(e^(x/(x-1))-1)$，则
#choices([$x=0,x=1$ 都是 $f(x)$ 的第一类间断点.],[$x=0,x=1$ 都是 $f(x)$ 的第二类间断点.],[$x=0$ 是 $f(x)$ 的第一类间断点，$x=1$ 是 $f(x)$ 的第二类间断点.],[$x=0$ 是 $f(x)$ 的第二类间断点，$x=1$ 是 $f(x)$ 的第一类间断点.])
]

#ezexam.question(label: n => [2007 数二 2])[
函数 $f(x)=((e^(1/x)+e)tan x)/(x(e^(1/x)-e))$ 在 $[-pi,pi]$ 上的第一类间断点是 $x=$
#choices([0.],[1.],[$-pi/2$.],[$pi/2$.])
]

#ezexam.question(label: n => [2008 数三 9、数四 9])[
设函数 $f(x)=cases(x^2+1 & abs(x)<=c,2/abs(x) & abs(x)>c)$ 在 $(-infinity,+infinity)$ 内连续，则 $c=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2008 数二 4])[
设函数 $f(x)=ln abs(x)/abs(x-1) sin x$，则 $f(x)$ 有（　）.
#choices([1个可去间断点，1个跳跃间断点], [1个可去间断点，1个无穷间断点], [2个跳跃间断点], [2个无穷间断点])
]

#ezexam.question(label: n => [2009 数二 1、数三 1])[
函数 $f(x)=(x-x^3)/(sin pi x)$ 的可去间断点的个数为
#choices([1.],[2.],[3.],[无穷多个.])
]

#ezexam.question(label: n => [2010 数二 1])[
函数 $f(x)=(x^2-x)/(x^2-1)sqrt(1+1/x^2)$ 的无穷间断点的个数为
#choices([0.],[1.],[2.],[3.])
]

#ezexam.question(label: n => [2013 数三 2])[
函数 $f(x)=(|x|^2-1)/(x(x+1)ln |x|)$ 的可去间断点的个数为
#choices([0.],[1.],[2.],[3.])
]

#ezexam.question(label: n => [2014 数三 10])[
设 $D$ 是由曲线 $x y+1=0$ 与直线 $y+x=0$ 及 $y=2$ 围成的有界区域，则 $D$ 的面积为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2017 数一 1、数二 1、数三 1])[
若函数 $f(x)=cases((1-cos sqrt(x))/(a x)&x>0,b&x<=0)$ 在 $x=0$ 处连续，则（　）.
#choices([$a b=1/2$],[$a b=-1/2$],[$a b=0$],[$a b=2$])
]

#ezexam.question(label: n => [2017 数一 4、数二 6])[
甲、乙两人赛跑，计时开始时，甲在乙前方10（单位：m）处. 图中，实线表示甲的速度曲线 $v=v_1(t)$（单位：m/s），虚线表示乙的速度曲线 $v=v_2(t)$，三块阴影部分面积的数值依次为10、20、3. 计时开始后乙追上甲的时刻记为 $t_0$（单位：s），则（　）.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 line((-0.25,0),(7,0),mark:(end:">")); line((0,-0.3),(0,4.1),mark:(end:">"))
 content((-0.2,-0.2),$O$); content((7,-0.25),[t(s)]); content((0.8,4),[v(m/s)])
 for (x,l) in ((1,"5"),(2,"10"),(3,"15"),(4,"20"),(5,"25"),(6,"30")) {line((x,0),(x,0.08));content((x,-0.2),l)}
 // 三块有界阴影，曲线在 t=10、25 处相交.
 bezier((0,1.5),(2,1.8),(2/3,2.3),(4/3,2)); bezier((2,1.8),(5,3),(3,1),(4,1.1)); bezier((5,3),(6,3.7),(5+1/3,3.5),(5+2/3,3.6))
 bezier((0,1.5),(2,1.8),(2/3,0.7),(4/3,1.2),stroke:(dash:"dashed")); bezier((2,1.8),(5,3),(3,2.5),(4,2.8),stroke:(dash:"dashed")); line((5,3),(6,3.4),stroke:(dash:"dashed"))
 for x in (2,5,6) {line((x,0),(x,if x==2 {1.8} else if x==5 {3} else {3.7}),stroke:(dash:"dashed"))}
 for (pos,l) in (((1,2.35),"10"),((3.5,3.2),"20"),((5.7,3.0),"3")) {content(pos,l)}
 // 阴影用短竖线表示.
 for j in range(1,10) {let t=j/10; let x=2*t;let top=(1-t)*(1-t)*(1-t)*1.5+3*(1-t)*(1-t)*t*2.3+3*(1-t)*t*t*2+t*t*t*1.8;let bot=(1-t)*(1-t)*(1-t)*1.5+3*(1-t)*(1-t)*t*0.7+3*(1-t)*t*t*1.2+t*t*t*1.8;line((x,bot),(x,top),stroke:0.3pt)}
 for j in range(1,15) {let t=j/15;let x=2+3*t;let bot=(1-t)*(1-t)*(1-t)*1.8+3*(1-t)*(1-t)*t*1+3*(1-t)*t*t*1.1+t*t*t*3;let top=(1-t)*(1-t)*(1-t)*1.8+3*(1-t)*(1-t)*t*2.5+3*(1-t)*t*t*2.8+t*t*t*3;line((x,bot),(x,top),stroke:0.3pt)}
 for j in range(1,6) {let t=j/6;let x=5+t;line((x,3+0.4*t),(x,(1-t)*(1-t)*(1-t)*3+3*(1-t)*(1-t)*t*3.5+3*(1-t)*t*t*3.6+t*t*t*3.7),stroke:0.3pt)}
})
#choices([$t_0=10$],[$15<t_0<20$],[$t_0=25$],[$t_0>25$])
]

#ezexam.question(label: n => [2018 数二 3])[
设函数 $f(x)=cases(-1 & x<0,1 & x>=0)$，$g(x)=cases(2-a x & x<=-1,x & -1<x<0,x-b & x>=0)$，若 $f(x)+g(x)$ 在 $bold(upright(R))$ 上连续，则（　）.
#choices([$a=3,b=1$], [$a=3,b=2$], [$a=-3,b=1$], [$a=-3,b=2$])
]

#ezexam.question(label: n => [2020 数二 2、数三 2])[
函数 $f(x)=e^(1/(e^x-1))ln abs(1+x)/((e^x-1)(x-2))$ 的第二类间断点的个数为（　）.
#choices([$1$.],[$2$.],[$3$.],[$4$.])
]

#ezexam.question(label: n => [2021 数二 4、数三 3])[
设函数 $f(x)=a x-b ln x$（$a>0$）有2个零点，则 $b/a$ 的取值范围是（　）.
#choices([$(e,+infinity)$.],[$(0,e)$.],[$(0,1/e)$.],[$(1/e,+infinity)$.])
]

#ezexam.question(label: n => [2022 数二 15])[
已知曲线 $L$ 的极坐标方程为 $r=sin 3theta$（$0<=theta<=pi/3$），则 $L$ 围成有界区域的面积为#fillin[].
]

#ezexam.question(label: n => [2023 数三 14])[
设某公司在 $t$ 时刻的资产为 $f(t)$，从0时刻到 $t$ 时刻的平均资产等于 $f(t)/t-t$. 假设 $f(t)$ 连续且 $f(0)=0$，则 $f(t)=$#fillin[].
]

#ezexam.question(label: n => [2024 数二 1])[
函数 $f(x)=abs(x)^(1/((1-x)(x-2)))$ 的第一类间断点的个数是（　）.
#choices([3.],[2.],[1.],[0.])
]
