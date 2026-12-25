#import "../../template.typ": collection
#show: collection.with(title: "随机变量及其分布分类汇编", subject: "随机变量及其分布")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：随机变量及其分布

#ezexam.question(label: n => [1987 数一 10])[
设随机变量 $X,Y$ 相互独立，其概率密度函数分别为
$ f_X(x)=cases(1 & 0<=x<=1,0 & "其他"), quad f_Y(y)=cases(e^(-y) & y>0,0 & y<=0). $
求 $Z=2X+Y$ 的概率密度函数.
#ezexam.solution(show-number: false)[
*解法一* 由于 $X$ 与 $Y$ 相互独立，所以 $(X,Y)$ 的概率密度函数为
$ f(x,y)=f_X(x)f_Y(y)=cases(e^(-y) & 0<=x<=1 comma y>0,0 & "其他"). $
使 $f(x,y)>0$ 的区域 $G$ 见图中带阴影的部分. $Z$ 的分布函数为
$ F_Z(z)=P{2X+Y<=z}=integral.double_(2x+y<=z) f(x,y)dif x dif y. $
使 $F_Z(z)>0$ 的积分区域是区域 $G$ 与下半平面 $2x+y<=z$ 的交（记为 $G_z$）. 有三种情况：
（1）当 $z<=0$ 时，$G_z$ 是空集，所以 $F_Z(z)=0$.
（2）当 $0<frac(z,2)<=1$ 时，$G_z$ 是三角形区域，所以
$ F_Z(z)=integral_0^(z/2)dif x integral_0^(z-2x)e^(-y)dif y=frac(z,2)-frac(1,2)(1-e^(-z)). $
（3）当 $frac(z,2)>1$ 时，$G_z$ 是梯形区域，因此
$ F_Z(z)=integral_0^1 dif x integral_0^(z-2x)e^(-y)dif y=1-frac(1,2)(e^2-1)e^(-z). $
故所求密度函数
$ f_Z(z)=F'_Z(z)=cases(0 & z<=0,frac(1,2)(1-e^(-z)) & 0<z<=2,frac(1,2)(e^2-1)e^(-z) & z>2). $
#align(center)[#image("assets/1987-数一-1987-数学一-概率区域.svg", width: 45mm)]
*解法二* 利用卷积公式. 由 $X,Y$ 相互独立，从而 $Z$ 的密度函数为
$ f_Z(z)&=integral_(-infinity)^infinity f_X(x)f_Y(z-2x)dif x=integral_0^1 f_Y(z-2x)dif x \
&=#box($ cases(0 & z<=0,integral_0^(z/2)e^(-(z-2x))dif x & 0<z<=2,integral_0^1 e^(-(z-2x))dif x & z>2) $) \
&=#box($ cases(0 & z<=0,frac(1,2)(1-e^(-z)) & 0<z<=2,frac(1,2)(e^2-1)e^(-z) & z>2) $). $
]
]

#ezexam.question(label: n => [1987 数三 1（5）])[
连续型随机变量取任何给定值的概率均为零.（　）
#ezexam.solution(show-number: false)[
设连续型随机变量 $X$ 的分布函数为 $F(x)$，则对任意实数 $a$，$Delta x>0$，有
$ 0<=P(X=a)<=P(a-Delta x<X<=a)=F(a)-F(a-Delta x). $
由 $F(x)$ 连续性可知，$lim_(Delta x->0) F(a-Delta x)=F(a)$. 从而上式右端趋于0，即有 $P(X=a)=0$. 注　这是个简单但很重要的结论.
]
]

#ezexam.question(label: n => [1987 数三 十五])[
设随机变量 $X$ 的概率分布为 $P(X=1)=0.2,P(X=2)=0.3,P(X=3)=0.5$，写出其分布函数 $F(x)$.
#ezexam.solution(show-number: false)[
由题设，当 $x<1$ 时，$F(x)=P(X<=x)=0$；

$1<=x<2$ 时，$F(x)=P(X<=x)=P(X=1)=0.2$；

$2<=x<3$ 时，$F(x)=P(X<=x)=P(X=1)+P(X=2)=0.5$；

$x>=3$ 时，$F(x)=P(X<=x)=P(X=1)+P(X=2)+P(X=3)=1$. 故分布函数
$ F(x)=cases(0 & x<1,0.2 & 1<=x<2,0.5 & 2<=x<3,1 & x>=3). $
]
]

#ezexam.question(label: n => [1987 数四 1（5）])[
连续型随机变量取任何给定值的概率均为0.（　）
#ezexam.solution(show-number: false)[
设连续型随机变量 $X$ 的分布函数为 $F(x)$，则对任意实数 $a$，$Delta x>0$，有
$ 0<=P(X=a)<=P(a-Delta x<X<=a)=F(a)-F(a-Delta x). $
由 $F(x)$ 连续性可知，$lim_(Delta x->0) F(a-Delta x)=F(a)$. 从而上式右端趋于0，即有 $P(X=a)=0$.
]
]

#ezexam.question(label: n => [1988 数一 12])[
设随机变量 $X$ 的概率密度函数为 $f_X(x)=1/(pi(1+x^2))$，求随机变量 $Y=1-root(3,X)$ 的概率密度函数 $f_Y(y)$.
#ezexam.solution(show-number: false)[
*解法一（分布函数法）* 对任意 $y in (-infinity,+infinity)$，随机变量 $Y$ 的分布函数为
$ F_Y(y)&=P(Y<=y)=P(1-root(3,X)<=y)=P(X>=(1-y)^3) \
&=integral_((1-y)^3)^(+infinity)frac(1,pi(1+x^2))dif x. $
从而
$ f_Y(y)=F'_Y(y)=frac(3(1-y)^2,pi(1+(1-y)^6)). $
*解法二（公式法）* 设 $y=g(x)=1-root(3,x)$，其反函数为 $x=h(y)=(1-y)^3,h'(y)=-3(1-y)^2$. 从而对任意 $y in (-infinity,+infinity)$，
$ f_Y(y)=f_X(h(y))|h'(y)|=frac(3(1-y)^2,pi(1+(1-y)^6)). $
]
]

#ezexam.question(label: n => [1988 数三 十五、数四 十四])[
设随机变量 $X$ 在区间 $(1,2)$ 上服从均匀分布，求 $Y=e^(2X)$ 的概率密度 $f(y)$.
#ezexam.solution(show-number: false)[
*解法一（分布函数法）* 由题设可知 $X$ 的密度函数为 $f_X(x)=cases(1 & 1<x<2,0 & "其他")$. 对任意实数，定义 $Y$ 的分布函数为 $F_Y(y)=P(Y<=y)=P(e^(2X)<=y)$. 当 $y<=e^2$ 时，$F_Y(y)=P(e^(2X)<=y)=0$；当 $e^2<y<e^4$ 时，
$ F_Y(y)&=P(e^(2X)<=y)=P(X<=frac(1,2)ln y) \
&=integral_(-infinity)^(frac(1,2)ln y)f_X(x)dif x=integral_1^(frac(1,2)ln y)dif x=frac(1,2)ln y-1. $
当 $y>=e^4$ 时，$F_Y(y)=P(Y<=y)=1$. 从而
$ F_Y(y)=cases(0 & y<=e^2,frac(1,2)ln y-1 & e^2<y<e^4,1 & y>=e^4). $
于是 $f_Y(y)=F'_Y(y)=cases(frac(1,2y) & e^2<y<e^4,0 & "其他")$.
*解法二（公式法）* $X$ 的密度函数为 $p(x)=cases(1 & 1<x<2,0 & "其他")$. 设 $y=g(x)=e^(2x)$，其反函数 $x=h(y)=frac(1,2)ln y,h'(y)=frac(1,2y)$.
$ alpha=min{g(1),g(2)}=e^2,quad beta=max{g(1),g(2)}=e^4. $
于是
$ f_Y(y)=cases(p(h(y))|h'(y)| & alpha<y<beta,0 & "其他")=cases(frac(1,2y) & e^2<y<e^4,0 & "其他"). $
]
]

#ezexam.question(label: n => [1988 数三 十六])[
某保险公司多年的资料统计表明，在索赔户中被盗索赔户占20%，在随意抽查的100家索赔户中被盗的索赔户数为随机变量 $X$，（1）写出 $X$ 的概率分布；（2）利用棣莫佛—拉普拉斯定理，求被盗的索赔户数不少于14户且不多于30户的概率的近似值. 附表
#table(columns: 8, stroke: 0.4pt, [$X$], [0], [0.5], [1], [1.5], [2], [2.5], [3], [$phi(x)$], [0.5], [0.692], [0.841], [0.933], [0.977], [0.994], [0.999])
#ezexam.solution(show-number: false)[
（1）设 $A=$“抽查到被盗索赔户”，则 $p=P(A)=0.2$. 由题意，$X tilde B(n,p)=B(100,0.2)$. 因此分布律为
$ P{X=k}=binom(100,k)0.2^k 0.8^(100-k),quad k=0,1,...,100. $
（2）$E(X)=n p=20,D(X)=n p(1-p)=16$. 根据棣莫佛—拉普拉斯定理，
$ P{14<=X<=30}&=P{frac(14-20,4)<=frac(X-20,4)<=frac(30-20,4)} \
&=P{-1.5<=frac(X-20,4)<=2.5} approx Phi(2.5)-Phi(-1.5) \
&=Phi(2.5)-[1-Phi(1.5)] \
&=0.994-1+0.933=0.927. $
]
]

#ezexam.question(label: n => [1989 数一 10（3）])[
若随机变量 $xi$ 在 $(1,6)$ 上服从均匀分布，则方程 $x^2+xi x+1=0$ 有实根的概率是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$xi$ 的密度在 $(1,6)$ 内为 $frac(1,5)$，在其余处为 $0$. 方程有实根当且仅当 $xi^2-4>=0$，即 $|xi|>=2$. 故所求概率为
$ P{2<=xi<6}=integral_2^6 frac(1,5)dif u=0.8. $
]
]

#ezexam.question(label: n => [1989 数三 1（4）、数四 1（5）])[
设随机变量 $X$ 的分布函数为
$ F(x)=cases(0 & x<0,A sin x & 0<=x<=pi/2,1 & x>pi/2), $
则 $P{abs(X)<pi/6}=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由分布函数的右连续性，$F(pi/2+0)=F(pi/2)$，得 $A sin(pi/2)=1$，即 $A=1$.
$F(x)$ 在实数轴上连续，所以 $P{X=pi/6}=0$. 因而
$ P{|X|<pi/6}&=P{-pi/6<X<pi/6} \
&=P{-pi/6<X<=pi/6}-P{X=pi/6} \
&=F(pi/6)-F(-pi/6)=sin(pi/6)-0=1/2. $
]
]

#ezexam.question(label: n => [1989 数三 11])[
设随机变量 $X$ 在 $[2,5]$ 上服从均匀分布，现在对 $X$ 进行三次独立观测，试求至少有两次观测值大于3的概率.
#ezexam.solution(show-number: false)[
$X$ 的概率密度为 $f_X(x)=cases(1/3 & 2<=x<=5,0 & "其他")$. 设事件 $A={X>3}$，则 $p=P(A)=integral_3^5 frac(1,3)dif x=2/3$. 以 $Y$ 表示三次独立观测中事件 $A$ 发生的次数，则 $Y~B(3,2/3)$，所以
$ P{Y>=2}=binom(3,2)(2/3)^2(1/3)+binom(3,3)(2/3)^3=20/27. $
]
]

#ezexam.question(label: n => [1989 数四 1（4）])[
设随机变量 $X_1,X_2,X_3$ 相互独立，其中 $X_1$ 在 $[0,6]$ 上服从均匀分布，$X_2$ 服从正态分布 $N(0,2^2)$，$X_3$ 服从参数为 $lambda=3$ 的泊松分布，记 $Y=X_1-2X_2+3X_3$，则 $D(Y)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由题设可知，$D(X_1)=6^2/12=3,D(X_2)=4,D(X_3)=3$. 又因为 $X_1,X_2,X_3$ 相互独立，所以
$ D(Y)=D(X_1-2X_2+3X_3)=3+4times 4+9times 3=46. $
]
]

#ezexam.question(label: n => [1989 数四 10])[
某仪器装有三只独立工作的同型号电子元件，其寿命（单位：小时）都服从同一指数分布，分布密度为
$ f(x)=cases(1/600 e^(-x/600) & x>0,0 & x<=0). $
试求：在仪器使用的最初200小时内，至少有一只电子元件损坏的概率 $alpha$.
#ezexam.solution(show-number: false)[
解法一：设电子元件的寿命为 $X$，又设最初 $200$ 小时内有 $Y$ 只电子元件损坏，则 $Y~B(3,p)$，其中
$ p=P{X<=200}=integral_0^200 frac(1,600)e^(-x/600)dif x=-e^(-x/600)|_0^200=1-e^(-1/3). $
所求概率为
$ alpha=P{Y>=1}=1-P{Y=0}=1-binom(3,0)p^0(1-p)^3=1-(e^(-1/3))^3=1-e^(-1). $
解法二：设 $A_i$ 表示“最初 $200$ 小时内第 $i$ 只电子元件损坏”，$i=1,2,3$. 三个事件相互独立. 设 $X_i$ 为第 $i$ 只元件的寿命，则
$ P(overline(A_i))=P{X_i>200}=integral_200^infinity frac(1,600)e^(-x/600)dif x=e^(-1/3). $
#block(breakable:false)[
故至少有一只电子元件损坏的概率为
$ alpha=P(A_1 union A_2 union A_3)=1-P(overline(A_1)overline(A_2)overline(A_3))=1-P(overline(A_1))P(overline(A_2))P(overline(A_3))=1-e^(-1). $
]
]
]

#ezexam.question(label: n => [1990 数一 10（1）])[
已知随机变量 $X$ 的概率密度函数
$ f(x)=1/2 e^(-abs(x)),-infinity<x<+infinity $
则 $X$ 的概率分布函数 $F(x)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由题设，
$ f(x)=cases(frac(1,2)e^x & x<0,frac(1,2)e^(-x) & x>=0). $
又 $F(x)=integral_(-infinity)^x f(t)dif t$，所以当 $x<0$ 时，
$ F(x)=integral_(-infinity)^x frac(1,2)e^t dif t=frac(1,2)e^x; $
当 $x>=0$ 时，
$ F(x)=integral_(-infinity)^0 frac(1,2)e^t dif t+integral_0^x frac(1,2)e^(-t)dif t=1-frac(1,2)e^(-x). $
]
]

#ezexam.question(label: n => [1990 数三 2（5）])[
设随机变量 $X$ 和 $Y$ 相互独立，其概率分布为
#table(columns: 3, stroke: 0.4pt, [$m$], [$-1$], [$1$], [$P{X=m}$], [$1/2$], [$1/2$], [$P{Y=m}$], [$1/2$], [$1/2$])
则下列式子正确的是（　）.
#choices([$X=Y$],[$P{X=Y}=0$],[$P{X=Y}=1/2$],[$P{X=Y}=1$])
#ezexam.solution(show-number: false)[
$X,Y$ 可以取不同的值，也可以取相同的值，排除 A、D、B，故选 C. 事实上，由独立性，
$ P{X=Y}&=P{X=-1,Y=-1}+P{X=1,Y=1} \
&=P{X=-1}P{Y=-1}+P{X=1}P{Y=1}=frac(1,2). $
]
]

#ezexam.question(label: n => [1990 数四 1（5）])[
已知随机变量 $X tilde N(-3,1),Y tilde N(2,1)$，且 $X,Y$ 相互独立，设随机变量 $Z=X-2Y+7$，则 $Z tilde$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由题设 $X~N(-3,1),Y~N(2,1)$，且 $X,Y$ 相互独立，所以它们的线性组合 $Z=X-2Y+7$ 也服从正态分布. 又
$ E Z=E X-2E Y+7=-3-2times 2+7=0, $
$ D Z=D X+4D Y=1+4=5. $
故 $Z~N(0,5)$.
]
]

#ezexam.question(label: n => [1991 数五 十四])[
在电源电压不超过200伏、在200～240伏和超过240伏三种情形下，某种电子元件损坏的概率分别为0.1、0.001和0.2. 假设电源电压 $X$ 服从正态分布 $N(220,25^2)$，试求：

（1）该电子元件损坏的概率 $alpha$；

（2）该电子元件损坏时，电源电压在200～240伏的概率 $beta$. 附表：
#table(columns: 9,
[$x$],[0.10],[0.20],[0.40],[0.60],[0.80],[1.00],[1.20],[1.40],
[$Phi(x)$],[0.540],[0.579],[0.655],[0.726],[0.788],[0.841],[0.885],[0.919])
表中 $Phi(x)$ 是标准正态分布函数.
#ezexam.solution(show-number: false)[
令 $A_1,A_2,A_3$ 分别表示电压处于三个区间的事件，$B$ 表示元件损坏. 标准化并查表，得
$ P(A_1)=Phi(-0.8)=0.212, quad P(A_2)=Phi(0.8)-Phi(-0.8)=0.576, $
$ P(A_3)=1-P(A_1)-P(A_2)=0.212. $
（1）由全概率公式，
$ alpha=P(B)=0.212 times 0.1+0.576 times 0.001+0.212 times 0.2
=0.064176 approx 0.0642. $
（2）由贝叶斯公式，
$ beta=P(A_2|B)=(P(A_2)P(B|A_2))/(P(B))=(0.576 times 0.001)/0.064176 approx 0.009. $
]
]

#ezexam.question(label: n => [1991 数四 1（5）])[
设随机变量 $X$ 的分布函数为
$ F(x)=P(X<=x)=cases(0&x<-1,0.4&-1<=x<1,0.8&1<=x<3,1&x>=3). $
则 $X$ 的概率分布为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
各跳跃点的概率等于分布函数的跳跃量，故
#table(columns: 4, [$x$],[-1],[1],[3],[$P(X=x)$],[0.4],[0.4],[0.2])
]
]

#ezexam.question(label: n => [1992 数一 11])[
设随机变量 $X$ 与 $Y$ 独立，$X$ 服从正态分布 $N(mu,sigma^2)$，$Y$ 服从 $[-pi,pi]$ 上的均匀分布，试求 $Z=X+Y$ 的概率分布密度（计算结果用标准正态分布函数 $Phi(x)$ 表示，其中 $Phi(x)=1/sqrt(2pi)integral_(-infinity)^x e^(-t^2/2)dif t$）.
#ezexam.solution(show-number: false)[
由题设，$X$ 与 $Y$ 的概率密度分别为
$ f_X(x)=frac(1,sqrt(2pi)sigma)e^(-(x-mu)^2/(2sigma^2)), quad -infinity<x<+infinity, $
$ f_Y(y)=cases(frac(1,2pi) & -pi<=y<=pi,0 & "其他"). $
因为相互独立，可用卷积公式. 又 $f_Y(y)$ 仅在 $[-pi,pi]$ 上非零，所以
$ f_Z(z)&=integral_(-infinity)^(+infinity)f_X(z-y)f_Y(y)dif y \
&=frac(1,2pi)integral_(-pi)^pi frac(1,sqrt(2pi)sigma)e^(-(z-y-mu)^2/(2sigma^2))dif y. $
令 $t=(z-y-mu)/sigma$，得
$ f_Z(z)&=frac(1,2pi)integral_((z-pi-mu)/sigma)^((z+pi-mu)/sigma)frac(1,sqrt(2pi))e^(-t^2/2)dif t \
&=frac(1,2pi)[Phi((z+pi-mu)/sigma)-Phi((z-pi-mu)/sigma)], quad -infinity<z<+infinity. $
]
]

#ezexam.question(label: n => [1992 数三 12、数四 十三])[
假设测量的随机误差 $X tilde N(0,10^2)$，试求100次独立重复测量中，至少有三次测量误差的绝对值大于19.6的概率 $alpha$，并利用泊松分布求出 $alpha$ 的近似值（要求小数点后取两位有效数字）.

［附表］
#table(columns: 9, stroke: 0.4pt, [$lambda$], [1], [2], [3], [4], [5], [6], [7], [$dots$], [$e^(-lambda)$], [0.368], [0.135], [0.050], [0.018], [0.007], [0.002], [0.001], [$dots$])
#ezexam.solution(show-number: false)[
因为 $X~N(0,10^2)$，每次测量误差绝对值大于 $19.6$ 的概率为
$ p=P{|X|>19.6}=P{|X/10|>1.96}=2-2Phi(1.96)=0.05. $
设 $Y$ 为该事件出现次数，则 $Y~B(100,0.05)$，所以
$ alpha&=P{Y>=3}=1-P{Y=0}-P{Y=1}-P{Y=2} \
&=1-0.95^100-100times 0.05times 0.95^99-frac(100times 99,2)0.05^2 times 0.95^98. $
由泊松定理，$Y$ 近似服从参数 $lambda=n p=100times 0.05=5$ 的泊松分布，故
$ alpha&approx 1-e^(-lambda)-lambda e^(-lambda)-frac(lambda^2,2)e^(-lambda) \
&=1-e^(-lambda)(1+lambda+lambda^2/2)=1-0.007(1+5+12.5)approx 0.87. $
]
]

#ezexam.question(label: n => [1993 数五 2（5）])[
设随机变量 $X$ 与 $Y$ 均服从正态分布，$X∼N(mu,4^2)$，$Y∼N(mu,5^2)$；记 $p_1=P(X<=mu-4)$，$p_2=P(Y>=mu+5)$，则（　）.
#choices[对任何实数 $mu$，都有 $p_1=p_2$][对任何实数 $mu$，都有 $p_1<p_2$][只对 $mu$ 的个别值，才有 $p_1=p_2$][对任何实数 $mu$，都有 $p_1>p_2$]
#ezexam.solution(show-number: false)[
A. 标准化得 $p_1=Phi(-1)$，$p_2=1-Phi(1)=Phi(-1)$，与 $mu$ 无关.
]
]

#ezexam.question(label: n => [1993 数四 11、数五 11])[
假设一大型设备在任何长为 $t$ 的时间内发生故障的次数 $N(t)$ 服从参数为 $lambda t$ 的泊松分布.

（1）求相继两次故障之间时间间隔 $T$ 的概率分布；

（2）求在设备已经无故障工作8小时的情形下，再无故障运行8小时的概率 $Q$.
#ezexam.solution(show-number: false)[
（1）按泊松故障过程模型，$T>t$ 等价于这一时间段内没有故障. 因此当 $t>=0$ 时，$P(T>t)=P(N(t)=0)=e^(-lambda t)$，从而
$ F_T(t)=cases(0 & t<0, 1-e^(-lambda t) & t>=0). $
即 $T$ 服从参数为 $lambda$ 的指数分布.

（2）$Q=P(T>=16|T>=8)=P(T>=16)/P(T>=8)=e^(-16lambda)/e^(-8lambda)=e^(-8lambda)$，时间以小时计.
]
]

#ezexam.question(label: n => [1993 数四 2（5）])[
设随机变量 $X$ 的密度函数为 $phi(x)$，且 $phi(-x)=phi(x)$，$F(x)$ 是 $X$ 的分布函数，则对任意实数 $a$，有（　）.
#choices[$F(-a)=1-integral_0^a phi(x)dif x$][$F(-a)=1/2-integral_0^a phi(x)dif x$][$F(-a)=F(a)$][$F(-a)=2F(a)-1$]
#ezexam.solution(show-number: false)[
B. 由对称性，$F(0)=1/2$，且 $F(-a)=1-F(a)=1/2-integral_0^a phi(x)dif x$.
]
]

#ezexam.question(label: n => [1994 数五 11])[
假设随机变量 $X$ 的概率密度为 $f(x)=cases(2x & quad 0<x<1,0 & quad "其他")$. 现对 $X$ 进行 $n$ 次独立重复观测，以 $V_n$ 表示观测值不大于0.1的次数. 试求随机变量 $V_n$ 的概率分布.
#ezexam.solution(show-number: false)[
一次观测成功的概率为 $P(X<=0.1)=integral_0^0.1 2x dif x=0.01$. 因此 $V_n∼B(n,0.01)$，即 $P(V_n=m)=binom(n,m)0.01^m 0.99^(n-m)$，$m=0,1,dots,n$.
]
]

#ezexam.question(label: n => [1994 数四 1（5）])[
设随机变量 $X$ 的概率密度为 $f(x)=cases(2x & quad 0<x<1,0 & quad "其他")$，以 $Y$ 表示对 $X$ 的三次独立重复观察中事件 ${X<=1/2}$ 出现的次数，则 $P(Y=2)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$P(X<=1/2)=integral_0^(1/2)2x dif x=1/4$，故 $Y∼B(3,1/4)$，$P(Y=2)=binom(3,2)(1/4)^2(3/4)=9/64$.
]
]

#ezexam.question(label: n => [1994 数四 11])[
假设随机变量 $X_1,X_2,X_3,X_4$ 相互独立，且同分布，$P(X_i=0)=0.6$、$P(X_i=1)=0.4$（$i=1,2,3,4$）. 求行列式 $X=det mat(X_1,X_2;X_3,X_4)$ 的概率分布.
#ezexam.solution(show-number: false)[
令 $Y_1=X_1 X_4$、$Y_2=X_2 X_3$，则二者独立，且 $P(Y_i=1)=0.16$、$P(Y_i=0)=0.84$. 由 $X=Y_1-Y_2$，得
#table(columns:4,[$X$],[$-1$],[0],[1],[$p$],[0.1344],[0.7312],[0.1344])
]
]

#ezexam.question(label: n => [1995 数MBA 11])[
假设随机变量 $X$ 服从正态分布 $N(-2,1)$，求 $Y=1/2 X+1$ 的概率密度 $f(y)$.
#ezexam.solution(show-number: false)[
正态变量的线性变换仍服从正态分布，且 $E Y=0$、$D Y=1/4$，所以 $Y∼N(0,1/4)$，其密度为
$ f(y)=sqrt(2/pi)e^(-2y^2), quad -infinity<y<infinity. $
]
]

#ezexam.question(label: n => [1995 数一 11])[
设随机变量 $X$ 的概率密度为 $f_X(x)=cases(e^(-x) & quad x>=0,0 & quad x<0)$，求随机变量 $Y=e^X$ 的概率密度 $f_Y(y)$.
#ezexam.solution(show-number: false)[
当 $y<1$ 时 $F_Y(y)=0$；当 $y>=1$ 时，$F_Y(y)=P(X<=ln y)=1-1/y$. 求导得 $f_Y(y)=cases(0 & quad y<1,1/y^2 & quad y>=1)$.
]
]

#ezexam.question(label: n => [1995 数四 2（5）、数五 2（5）])[
设随机变量 $X$ 服从正态分布 $N(mu,sigma^2)$，则随 $sigma$ 的增大，概率 $P(abs(X-mu)<sigma)$（　）.
#choices[单调增大][单调减少][保持不变][增减不定]
#ezexam.solution(show-number: false)[
C. 标准化得该概率为 $P(abs((X-mu)/sigma)<1)=2Phi(1)-1$，与 $sigma$ 无关.
]
]

#ezexam.question(label: n => [1995 数五 12])[
设随机变量 $X$ 服从参数为2的指数分布. 证明随机变量 $Y=1-e^(-2X)$ 服从区间 $(0,1)$ 上的均匀分布.
#ezexam.solution(show-number: false)[
$X$ 的分布函数在 $x>0$ 时为 $F_X(x)=1-e^(-2x)$. 当 $0<y<1$ 时，
$ F_Y(y)=P(X<=-1/2 ln(1-y))=1-e^(ln(1-y))=y. $
而 $y<=0$ 时 $F_Y(y)=0$，$y>=1$ 时 $F_Y(y)=1$. 这正是 $(0,1)$ 上均匀分布的分布函数.
]
]

#ezexam.question(label: n => [1996 数五 12])[
假设一电路装有三个同种电气元件，其工作状态相互独立，且无故障工作时间都服从参数为 $lambda>0$ 的指数分布. 当三个元件都无故障时，电路正常工作，否则整个电路不能正常工作. 试求电路正常工作的时间 $T$ 的概率分布.
#ezexam.solution(show-number: false)[
设三个元件的寿命为 $X_1,X_2,X_3$，则 $T=min(X_1,X_2,X_3)$. 当 $t>0$ 时，由独立性，
$ P(T>t)=product_(i=1)^3 P(X_i>t)=e^(-3lambda t). $
故分布函数为 $F_T(t)=cases(0 & quad t<=0,1-e^(-3lambda t) & quad t>0)$，即 $T$ 服从参数为 $3lambda$ 的指数分布.
]
]

#ezexam.question(label: n => [1997 数三 2（5）])[
设两个随机变量 $X$ 与 $Y$ 相互独立且同分布：$P(X=-1)=P(Y=-1)=1/2$，$P(X=1)=P(Y=1)=1/2$. 则下列各式中成立的是（　）.
#choices[$P(X=Y)=1/2$][$P(X=Y)=1$][$P(X+Y=0)=1/4$][$P(X Y=1)=1/4$]
#ezexam.solution(show-number: false)[
A. 四种组合等可能，$(1,1)$ 和 $(-1,-1)$ 满足 $X=Y$，故概率为 $1/2$.
]
]

#ezexam.question(label: n => [1997 数三 11])[
假设随机变量 $X$ 的绝对值不大于1，$P(X=-1)=1/8$、$P(X=1)=1/4$；在事件 $-1<X<1$ 出现的条件下，$X$ 在 $(-1,1)$ 内的任一子区间上取值的条件概率与该子区间长度成正比. 试求 $X$ 的分布函数 $F(x)=P(X<=x)$.
#ezexam.solution(show-number: false)[
区间内部的总概率为 $1-1/8-1/4=5/8$，条件分布为 $(-1,1)$ 上的均匀分布. 所以当 $-1<=x<1$ 时，$F(x)=1/8+5/8 times (x+1)/2$. 即
$ F(x)=cases(0 & quad x<-1,(5x+7)/16 & quad -1<=x<1,1 & quad x>=1). $
]
]

#ezexam.question(label: n => [1997 数四 1（5）])[
设随机变量 $X$ 服从参数为 $(2,p)$ 的二项分布，随机变量 $Y$ 服从参数为 $(3,p)$ 的二项分布. 若 $P(X>=1)=5/9$，则 $P(Y>=1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1-(1-p)^2=5/9$ 得 $p=1/3$. 所以 $P(Y>=1)=1-(2/3)^3=19/27$.
]
]

#ezexam.question(label: n => [1997 数四 11])[
假设随机变量 $X$ 的绝对值不大于1，$P(X=-1)=1/8$、$P(X=1)=1/4$；在事件 $-1<X<1$ 出现的条件下，$X$ 在 $(-1,1)$ 内的任一子区间上取值的条件概率与该子区间长度成正比. 试求：

（1）$X$ 的分布函数 $F(x)=P(X<=x)$；

（2）$X$ 取负值的概率 $p$.
#ezexam.solution(show-number: false)[
（1）区间内部概率为 $5/8$，条件分布为均匀分布，故
$ F(x)=cases(0 & quad x<-1,(5x+7)/16 & quad -1<=x<1,1 & quad x>=1). $
（2）由于0处无概率质量，$p=P(X<0)=F(0)=7/16$.
]
]

#ezexam.question(label: n => [1998 数三 2（5）、数四 2（5）])[
设 $F_1 (x)$ 与 $F_2 (x)$ 分别为随机变量 $X_1$ 与 $X_2$ 的分布函数. 为使 $F(x)=a F_1 (x)-b F_2 (x)$ 是某一随机变量的分布函数，在下列给定的各组数值中应取（　）.
#choices[$a=frac(3,5),b=-frac(2,5)$.][$a=frac(2,3),b=frac(2,3)$.][$a=-frac(1,2),b=frac(3,2)$.][$a=frac(1,2),b=-frac(3,2)$.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [1999 数一 2（5）])[
设两个相互独立的随机变量 $X$ 和 $Y$ 分别服从正态分布 $N(0,1)$ 和 $N(1,1)$，则（　）.
#choices[$P{X+Y<=0}=frac(1,2)$.][$P{X+Y<=1}=frac(1,2)$.][$P{X-Y<=0}=frac(1,2)$.][$P{X-Y<=1}=frac(1,2)$.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [1999 数三 1（4）])[
在天平上重复称量一重为 $a$ 的物品，假设各次称量结果相互独立且同服从正态分布 $N(a,0.2^2)$. 若以 $overline(X)_n$ 表示 $n$ 次称量结果的算术平均值，则为使 $P{|overline(X)_n-a|<0.1}>=0.95$，$n$ 的最小值应不小于自然数 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
16.
]
]

#ezexam.question(label: n => [1999 数三 2（5）、数四 2（5）])[
设随机变量 $X_i tilde mat(delim:"(",-1,0,1;frac(1,4),frac(1,2),frac(1,4))$（$i=1,2$），且满足 $P{X_1 X_2=0}=1$，则 $P{X_1=X_2}$ 等于（　）.
#choices[0.][$frac(1,4)$.][$frac(1,2)$.][1.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [1999 数四 1（5）])[
设随机变量 $X$ 服从参数为 $lambda$ 的泊松（Poisson）分布，且已知 $E[(X-1)(X-2)]=1$，则 $lambda=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
1.
]
]

#ezexam.question(label: n => [2000 数三 1（4）])[
设随机变量 $X$ 的概率密度为
$ f(x)=cases(frac(1,3) quad "若" x in [0,1],frac(2,9) quad "若" x in [3,6],0 quad "其他"). $
若 $k$ 使得 $P{X>=k}=frac(2,3)$，则 $k$ 的取值范围是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$[1,3]$.
]
]

#ezexam.question(label: n => [2000 数三 12])[
设 $A,B$ 是二随机事件；随机变量
$ X=cases(1 quad "若" A "出现",-1 quad "若" A "不出现"),quad Y=cases(1 quad "若" B "出现",-1 quad "若" B "不出现"), $
试证明随机变量 $X$ 和 $Y$ 不相关的充分必要条件是 $A$ 与 $B$ 相互独立.
#ezexam.solution(show-number: false)[
记 $P(A)=p_1,P(B)=p_2,P(A B)=p_(12)$. 由数学期望定义，可见
$ E X=P(A)-P(overline(A))=2p_1-1,quad E Y=2p_2-1. quad "（2分）" $
现在求 $E X Y$，由于 $X Y$ 只有两个可能值1和 $-1$，可见
$ P{X Y=1}=P(A B)+P(overline(A) overline(B))=2p_(12)-p_1-p_2+1, quad "（3分）" $
$ P{X Y=-1}=1-P{X Y=1}=p_1+p_2-2p_(12), quad "（4分）" $
$ E X Y=P{X Y=1}-P{X Y=-1}=4p_(12)-2p_1-2p_2+1. quad "（5分）" $
从而
$ op("COV")(X,Y)=E X Y-E X dot E Y=4p_(12)-4p_1 p_2. quad "（7分）" $
因此，$op("COV")(X,Y)=0$ 当且仅当 $p_(12)=p_1 p_2$，即 $X$ 和 $Y$ 不相关当且仅当事件 $A$ 和 $B$ 相互独立. （8分）
]
]

#ezexam.question(label: n => [2002 数一 1（5）])[
设随机变量 $X$ 服从正态分布 $N(mu,sigma^2) (sigma>0)$，且二次方程 $y^2+4y+X=0$ 无实根的概率为 $1/2$，则 $mu=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
4.
]
]

#ezexam.question(label: n => [2002 数一 2（5）])[
设 $X_1$ 和 $X_2$ 是任意两个相互独立的连续型随机变量，它们的概率密度分别为 $f_1(x)$ 和 $f_2(x)$，分布函数分别为 $F_1(x)$ 和 $F_2(x)$，则（　）.
#choices[$f_1(x)+f_2(x)$ 必为某一随机变量的概率密度.][$f_1(x)f_2(x)$ 必为某一随机变量的概率密度.][$F_1(x)+F_2(x)$ 必为某一随机变量的分布函数.][$F_1(x)F_2(x)$ 必为某一随机变量的分布函数.]
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2002 数三 2（5）])[
设随机变量 $X$ 和 $Y$ 都服从标准正态分布，则（　）.
#choices[$X+Y$ 服从正态分布.][$X^2+Y^2$ 服从 $chi^2$ 分布.][$X^2$ 和 $Y^2$ 都服从 $chi^2$ 分布.][$X^2/Y^2$ 服从 $F$ 分布.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2002 数四 2（4）])[
设 $X_1$ 和 $X_2$ 是任意两个相互独立的连续型随机变量，它们的概率密度分别为 $f_1(x)$ 和 $f_2(x)$，分布函数分别为 $F_1(x)$ 和 $F_2(x)$，则（　）.
#choices[$f_1(x)+f_2(x)$ 必为某一随机变量的概率密度.][$F_1(x)F_2(x)$ 必为某一随机变量的分布函数.][$F_1(x)+F_2(x)$ 必为某一随机变量的分布函数.][$f_1(x)f_2(x)$ 必为某一随机变量的概率密度.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2003 数一 2（6）])[
设随机变量 $X~t(n) (n>1),Y=1/X^2$，则（　）.
#choices[$Y~chi^2(n)$.][$Y~chi^2(n-1)$.][$Y~F(n,1)$.][$Y~F(1,n)$.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2003 数三 11、数四 11])[
设随机变量 $X$ 的概率密度为
$ f(x)=cases(1/(3 root(3,x^2)) & x in [1,8],0 & #text[其他]); $
$F(x)$ 是 $X$ 的分布函数. 求随机变量 $Y=F(X)$ 的分布函数.
#ezexam.solution(show-number: false)[
解 易见，当 $x<1$ 时，$F(x)=0$；当 $x>8$ 时，$F(x)=1$. 对于 $x in [1,8]$，有
$ F(x)=integral_1^x 1/(3 root(3,t^2)) dif t=root(3,x)-1. $
设 $G(y)$ 是随机变量 $Y=F(X)$ 的分布函数. 显然，当 $y<=0$ 时 $G(y)=0$；当 $y>=1$ 时 $G(y)=1$. 对于 $y in (0,1)$，有
$ G(y)&=P{Y<=y}=P{F(X)<=y} \
&=P{root(3,X)-1<=y}=P{X<=(y+1)^3}=F[(y+1)^3]=y. $
于是，$Y=F(X)$ 的分布函数为
$ G(y)=cases(0 & y<=0,y & 0<y<1,1 & y>=1). $
]
]

#ezexam.question(label: n => [2003 数三 12])[
设随机变量 $X$ 与 $Y$ 独立，其中 $X$ 的概率分布为
$ X tilde mat(1,2;0.3,0.7), $
而 $Y$ 的概率密度为 $f(y)$，求随机变量 $U=X+Y$ 的概率密度 $g(u)$.
#ezexam.solution(show-number: false)[
解 设 $F(y)$ 是 $Y$ 的分布函数，则由全概率公式，知 $U=X+Y$ 的分布函数为
$ G(u)&=P{X+Y<=u} \
&=0.3P{X+Y<=u | X=1}+0.7P{X+Y<=u | X=2} \
&=0.3P{Y<=u-1 | X=1}+0.7P{Y<=u-2 | X=2}. $
由于 $X$ 和 $Y$ 独立，可见
$ G(u)&=0.3P{Y<=u-1}+0.7P{Y<=u-2} \
&=0.3F(u-1)+0.7F(u-2). $
由此，得 $U$ 的概率密度
$ g(u)&=G'(u)=0.3F'(u-1)+0.7F'(u-2) \
&=0.3f(u-1)+0.7f(u-2). $
]
]

#ezexam.question(label: n => [2004 数一 13、数三 14])[
设随机变量 $X$ 服从正态分布 $N(0,1)$，对给定的 $alpha (0<alpha<1)$，数 $u_alpha$ 满足 $P{X>u_alpha}=alpha$. 若 $P{|X|<x}=alpha$，则 $x$ 等于
#choices([$u_(alpha/2)$.],[$u_(1-alpha/2)$.],[$u_((1-alpha)/2)$.],[$u_(1-alpha)$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2004 数四 13])[
设随机变量 $X$ 服从正态分布 $N(0,1)$，对给定的 $alpha in (0,1)$，数 $u_alpha$ 满足 $P{X>u_alpha}=alpha$. 若 $P{|X|<x}=alpha$，则 $x$ 等于
#choices([$u_(alpha/2)$.],[$u_((1-alpha)/2)$.],[$u_(1-alpha/2)$.],[$u_(1-alpha)$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2006 数一 6、数三 5、数四 6])[
设随机变量 $X$ 与 $Y$ 相互独立，且均服从区间 $[0,3]$ 上的均匀分布，则 $P{max{X,Y}<=1}=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/9$.
]
]

#ezexam.question(label: n => [2006 数一 14、数三 14、数四 14])[
设随机变量 $X$ 服从正态分布 $N(mu_1,sigma_1^2)$，$Y$ 服从正态分布 $N(mu_2,sigma_2^2)$，且 $P{|X-mu_1|<1}>P{|Y-mu_2|<1}$，则必有
#choices([$sigma_1<sigma_2$.],[$sigma_1>sigma_2$.],[$mu_1<mu_2$.],[$mu_1>mu_2$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2008 数一 7、数三 7、数四 7])[
设随机变量 $X,Y$ 独立同分布，且 $X$ 的分布函数为 $F(x)$，则 $Z=max{X,Y}$ 的分布函数为（　）.
#choices([$F^2(x)$], [$F(x)F(y)$], [$1-[1-F(x)]^2$], [$[1-F(x)][1-F(y)]$])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2008 数一 22、数三 22、数四 22])[
设随机变量 $X$ 与 $Y$ 相互独立，$X$ 的概率分布为 $P{X=i}=1/3$（$i=-1,0,1$），$Y$ 的概率密度为 $f_Y(y)=cases(1 & 0<=y<1,0 & "其他")$. 记 $Z=X+Y$.

（Ⅰ）求 $P{Z<=1/2 bar X=0}$；

（Ⅱ）求 $Z$ 的概率密度 $f_Z(z)$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）
$ P{Z<=1/2 bar X=0}=(P{X=0,Z<=1/2})/(P{X=0})=(P{X=0,Y<=1/2})/(P{X=0})=P{Y<=1/2}=1/2. $
（Ⅱ）$ F_Z(z)=P{Z<=z}=P{X+Y<=z} \
=P{X+Y<=z,X=-1}+P{X+Y<=z,X=0}+P{X+Y<=z,X=1} \
=P{Y<=z+1,X=-1}+P{Y<=z,X=0}+P{Y<=z-1,X=1} \
=P{Y<=z+1}P{X=-1}+P{Y<=z}P{X=0}+P{Y<=z-1}P{X=1} \
=1/3 [P{Y<=z+1}+P{Y<=z}+P{Y<=z-1}] \
=1/3 [F_Y(z+1)+F_Y(z)+F_Y(z-1)], $
$ f_Z(z)=F'_Z(z)=1/3 [f_Y(z+1)+f_Y(z)+f_Y(z-1)]=cases(1/3 & -1<=z<2,0 & "其他"). $
]
]

#ezexam.question(label: n => [2009 数一 8、数三 8])[
设随机变量 $X$ 与 $Y$ 相互独立，且 $X$ 服从标准正态分布 $N(0,1)$，$Y$ 的概率分布为 $P{Y=0}=P{Y=1}=1/2$. 记 $F_Z(z)$ 为随机变量 $Z=X Y$ 的分布函数，则函数 $F_Z(z)$ 的间断点个数为
#choices([0.],[1.],[2.],[3.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2010 数一 7、数三 7])[
设随机变量 $X$ 的分布函数 $F(x)=cases(0 quad x<0,1/2 quad 0<=x<1,1-e^(-x) quad x>=1)$，则 $P{X=1}=$
#choices([0.],[$1/2$.],[$1/2-e^(-1)$.],[$1-e^(-1)$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2010 数一 8、数三 8])[
设 $f_1(x)$ 为标准正态分布的概率密度，$f_2(x)$ 为 $[-1,3]$ 上均匀分布的概率密度，若 $f(x)=cases(a f_1(x) quad x<=0,b f_2(x) quad x>0)(a>0,b>0)$ 为概率密度，则 $a,b$ 应满足
#choices([$2a+3b=4$.],[$3a+2b=4$.],[$a+b=1$.],[$a+b=2$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2011 数一 7、数三 7])[
设 $F_1(x)$ 与 $F_2(x)$ 为两个分布函数，其相应的概率密度 $f_1(x)$ 与 $f_2(x)$ 是连续函数，则必为概率密度的是
#choices([$f_1(x)f_2(x)$.],[$2f_2(x)F_1(x)$.],[$f_1(x)F_2(x)$.],[$f_1(x)F_2(x)+f_2(x)F_1(x)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2012 数一 7])[
设随机变量 $X$ 与 $Y$ 相互独立，且分别服从参数为1与参数为4的指数分布，则 $P{X<Y}=$
#choices([$1/5$.],[$1/3$.],[$2/3$.],[$4/5$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2012 数三 7])[
设随机变量 $X$ 与 $Y$ 相互独立，且都服从区间 $(0,1)$ 上的均匀分布，则 $P{X^2+Y^2<=1}=$
#choices([$1/4$.],[$1/2$.],[$pi/8$.],[$pi/4$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2012 数三 23])[
设随机变量 $X$ 与 $Y$ 相互独立，且都服从参数为1的指数分布. 记 $U=max{X,Y},V=min{X,Y}$.

（Ⅰ）求 $V$ 的概率密度 $f_V(v)$；

（Ⅱ）求 $E(U+V)$.
#ezexam.solution(show-number: false)[
（Ⅰ）解　$X$ 与 $Y$ 的分布函数均为
$ F(x)=cases(1-e^(-x) & x>=0,0 & x<0). $
$V=min{X,Y}$ 的分布函数为
$ F_V(v)&=P{min{X,Y}<=v}=1-P{min{X,Y}>v} \
 &=1-P{X>v,Y>v}=1-[1-F(v)]^2=cases(1-e^(-2v) & v>=0,0 & v<0), $
故 $V$ 的概率密度为 $f_V(v)=F'_V(v)=cases(2e^(-2v) & v>0,0 & v<=0)$.

（Ⅱ）*解法1* $U=max{X,Y}$ 的分布函数为
$ F_U(u)&=P{max{X,Y}<=u}=P{X<=u,Y<=u}=F^2(u) \
 &=cases((1-e^(-u))^2 & u>=0,0 & u<0), $
故 $U$ 的概率密度为 $f_U(u)=F'_U(u)=cases(2e^(-u)(1-e^(-u)) & u>0,0 & u<=0)$，
$ E(U+V)&=E U+E V=integral_0^(+infinity)2u e^(-u)(1-e^(-u))dif u+integral_0^(+infinity)2v e^(-2v)dif v \
 &=integral_0^(+infinity)2u e^(-u)dif u=2. $

*解法2* 因为 $U+V=min{X,Y}+max{X,Y}=X+Y$，故 $E(U+V)=E(X+Y)=E X+E Y=2$.
]
]

#ezexam.question(label: n => [2013 数一 7、数三 7])[
设随机变量 $X_1,X_2,X_3$ 的分布分别为 $N(0,1),N(0,2^2),N(5,3^2)$，记 $p_i=P{-2<=X_i<=2}(i=1,2,3)$，则
#choices([$p_1>p_2>p_3$.],[$p_2>p_1>p_3$.],[$p_3>p_1>p_2$.],[$p_1>p_3>p_2$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2013 数一 8])[
设随机变量 $X tilde.op t(n),Y tilde.op F(1,n)$，给定 $alpha (0<alpha<0.5)$，常数 $c$ 满足 $P{X>c}=alpha$，则 $P{Y>c^2}=$
#choices([$alpha$.],[$1-alpha$.],[$2alpha$.],[$1-2alpha$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2013 数一 14])[
设随机变量 $Y$ 服从参数为1的指数分布，$a>0$，则 $P{Y<=a+1 bar Y>a}=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1-1/e$.
]
]

#ezexam.question(label: n => [2013 数一 22])[
设随机变量 $X$ 的概率密度为 $f(x)=cases(x^2/9 & 0<x<3,0 & "其他")$，令 $Y=cases(2 & X<=1,X & 1<X<2,1 & X>=2)$.

（Ⅰ）求 $Y$ 的分布函数；

（Ⅱ）求概率 $P{X<=Y}$.
#ezexam.solution(show-number: false)[
（Ⅰ）当 $y<1$ 时，$F_Y(y)=0$；当 $1<=y<2$ 时，
$ F_Y(y)&=P{Y<=y}=P{Y=1}+P{1<Y<=y} \
&=P{X>=2}+P{1<X<=y} \
&=integral_2^3 x^2/9 dif x+integral_1^y x^2/9 dif x=(y^3+18)/27; $
当 $y>=2$ 时，$F_Y(y)=1$. 因此
$ F_Y(y)=cases(0 & y<1,(y^3+18)/27 & 1<=y<2,1 & y>=2). $

（Ⅱ）$P{X<=Y}=P{X<2}=integral_0^2 x^2/9 dif x=8/27$.
]
]

#ezexam.question(label: n => [2013 数三 8])[
设随机变量 $X$ 和 $Y$ 相互独立，且 $X$ 和 $Y$ 的概率分布分别为
#table(columns:5,[$X$],[0],[1],[2],[3],[$P$],[$1/2$],[$1/4$],[$1/8$],[$1/8$])
#table(columns:4,[$Y$],[$-1$],[0],[1],[$P$],[$1/3$],[$1/3$],[$1/3$])
则 $P{X+Y=2}=$
#choices([$1/12$.],[$1/8$.],[$1/6$.],[$1/2$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2014 数一 22、数三 22])[
设随机变量 $X$ 的概率分布为 $P{X=1}=P{X=2}=1/2$，在给定 $X=i$ 的条件下，随机变量 $Y$ 服从均匀分布 $U(0,i)(i=1,2)$.

（Ⅰ）求 $Y$ 的分布函数 $F_Y(y)$；

（Ⅱ）求 $E Y$.
#ezexam.solution(show-number: false)[
（Ⅰ）
$ F_Y(y)&=P{Y<=y}=P{X=1}P{Y<=y bar X=1}+P{X=2}P{Y<=y bar X=2} \
&=1/2 P{Y<=y bar X=1}+1/2 P{Y<=y bar X=2}. $
当 $y<0$ 时，$F_Y(y)=0$；当 $0<=y<1$ 时，$F_Y(y)=3y/4$；当 $1<=y<2$ 时，$F_Y(y)=1/2+y/4$；当 $y>=2$ 时，$F_Y(y)=1$. 所以
$ F_Y(y)=cases(0 & y<0,3y/4 & 0<=y<1,1/2+y/4 & 1<=y<2,1 & y>=2). $

（Ⅱ）随机变量 $Y$ 的概率密度为
$ f_Y(y)=cases(3/4 & 0<y<1,1/4 & 1<=y<2,0 & "其他"). $
$ E Y=integral_(-infinity)^(+infinity)y f_Y(y)dif y=integral_0^1 3/4 y dif y+integral_1^2 1/4 y dif y=3/4. $
]
]

#ezexam.question(label: n => [2015 数一 22、数三 22])[
设随机变量 $X$ 的概率密度为
$ f(x)=cases(2^(-x)ln 2 & x>0,0 & x<=0). $
对 $X$ 进行独立重复的观测，直到第 2 个大于 3 的观测值出现时停止，记 $Y$ 为观测次数.

（Ⅰ）求 $Y$ 的概率分布；

（Ⅱ）求 $E Y$.
#ezexam.solution(show-number: false)[
（Ⅰ）每次观测中，观测值大于 3 的概率为
$ P{X>3}=integral_3^infinity f(x)dif x=integral_3^infinity 2^(-x)ln 2dif x=1/8, $
故 $Y$ 的概率分布为
$ P{Y=k}=(k-1)(7/8)^(k-2)(1/8)^2,quad k=2,3,dots. $
（Ⅱ）
$ E Y&=sum_(k=2)^infinity k(k-1)(7/8)^(k-2)(1/8)^2 \
&=(1/8)^2 (sum_(k=2)^infinity x^k)''|_(x=7/8) \
&=(1/8)^2 2/(1-x)^3|_(x=7/8) \
&=16. $
]
]

#ezexam.question(label: n => [2016 数一 7])[
设随机变量 $X tilde.op N(mu,sigma^2)$（$sigma>0$），记 $p=P{X<=mu+sigma^2}$，则
#choices([$p$ 随着 $mu$ 的增加而增加.], [$p$ 随着 $sigma$ 的增加而增加.], [$p$ 随着 $mu$ 的增加而减少.], [$p$ 随着 $sigma$ 的增加而减少.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2017 数一 22、数三 22])[
设随机变量 $X,Y$ 相互独立，且 $X$ 的概率分布为 $P{X=0}=P{X=2}=1/2$，$Y$ 的概率密度为 $f(y)=cases(2y&0<y<1,0&"其他")$.

（Ⅰ）求 $P{Y<=E Y}$；

（Ⅱ）求 $Z=X+Y$ 的概率密度.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$E Y=integral_(-infinity)^(+infinity)y f(y)dif y=integral_0^1 2y^2 dif y=2/3$，
$ P{Y<=E Y}=P{Y<=2/3}=integral_0^(2/3)2y dif y=4/9. $
（Ⅱ）$Z$ 的分布函数记为 $F_Z(z)$，那么
$ F_Z(z)&=P{Z<=z}=P{X+Y<=z} \
 &=P{X=0}P{X+Y<=z bar.v X=0}+P{X=2}P{X+Y<=z bar.v X=2} \
 &=1/2 P{Y<=z}+1/2 P{Y<=z-2}. $
当 $z<0$ 时，$F_Z(z)=0$；当 $0<=z<1$ 时，$F_Z(z)=1/2 P{Y<=z}=z^2/2$；
当 $1<=z<2$ 时，$F_Z(z)=1/2$；当 $2<=z<3$ 时，$F_Z(z)=1/2+1/2 P{Y<=z-2}=1/2+1/2(z-2)^2$；
当 $z>=3$ 时，$F_Z(z)=1$. 所以 $Z$ 的概率密度为 $f_Z(z)=cases(z&0<z<1,z-2&2<z<3,0&"其他")$.
]
]

#ezexam.question(label: n => [2018 数一 7、数三 7])[
设随机变量 $X$ 的概率密度 $f(x)$ 满足 $f(1+x)=f(1-x)$，且 $integral_0^2 f(x) dif x=0.6$，则 $P{X<0}=$（　）.
#choices([0.2], [0.3], [0.4], [0.5])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2019 数一 8、数三 8])[
设随机变量 $X$ 与 $Y$ 相互独立，且都服从正态分布 $N(mu,sigma^2)$，则 $P{abs(X-Y)<1}$（　）.
#choices([与 $mu$ 无关，而与 $sigma$ 有关.],[与 $mu$ 有关，而与 $sigma$ 无关.],[与 $mu,sigma$ 都有关.],[与 $mu,sigma$ 都无关.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2019 数一 22、数三 22])[
设随机变量 $X$ 与 $Y$ 相互独立，$X$ 服从参数为1的指数分布，$Y$ 的概率分布为 $P{Y=-1}=p,P{Y=1}=1-p$（$0<p<1$）. 令 $Z=X Y$.

（1）求 $Z$ 的概率密度；

（2）$p$ 为何值时，$X$ 与 $Z$ 不相关？

（3）$X$ 与 $Z$ 是否相互独立？
#ezexam.solution(show-number: false)[
（1）由全概率公式，$F_Z(z)=p P{-X<=z}+(1-p)P{X<=z}$. 因此
$ F_Z(z)=cases(p e^z & z<0,1-(1-p)e^(-z) & z>=0), $
$ f_Z(z)=cases(p e^z & z<0,(1-p)e^(-z) & z>=0). $
（2）$op("Cov")(X,Z)=E(X^2)E Y-(E X)^2 E Y=D X dot E Y=1-2p$. 故 $p=1/2$ 时不相关.

（3）$P{X<=1,Z<=-1}=0$，而 $P{X<=1}>0$、$P{Z<=-1}>0$，故两者不独立.
]
]

#ezexam.question(label: n => [2020 数三 14])[
设随机变量 $X$ 的概率分布为 $P{X=k}=1/2^k$，$k=1,2,3,dots$. $Y$ 表示 $X$ 被3除的余数，则 $E Y=$#fillin[].
#ezexam.solution(show-number: false)[
$8/7$.
]
]

#ezexam.question(label: n => [2023 数一 16])[
设随机变量 $X$ 与 $Y$ 相互独立，且 $X~B(1,1/3)$，$Y~B(2,1/2)$，则 $P{X=Y}=$#fillin[].
#ezexam.solution(show-number: false)[
$1/3$. 分析　本题考查随机变量独立性及其应用、二项分布的概率计算. 解　
$ P{X=Y}=P{X=0,Y=0}+P{X=1,Y=1} $
$ =P{X=0}P{Y=0}+P{X=1}P{Y=1}=2/3 times 1/4+1/3 times 2/4=1/3. $

典型错误　不能把事件 $X=Y$ 分为两个互不相容事件之和；错误地只计算其中一个事件；对二项分布的概率不熟悉.
]
]

#ezexam.question(label: n => [2024 数一 8])[
设随机变量 $X,Y$ 相互独立，且 $X$ 服从正态分布 $N(0,2)$，$Y$ 服从正态分布 $N(-2,2)$. 若 $P{2X+Y<a}=P{X>Y}$，则 $a=$（　）.
#choices([$-2-sqrt(10)$],[$-2+sqrt(10)$],[$-2-sqrt(6)$],[$-2+sqrt(6)$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2024 数一 10、数三 10])[
设随机变量 $X,Y$ 相互独立，且均服从参数为 $lambda$ 的指数分布. 令 $Z=abs(X-Y)$，则下列随机变量中与 $Z$ 同分布的是（　）.
#choices([$X+Y$],[$(X+Y)/2$],[$2X$],[$X$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2024 数三 9])[
设随机变量 $X,Y$ 相互独立，且 $X tilde N(0,2)$，$Y tilde N(-1,1)$. 记 $p_1=P{2X>Y}$，$p_2=P{X-2Y>1}$，则（　）.
#choices([$p_1>p_2>1/2$],[$p_2>p_1>1/2$],[$p_1<p_2<1/2$],[$p_2<p_1<1/2$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2025 数一 22])[
投保人的损失事件发生时，保险公司的赔付额 $Y$ 与投保人的损失额 $X$ 的关系为
$ Y=cases(0&X<=100,X-100&X>100). $
设损失事件发生时，投保人的损失额 $X$ 的概率密度为
$ f(x)=cases((2 times 100^2)/(100+x)^3&x>0,0&x<=0). $

（1）求 $P{Y>0}$ 及 $E Y$；

（2）这种损失事件在一年内发生的次数记为 $N$，保险公司在一年内就这种损失事件产生的理赔次数记为 $M$. 假设 $N$ 服从参数为8的泊松分布，在 $N=n$（$n>=1$）的条件下，$M$ 服从二项分布 $B(n,p)$，其中 $p=P{Y>0}$，求 $M$ 的概率分布.
#ezexam.solution(show-number: false)[
解　（1）$P{Y>0}=P{X>100}=integral_100^(+infinity) (2 times 100^2)/(100+x)^3 dif x=1/4$.
$ E Y=integral_100^(+infinity) (x-100)(2 times 100^2)/(100+x)^3 dif x=50. $

（2）$M$ 的所有可能取值为 $0,1,2,dots$，对于非负整数 $k$，由全概率公式，
$ P{M=k}=sum_(n=0)^infinity P{N=n}P{M=k bar.v N=n}. $
由 $P{M=0 bar.v N=0}=1$，$P{M=k bar.v N=n}=0$（$n=1,2,dots;k>=n+1$），
$ P{M=k bar.v N=n}=n!/(k!(n-k)!)(1/4)^k(3/4)^(n-k) $（$n=1,2,dots;0<=k<=n$），
$ P{N=n}=(8^n e^(-8))/(n!) $（$n=0,1,2,dots$），
得
$ P{M=k}=sum_(n=k)^infinity P{N=n}P{M=k bar.v N=n} $
$ =sum_(n=k)^infinity (8^n e^(-8))/(n!) dot n!/(k!(n-k)!)(1/4)^k(3/4)^(n-k) $
$ =(2^k e^(-8))/(k!) sum_(n=k)^infinity 6^(n-k)/(n-k)!=(2^k e^(-8))/(k!) dot e^6=(2^k e^(-2))/(k!)， $
所以 $M$ 的概率分布为 $P{M=k}=(2^k e^(-2))/(k!)$，$k=0,1,2,dots$.
]
]

#ezexam.question(label: n => [2025 数三 22])[
投保人的损失事件发生时，保险公司的赔付额 $Y$ 与投保人的损失额 $X$ 的关系为
$ Y=cases(0 & X<=100,X-100 & X>100). $
设损失事件发生时，投保人的损失额 $X$ 的概率密度为
$ f(x)=cases((2 times 100^2)/(100+x)^3 & x>0,0 & x<=0). $

（1）求 $P{Y>0}$ 及 $E Y$；

（2）这种损失事件在一年内发生的次数记为 $N$，保险公司在一年内就这种损失事件产生的理赔次数记为 $M$. 假设 $N$ 服从参数为8的泊松分布，在 $N=n$（$n>=1$）的条件下，$M$ 服从二项分布 $B(n,p)$，其中 $p=P{Y>0}$. 求 $M$ 的概率分布.
#ezexam.solution(show-number: false)[
解　（1）
$ P{Y>0}=P{X>100}=integral_100^(+infinity) (2 times 100^2)/(100+x)^3 dif x=1/4， $
$ E Y=integral_100^(+infinity) (x-100)(2 times 100^2)/(100+x)^3 dif x=50. $

（2）$M$ 的所有可能取值为 $0,1,2,dots$. 对于非负整数 $k$，由全概率公式，
$ P{M=k}=sum_(n=0)^infinity P{N=n}P{M=k|N=n}. $
由 $P{M=0|N=0}=1$，$P{M=k|N=n}=0$（$k>=n+1$），且
$ P{M=k|N=n}=n!/(k!(n-k)!)(1/4)^k(3/4)^(n-k) $（$0<=k<=n$），
$ P{N=n}=(8^n e^(-8))/n! $（$n=0,1,2,dots$），得
$ P{M=k}=sum_(n=k)^infinity (8^n e^(-8))/n! dot n!/(k!(n-k)!)(1/4)^k(3/4)^(n-k) $
$ =(2^k e^(-8))/k! sum_(n=k)^infinity 6^(n-k)/(n-k)!=(2^k e^(-8))/k! e^6=(2^k e^(-2))/k!. $
所以 $M$ 的概率分布为 $P{M=k}=(2^k e^(-2))/k!$，$k=0,1,2,dots$.
]
]

#ezexam.question(label: n => [2026 数一 8])[
设随机变量 $X tilde N(1,2)$. 令 $f(t)=E[(X+t)^2]$，则 $f(t)$ 的最小值点和最小值分别为（　）.
#choices([$1,2$.],[$1,4$.],[$-1,2$.],[$-1,4$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2026 数一 10、数三 10])[
设随机变量 $X$ 的概率分布为 $P{X=k}=1/2^(k+1)+1/3^k$（$k=1,2,dots$），则对于正整数 $m,n$，有（　）.
#choices([$P{X>m+n|X>m}=P{X>m}$.],[$P{X>m+n|X>m}=P{X>n}$.],[$P{X>m+n|X>m}>P{X>m}$.],[$P{X>m+n|X>m}>P{X>n}$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2026 数三 8])[
设随机变量 $X$ 和 $Y$ 独立同分布，$X$ 的概率密度为 $f(x)=cases(1/(1+x)^2 & x>0,0 & x<=0)$，则 $P{X Y<=1}=$（　）.
#choices([$3/4$],[$1/2$],[$1/3$],[$1/6$])
#ezexam.solution(show-number: false)[
B.
]
]
