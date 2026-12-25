#import "../../template.typ": collection
#show: collection.with(title: "随机变量及其分布分类汇编", subject: "随机变量及其分布")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：随机变量及其分布

#ezexam.question(label: n => [1987 数一 10])[
设随机变量 $X,Y$ 相互独立，其概率密度函数分别为
$ f_X(x)=cases(1 & 0<=x<=1,0 & "其他"), quad f_Y(y)=cases(e^(-y) & y>0,0 & y<=0). $
求 $Z=2X+Y$ 的概率密度函数.
]

#ezexam.question(label: n => [1987 数三 1（5）])[
连续型随机变量取任何给定值的概率均为零.（　）
]

#ezexam.question(label: n => [1987 数三 十五])[
设随机变量 $X$ 的概率分布为 $P(X=1)=0.2,P(X=2)=0.3,P(X=3)=0.5$，写出其分布函数 $F(x)$.
]

#ezexam.question(label: n => [1987 数四 1（5）])[
连续型随机变量取任何给定值的概率均为0.（　）
]

#ezexam.question(label: n => [1988 数一 12])[
设随机变量 $X$ 的概率密度函数为 $f_X(x)=1/(pi(1+x^2))$，求随机变量 $Y=1-root(3,X)$ 的概率密度函数 $f_Y(y)$.
]

#ezexam.question(label: n => [1988 数三 十五、数四 十四])[
设随机变量 $X$ 在区间 $(1,2)$ 上服从均匀分布，求 $Y=e^(2X)$ 的概率密度 $f(y)$.
]

#ezexam.question(label: n => [1988 数三 十六])[
某保险公司多年的资料统计表明，在索赔户中被盗索赔户占20%，在随意抽查的100家索赔户中被盗的索赔户数为随机变量 $X$，（1）写出 $X$ 的概率分布；（2）利用棣莫佛—拉普拉斯定理，求被盗的索赔户数不少于14户且不多于30户的概率的近似值. 附表
#table(columns: 8, stroke: 0.4pt, [$X$], [0], [0.5], [1], [1.5], [2], [2.5], [3], [$phi(x)$], [0.5], [0.692], [0.841], [0.933], [0.977], [0.994], [0.999])
]

#ezexam.question(label: n => [1989 数一 10（3）])[
若随机变量 $xi$ 在 $(1,6)$ 上服从均匀分布，则方程 $x^2+xi x+1=0$ 有实根的概率是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数三 1（4）、数四 1（5）])[
设随机变量 $X$ 的分布函数为
$ F(x)=cases(0 & x<0,A sin x & 0<=x<=pi/2,1 & x>pi/2), $
则 $P{abs(X)<pi/6}=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数三 11])[
设随机变量 $X$ 在 $[2,5]$ 上服从均匀分布，现在对 $X$ 进行三次独立观测，试求至少有两次观测值大于3的概率.
]

#ezexam.question(label: n => [1989 数四 1（4）])[
设随机变量 $X_1,X_2,X_3$ 相互独立，其中 $X_1$ 在 $[0,6]$ 上服从均匀分布，$X_2$ 服从正态分布 $N(0,2^2)$，$X_3$ 服从参数为 $lambda=3$ 的泊松分布，记 $Y=X_1-2X_2+3X_3$，则 $D(Y)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数四 10])[
某仪器装有三只独立工作的同型号电子元件，其寿命（单位：小时）都服从同一指数分布，分布密度为
$ f(x)=cases(1/600 e^(-x/600) & x>0,0 & x<=0). $
试求：在仪器使用的最初200小时内，至少有一只电子元件损坏的概率 $alpha$.
]

#ezexam.question(label: n => [1990 数一 10（1）])[
已知随机变量 $X$ 的概率密度函数
$ f(x)=1/2 e^(-abs(x)),-infinity<x<+infinity $
则 $X$ 的概率分布函数 $F(x)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1990 数三 2（5）])[
设随机变量 $X$ 和 $Y$ 相互独立，其概率分布为
#table(columns: 3, stroke: 0.4pt, [$m$], [$-1$], [$1$], [$P{X=m}$], [$1/2$], [$1/2$], [$P{Y=m}$], [$1/2$], [$1/2$])
则下列式子正确的是（　）.
#choices([$X=Y$],[$P{X=Y}=0$],[$P{X=Y}=1/2$],[$P{X=Y}=1$])
]

#ezexam.question(label: n => [1990 数四 1（5）])[
已知随机变量 $X tilde N(-3,1),Y tilde N(2,1)$，且 $X,Y$ 相互独立，设随机变量 $Z=X-2Y+7$，则 $Z tilde$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1991 数五 十四])[
在电源电压不超过200伏、在200～240伏和超过240伏三种情形下，某种电子元件损坏的概率分别为0.1、0.001和0.2. 假设电源电压 $X$ 服从正态分布 $N(220,25^2)$，试求：

（1）该电子元件损坏的概率 $alpha$；

（2）该电子元件损坏时，电源电压在200～240伏的概率 $beta$. 附表：
#table(columns: 9,
[$x$],[0.10],[0.20],[0.40],[0.60],[0.80],[1.00],[1.20],[1.40],
[$Phi(x)$],[0.540],[0.579],[0.655],[0.726],[0.788],[0.841],[0.885],[0.919])
表中 $Phi(x)$ 是标准正态分布函数.
]

#ezexam.question(label: n => [1991 数四 1（5）])[
设随机变量 $X$ 的分布函数为
$ F(x)=P(X<=x)=cases(0&x<-1,0.4&-1<=x<1,0.8&1<=x<3,1&x>=3). $
则 $X$ 的概率分布为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数一 11])[
设随机变量 $X$ 与 $Y$ 独立，$X$ 服从正态分布 $N(mu,sigma^2)$，$Y$ 服从 $[-pi,pi]$ 上的均匀分布，试求 $Z=X+Y$ 的概率分布密度（计算结果用标准正态分布函数 $Phi(x)$ 表示，其中 $Phi(x)=1/sqrt(2pi)integral_(-infinity)^x e^(-t^2/2)dif t$）.
]

#ezexam.question(label: n => [1992 数三 12、数四 十三])[
假设测量的随机误差 $X tilde N(0,10^2)$，试求100次独立重复测量中，至少有三次测量误差的绝对值大于19.6的概率 $alpha$，并利用泊松分布求出 $alpha$ 的近似值（要求小数点后取两位有效数字）.

［附表］
#table(columns: 9, stroke: 0.4pt, [$lambda$], [1], [2], [3], [4], [5], [6], [7], [$dots$], [$e^(-lambda)$], [0.368], [0.135], [0.050], [0.018], [0.007], [0.002], [0.001], [$dots$])
]

#ezexam.question(label: n => [1993 数五 2（5）])[
设随机变量 $X$ 与 $Y$ 均服从正态分布，$X∼N(mu,4^2)$，$Y∼N(mu,5^2)$；记 $p_1=P(X<=mu-4)$，$p_2=P(Y>=mu+5)$，则（　）.
#choices[对任何实数 $mu$，都有 $p_1=p_2$][对任何实数 $mu$，都有 $p_1<p_2$][只对 $mu$ 的个别值，才有 $p_1=p_2$][对任何实数 $mu$，都有 $p_1>p_2$]
]

#ezexam.question(label: n => [1993 数四 11、数五 11])[
假设一大型设备在任何长为 $t$ 的时间内发生故障的次数 $N(t)$ 服从参数为 $lambda t$ 的泊松分布.

（1）求相继两次故障之间时间间隔 $T$ 的概率分布；

（2）求在设备已经无故障工作8小时的情形下，再无故障运行8小时的概率 $Q$.
]

#ezexam.question(label: n => [1993 数四 2（5）])[
设随机变量 $X$ 的密度函数为 $phi(x)$，且 $phi(-x)=phi(x)$，$F(x)$ 是 $X$ 的分布函数，则对任意实数 $a$，有（　）.
#choices[$F(-a)=1-integral_0^a phi(x)dif x$][$F(-a)=1/2-integral_0^a phi(x)dif x$][$F(-a)=F(a)$][$F(-a)=2F(a)-1$]
]

#ezexam.question(label: n => [1994 数五 11])[
假设随机变量 $X$ 的概率密度为 $f(x)=cases(2x & quad 0<x<1,0 & quad "其他")$. 现对 $X$ 进行 $n$ 次独立重复观测，以 $V_n$ 表示观测值不大于0.1的次数. 试求随机变量 $V_n$ 的概率分布.
]

#ezexam.question(label: n => [1994 数四 1（5）])[
设随机变量 $X$ 的概率密度为 $f(x)=cases(2x & quad 0<x<1,0 & quad "其他")$，以 $Y$ 表示对 $X$ 的三次独立重复观察中事件 ${X<=1/2}$ 出现的次数，则 $P(Y=2)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1994 数四 11])[
假设随机变量 $X_1,X_2,X_3,X_4$ 相互独立，且同分布，$P(X_i=0)=0.6$、$P(X_i=1)=0.4$（$i=1,2,3,4$）. 求行列式 $X=det mat(X_1,X_2;X_3,X_4)$ 的概率分布.
]

#ezexam.question(label: n => [1995 数MBA 11])[
假设随机变量 $X$ 服从正态分布 $N(-2,1)$，求 $Y=1/2 X+1$ 的概率密度 $f(y)$.
]

#ezexam.question(label: n => [1995 数一 11])[
设随机变量 $X$ 的概率密度为 $f_X(x)=cases(e^(-x) & quad x>=0,0 & quad x<0)$，求随机变量 $Y=e^X$ 的概率密度 $f_Y(y)$.
]

#ezexam.question(label: n => [1995 数四 2（5）、数五 2（5）])[
设随机变量 $X$ 服从正态分布 $N(mu,sigma^2)$，则随 $sigma$ 的增大，概率 $P(abs(X-mu)<sigma)$（　）.
#choices[单调增大][单调减少][保持不变][增减不定]
]

#ezexam.question(label: n => [1995 数五 12])[
设随机变量 $X$ 服从参数为2的指数分布. 证明随机变量 $Y=1-e^(-2X)$ 服从区间 $(0,1)$ 上的均匀分布.
]

#ezexam.question(label: n => [1996 数五 12])[
假设一电路装有三个同种电气元件，其工作状态相互独立，且无故障工作时间都服从参数为 $lambda>0$ 的指数分布. 当三个元件都无故障时，电路正常工作，否则整个电路不能正常工作. 试求电路正常工作的时间 $T$ 的概率分布.
]

#ezexam.question(label: n => [1997 数三 2（5）])[
设两个随机变量 $X$ 与 $Y$ 相互独立且同分布：$P(X=-1)=P(Y=-1)=1/2$，$P(X=1)=P(Y=1)=1/2$. 则下列各式中成立的是（　）.
#choices[$P(X=Y)=1/2$][$P(X=Y)=1$][$P(X+Y=0)=1/4$][$P(X Y=1)=1/4$]
]

#ezexam.question(label: n => [1997 数三 11])[
假设随机变量 $X$ 的绝对值不大于1，$P(X=-1)=1/8$、$P(X=1)=1/4$；在事件 $-1<X<1$ 出现的条件下，$X$ 在 $(-1,1)$ 内的任一子区间上取值的条件概率与该子区间长度成正比. 试求 $X$ 的分布函数 $F(x)=P(X<=x)$.
]

#ezexam.question(label: n => [1997 数四 1（5）])[
设随机变量 $X$ 服从参数为 $(2,p)$ 的二项分布，随机变量 $Y$ 服从参数为 $(3,p)$ 的二项分布. 若 $P(X>=1)=5/9$，则 $P(Y>=1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1997 数四 11])[
假设随机变量 $X$ 的绝对值不大于1，$P(X=-1)=1/8$、$P(X=1)=1/4$；在事件 $-1<X<1$ 出现的条件下，$X$ 在 $(-1,1)$ 内的任一子区间上取值的条件概率与该子区间长度成正比. 试求：

（1）$X$ 的分布函数 $F(x)=P(X<=x)$；

（2）$X$ 取负值的概率 $p$.
]

#ezexam.question(label: n => [1998 数三 2（5）、数四 2（5）])[
设 $F_1 (x)$ 与 $F_2 (x)$ 分别为随机变量 $X_1$ 与 $X_2$ 的分布函数. 为使 $F(x)=a F_1 (x)-b F_2 (x)$ 是某一随机变量的分布函数，在下列给定的各组数值中应取（　）.
#choices[$a=frac(3,5),b=-frac(2,5)$.][$a=frac(2,3),b=frac(2,3)$.][$a=-frac(1,2),b=frac(3,2)$.][$a=frac(1,2),b=-frac(3,2)$.]
]

#ezexam.question(label: n => [1999 数一 2（5）])[
设两个相互独立的随机变量 $X$ 和 $Y$ 分别服从正态分布 $N(0,1)$ 和 $N(1,1)$，则（　）.
#choices[$P{X+Y<=0}=frac(1,2)$.][$P{X+Y<=1}=frac(1,2)$.][$P{X-Y<=0}=frac(1,2)$.][$P{X-Y<=1}=frac(1,2)$.]
]

#ezexam.question(label: n => [1999 数三 1（4）])[
在天平上重复称量一重为 $a$ 的物品，假设各次称量结果相互独立且同服从正态分布 $N(a,0.2^2)$. 若以 $overline(X)_n$ 表示 $n$ 次称量结果的算术平均值，则为使 $P{|overline(X)_n-a|<0.1}>=0.95$，$n$ 的最小值应不小于自然数 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1999 数三 2（5）、数四 2（5）])[
设随机变量 $X_i tilde mat(delim:"(",-1,0,1;frac(1,4),frac(1,2),frac(1,4))$（$i=1,2$），且满足 $P{X_1 X_2=0}=1$，则 $P{X_1=X_2}$ 等于（　）.
#choices[0.][$frac(1,4)$.][$frac(1,2)$.][1.]
]

#ezexam.question(label: n => [1999 数四 1（5）])[
设随机变量 $X$ 服从参数为 $lambda$ 的泊松（Poisson）分布，且已知 $E[(X-1)(X-2)]=1$，则 $lambda=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2000 数三 1（4）])[
设随机变量 $X$ 的概率密度为
$ f(x)=cases(frac(1,3) quad "若" x in [0,1],frac(2,9) quad "若" x in [3,6],0 quad "其他"). $
若 $k$ 使得 $P{X>=k}=frac(2,3)$，则 $k$ 的取值范围是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2000 数三 12])[
设 $A,B$ 是二随机事件；随机变量
$ X=cases(1 quad "若" A "出现",-1 quad "若" A "不出现"),quad Y=cases(1 quad "若" B "出现",-1 quad "若" B "不出现"), $
试证明随机变量 $X$ 和 $Y$ 不相关的充分必要条件是 $A$ 与 $B$ 相互独立.
]

#ezexam.question(label: n => [2002 数一 1（5）])[
设随机变量 $X$ 服从正态分布 $N(mu,sigma^2) (sigma>0)$，且二次方程 $y^2+4y+X=0$ 无实根的概率为 $1/2$，则 $mu=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2002 数一 2（5）])[
设 $X_1$ 和 $X_2$ 是任意两个相互独立的连续型随机变量，它们的概率密度分别为 $f_1(x)$ 和 $f_2(x)$，分布函数分别为 $F_1(x)$ 和 $F_2(x)$，则（　）.
#choices[$f_1(x)+f_2(x)$ 必为某一随机变量的概率密度.][$f_1(x)f_2(x)$ 必为某一随机变量的概率密度.][$F_1(x)+F_2(x)$ 必为某一随机变量的分布函数.][$F_1(x)F_2(x)$ 必为某一随机变量的分布函数.]
]

#ezexam.question(label: n => [2002 数三 2（5）])[
设随机变量 $X$ 和 $Y$ 都服从标准正态分布，则（　）.
#choices[$X+Y$ 服从正态分布.][$X^2+Y^2$ 服从 $chi^2$ 分布.][$X^2$ 和 $Y^2$ 都服从 $chi^2$ 分布.][$X^2/Y^2$ 服从 $F$ 分布.]
]

#ezexam.question(label: n => [2002 数四 2（4）])[
设 $X_1$ 和 $X_2$ 是任意两个相互独立的连续型随机变量，它们的概率密度分别为 $f_1(x)$ 和 $f_2(x)$，分布函数分别为 $F_1(x)$ 和 $F_2(x)$，则（　）.
#choices[$f_1(x)+f_2(x)$ 必为某一随机变量的概率密度.][$F_1(x)F_2(x)$ 必为某一随机变量的分布函数.][$F_1(x)+F_2(x)$ 必为某一随机变量的分布函数.][$f_1(x)f_2(x)$ 必为某一随机变量的概率密度.]
]

#ezexam.question(label: n => [2003 数一 2（6）])[
设随机变量 $X~t(n) (n>1),Y=1/X^2$，则（　）.
#choices[$Y~chi^2(n)$.][$Y~chi^2(n-1)$.][$Y~F(n,1)$.][$Y~F(1,n)$.]
]

#ezexam.question(label: n => [2003 数三 11、数四 11])[
设随机变量 $X$ 的概率密度为
$ f(x)=cases(1/(3 root(3,x^2)) & x in [1,8],0 & #text[其他]); $
$F(x)$ 是 $X$ 的分布函数. 求随机变量 $Y=F(X)$ 的分布函数.
]

#ezexam.question(label: n => [2003 数三 12])[
设随机变量 $X$ 与 $Y$ 独立，其中 $X$ 的概率分布为
$ X tilde mat(1,2;0.3,0.7), $
而 $Y$ 的概率密度为 $f(y)$，求随机变量 $U=X+Y$ 的概率密度 $g(u)$.
]

#ezexam.question(label: n => [2004 数一 13、数三 14])[
设随机变量 $X$ 服从正态分布 $N(0,1)$，对给定的 $alpha (0<alpha<1)$，数 $u_alpha$ 满足 $P{X>u_alpha}=alpha$. 若 $P{|X|<x}=alpha$，则 $x$ 等于
#choices([$u_(alpha/2)$.],[$u_(1-alpha/2)$.],[$u_((1-alpha)/2)$.],[$u_(1-alpha)$.])
]

#ezexam.question(label: n => [2004 数四 13])[
设随机变量 $X$ 服从正态分布 $N(0,1)$，对给定的 $alpha in (0,1)$，数 $u_alpha$ 满足 $P{X>u_alpha}=alpha$. 若 $P{|X|<x}=alpha$，则 $x$ 等于
#choices([$u_(alpha/2)$.],[$u_((1-alpha)/2)$.],[$u_(1-alpha/2)$.],[$u_(1-alpha)$.])
]

#ezexam.question(label: n => [2006 数一 6、数三 5、数四 6])[
设随机变量 $X$ 与 $Y$ 相互独立，且均服从区间 $[0,3]$ 上的均匀分布，则 $P{max{X,Y}<=1}=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2006 数一 14、数三 14、数四 14])[
设随机变量 $X$ 服从正态分布 $N(mu_1,sigma_1^2)$，$Y$ 服从正态分布 $N(mu_2,sigma_2^2)$，且 $P{|X-mu_1|<1}>P{|Y-mu_2|<1}$，则必有
#choices([$sigma_1<sigma_2$.],[$sigma_1>sigma_2$.],[$mu_1<mu_2$.],[$mu_1>mu_2$.])
]

#ezexam.question(label: n => [2008 数一 7、数三 7、数四 7])[
设随机变量 $X,Y$ 独立同分布，且 $X$ 的分布函数为 $F(x)$，则 $Z=max{X,Y}$ 的分布函数为（　）.
#choices([$F^2(x)$], [$F(x)F(y)$], [$1-[1-F(x)]^2$], [$[1-F(x)][1-F(y)]$])
]

#ezexam.question(label: n => [2008 数一 22、数三 22、数四 22])[
设随机变量 $X$ 与 $Y$ 相互独立，$X$ 的概率分布为 $P{X=i}=1/3$（$i=-1,0,1$），$Y$ 的概率密度为 $f_Y(y)=cases(1 & 0<=y<1,0 & "其他")$. 记 $Z=X+Y$.

（Ⅰ）求 $P{Z<=1/2 bar X=0}$；

（Ⅱ）求 $Z$ 的概率密度 $f_Z(z)$.
]

#ezexam.question(label: n => [2009 数一 8、数三 8])[
设随机变量 $X$ 与 $Y$ 相互独立，且 $X$ 服从标准正态分布 $N(0,1)$，$Y$ 的概率分布为 $P{Y=0}=P{Y=1}=1/2$. 记 $F_Z(z)$ 为随机变量 $Z=X Y$ 的分布函数，则函数 $F_Z(z)$ 的间断点个数为
#choices([0.],[1.],[2.],[3.])
]

#ezexam.question(label: n => [2010 数一 7、数三 7])[
设随机变量 $X$ 的分布函数 $F(x)=cases(0 quad x<0,1/2 quad 0<=x<1,1-e^(-x) quad x>=1)$，则 $P{X=1}=$
#choices([0.],[$1/2$.],[$1/2-e^(-1)$.],[$1-e^(-1)$.])
]

#ezexam.question(label: n => [2010 数一 8、数三 8])[
设 $f_1(x)$ 为标准正态分布的概率密度，$f_2(x)$ 为 $[-1,3]$ 上均匀分布的概率密度，若 $f(x)=cases(a f_1(x) quad x<=0,b f_2(x) quad x>0)(a>0,b>0)$ 为概率密度，则 $a,b$ 应满足
#choices([$2a+3b=4$.],[$3a+2b=4$.],[$a+b=1$.],[$a+b=2$.])
]

#ezexam.question(label: n => [2011 数一 7、数三 7])[
设 $F_1(x)$ 与 $F_2(x)$ 为两个分布函数，其相应的概率密度 $f_1(x)$ 与 $f_2(x)$ 是连续函数，则必为概率密度的是
#choices([$f_1(x)f_2(x)$.],[$2f_2(x)F_1(x)$.],[$f_1(x)F_2(x)$.],[$f_1(x)F_2(x)+f_2(x)F_1(x)$.])
]

#ezexam.question(label: n => [2012 数一 7])[
设随机变量 $X$ 与 $Y$ 相互独立，且分别服从参数为1与参数为4的指数分布，则 $P{X<Y}=$
#choices([$1/5$.],[$1/3$.],[$2/3$.],[$4/5$.])
]

#ezexam.question(label: n => [2012 数三 7])[
设随机变量 $X$ 与 $Y$ 相互独立，且都服从区间 $(0,1)$ 上的均匀分布，则 $P{X^2+Y^2<=1}=$
#choices([$1/4$.],[$1/2$.],[$pi/8$.],[$pi/4$.])
]

#ezexam.question(label: n => [2012 数三 23])[
设随机变量 $X$ 与 $Y$ 相互独立，且都服从参数为1的指数分布. 记 $U=max{X,Y},V=min{X,Y}$.

（Ⅰ）求 $V$ 的概率密度 $f_V(v)$；

（Ⅱ）求 $E(U+V)$.
]

#ezexam.question(label: n => [2013 数一 7、数三 7])[
设随机变量 $X_1,X_2,X_3$ 的分布分别为 $N(0,1),N(0,2^2),N(5,3^2)$，记 $p_i=P{-2<=X_i<=2}(i=1,2,3)$，则
#choices([$p_1>p_2>p_3$.],[$p_2>p_1>p_3$.],[$p_3>p_1>p_2$.],[$p_1>p_3>p_2$.])
]

#ezexam.question(label: n => [2013 数一 8])[
设随机变量 $X tilde.op t(n),Y tilde.op F(1,n)$，给定 $alpha (0<alpha<0.5)$，常数 $c$ 满足 $P{X>c}=alpha$，则 $P{Y>c^2}=$
#choices([$alpha$.],[$1-alpha$.],[$2alpha$.],[$1-2alpha$.])
]

#ezexam.question(label: n => [2013 数一 14])[
设随机变量 $Y$ 服从参数为1的指数分布，$a>0$，则 $P{Y<=a+1 bar Y>a}=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2013 数一 22])[
设随机变量 $X$ 的概率密度为 $f(x)=cases(x^2/9 & 0<x<3,0 & "其他")$，令 $Y=cases(2 & X<=1,X & 1<X<2,1 & X>=2)$.

（Ⅰ）求 $Y$ 的分布函数；

（Ⅱ）求概率 $P{X<=Y}$.
]

#ezexam.question(label: n => [2013 数三 8])[
设随机变量 $X$ 和 $Y$ 相互独立，且 $X$ 和 $Y$ 的概率分布分别为
#table(columns:5,[$X$],[0],[1],[2],[3],[$P$],[$1/2$],[$1/4$],[$1/8$],[$1/8$])
#table(columns:4,[$Y$],[$-1$],[0],[1],[$P$],[$1/3$],[$1/3$],[$1/3$])
则 $P{X+Y=2}=$
#choices([$1/12$.],[$1/8$.],[$1/6$.],[$1/2$.])
]

#ezexam.question(label: n => [2014 数一 22、数三 22])[
设随机变量 $X$ 的概率分布为 $P{X=1}=P{X=2}=1/2$，在给定 $X=i$ 的条件下，随机变量 $Y$ 服从均匀分布 $U(0,i)(i=1,2)$.

（Ⅰ）求 $Y$ 的分布函数 $F_Y(y)$；

（Ⅱ）求 $E Y$.
]

#ezexam.question(label: n => [2015 数一 22、数三 22])[
设随机变量 $X$ 的概率密度为
$ f(x)=cases(2^(-x)ln 2 & x>0,0 & x<=0). $
对 $X$ 进行独立重复的观测，直到第 2 个大于 3 的观测值出现时停止，记 $Y$ 为观测次数.

（Ⅰ）求 $Y$ 的概率分布；

（Ⅱ）求 $E Y$.
]

#ezexam.question(label: n => [2016 数一 7])[
设随机变量 $X tilde.op N(mu,sigma^2)$（$sigma>0$），记 $p=P{X<=mu+sigma^2}$，则
#choices([$p$ 随着 $mu$ 的增加而增加.], [$p$ 随着 $sigma$ 的增加而增加.], [$p$ 随着 $mu$ 的增加而减少.], [$p$ 随着 $sigma$ 的增加而减少.])
]

#ezexam.question(label: n => [2017 数一 22、数三 22])[
设随机变量 $X,Y$ 相互独立，且 $X$ 的概率分布为 $P{X=0}=P{X=2}=1/2$，$Y$ 的概率密度为 $f(y)=cases(2y&0<y<1,0&"其他")$.

（Ⅰ）求 $P{Y<=E Y}$；

（Ⅱ）求 $Z=X+Y$ 的概率密度.
]

#ezexam.question(label: n => [2018 数一 7、数三 7])[
设随机变量 $X$ 的概率密度 $f(x)$ 满足 $f(1+x)=f(1-x)$，且 $integral_0^2 f(x) dif x=0.6$，则 $P{X<0}=$（　）.
#choices([0.2], [0.3], [0.4], [0.5])
]

#ezexam.question(label: n => [2019 数一 8、数三 8])[
设随机变量 $X$ 与 $Y$ 相互独立，且都服从正态分布 $N(mu,sigma^2)$，则 $P{abs(X-Y)<1}$（　）.
#choices([与 $mu$ 无关，而与 $sigma$ 有关.],[与 $mu$ 有关，而与 $sigma$ 无关.],[与 $mu,sigma$ 都有关.],[与 $mu,sigma$ 都无关.])
]

#ezexam.question(label: n => [2019 数一 22、数三 22])[
设随机变量 $X$ 与 $Y$ 相互独立，$X$ 服从参数为1的指数分布，$Y$ 的概率分布为 $P{Y=-1}=p,P{Y=1}=1-p$（$0<p<1$）. 令 $Z=X Y$.

（1）求 $Z$ 的概率密度；

（2）$p$ 为何值时，$X$ 与 $Z$ 不相关？

（3）$X$ 与 $Z$ 是否相互独立？
]

#ezexam.question(label: n => [2020 数三 14])[
设随机变量 $X$ 的概率分布为 $P{X=k}=1/2^k$，$k=1,2,3,dots$. $Y$ 表示 $X$ 被3除的余数，则 $E Y=$#fillin[].
]

#ezexam.question(label: n => [2023 数一 16])[
设随机变量 $X$ 与 $Y$ 相互独立，且 $X~B(1,1/3)$，$Y~B(2,1/2)$，则 $P{X=Y}=$#fillin[].
]

#ezexam.question(label: n => [2024 数一 8])[
设随机变量 $X,Y$ 相互独立，且 $X$ 服从正态分布 $N(0,2)$，$Y$ 服从正态分布 $N(-2,2)$. 若 $P{2X+Y<a}=P{X>Y}$，则 $a=$（　）.
#choices([$-2-sqrt(10)$],[$-2+sqrt(10)$],[$-2-sqrt(6)$],[$-2+sqrt(6)$])
]

#ezexam.question(label: n => [2024 数一 10、数三 10])[
设随机变量 $X,Y$ 相互独立，且均服从参数为 $lambda$ 的指数分布. 令 $Z=abs(X-Y)$，则下列随机变量中与 $Z$ 同分布的是（　）.
#choices([$X+Y$],[$(X+Y)/2$],[$2X$],[$X$])
]

#ezexam.question(label: n => [2024 数三 9])[
设随机变量 $X,Y$ 相互独立，且 $X tilde N(0,2)$，$Y tilde N(-1,1)$. 记 $p_1=P{2X>Y}$，$p_2=P{X-2Y>1}$，则（　）.
#choices([$p_1>p_2>1/2$],[$p_2>p_1>1/2$],[$p_1<p_2<1/2$],[$p_2<p_1<1/2$])
]

#ezexam.question(label: n => [2025 数一 22])[
投保人的损失事件发生时，保险公司的赔付额 $Y$ 与投保人的损失额 $X$ 的关系为
$ Y=cases(0&X<=100,X-100&X>100). $
设损失事件发生时，投保人的损失额 $X$ 的概率密度为
$ f(x)=cases((2 times 100^2)/(100+x)^3&x>0,0&x<=0). $

（1）求 $P{Y>0}$ 及 $E Y$；

（2）这种损失事件在一年内发生的次数记为 $N$，保险公司在一年内就这种损失事件产生的理赔次数记为 $M$. 假设 $N$ 服从参数为8的泊松分布，在 $N=n$（$n>=1$）的条件下，$M$ 服从二项分布 $B(n,p)$，其中 $p=P{Y>0}$，求 $M$ 的概率分布.
]

#ezexam.question(label: n => [2025 数三 22])[
投保人的损失事件发生时，保险公司的赔付额 $Y$ 与投保人的损失额 $X$ 的关系为
$ Y=cases(0 & X<=100,X-100 & X>100). $
设损失事件发生时，投保人的损失额 $X$ 的概率密度为
$ f(x)=cases((2 times 100^2)/(100+x)^3 & x>0,0 & x<=0). $

（1）求 $P{Y>0}$ 及 $E Y$；

（2）这种损失事件在一年内发生的次数记为 $N$，保险公司在一年内就这种损失事件产生的理赔次数记为 $M$. 假设 $N$ 服从参数为8的泊松分布，在 $N=n$（$n>=1$）的条件下，$M$ 服从二项分布 $B(n,p)$，其中 $p=P{Y>0}$. 求 $M$ 的概率分布.
]

#ezexam.question(label: n => [2026 数一 8])[
设随机变量 $X tilde N(1,2)$. 令 $f(t)=E[(X+t)^2]$，则 $f(t)$ 的最小值点和最小值分别为（　）.
#choices([$1,2$.],[$1,4$.],[$-1,2$.],[$-1,4$.])
]

#ezexam.question(label: n => [2026 数一 10、数三 10])[
设随机变量 $X$ 的概率分布为 $P{X=k}=1/2^(k+1)+1/3^k$（$k=1,2,dots$），则对于正整数 $m,n$，有（　）.
#choices([$P{X>m+n|X>m}=P{X>m}$.],[$P{X>m+n|X>m}=P{X>n}$.],[$P{X>m+n|X>m}>P{X>m}$.],[$P{X>m+n|X>m}>P{X>n}$.])
]

#ezexam.question(label: n => [2026 数三 8])[
设随机变量 $X$ 和 $Y$ 独立同分布，$X$ 的概率密度为 $f(x)=cases(1/(1+x)^2 & x>0,0 & x<=0)$，则 $P{X Y<=1}=$（　）.
#choices([$3/4$],[$1/2$],[$1/3$],[$1/6$])
]
