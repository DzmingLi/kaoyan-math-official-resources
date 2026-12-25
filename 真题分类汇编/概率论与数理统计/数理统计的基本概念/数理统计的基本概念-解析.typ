#import "../../template.typ": collection
#show: collection.with(title: "数理统计的基本概念分类汇编", subject: "数理统计的基本概念")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：数理统计的基本概念

#ezexam.question(label: n => [1990 数三 11、数四 11])[
某地抽样调查结果表明，考生的外语成绩（百分制）近似服从正态分布，平均成绩为72分，96分以上的占考生总数的2.3%，试求考生的外语成绩在60分至84分之间的概率.

［附表］
#table(columns: 8, stroke: 0.4pt, [$x$], [0], [0.5], [1.0], [1.5], [2.0], [2.5], [3.0], [$Phi(x)$], [0.500], [0.692], [0.841], [0.933], [0.977], [0.994], [0.999])
表中 $Phi(x)$ 是标准正态分布函数.
#ezexam.solution(show-number: false)[
设 $X$ 为外语成绩，由题设 $X~N(72,sigma^2)$. 则
$ 0.023=P{X>=96}=1-Phi(frac(24,sigma)), $
所以 $Phi(frac(24,sigma))=0.977$，查表得 $frac(24,sigma)=2$，即 $sigma=12$. 故所求概率为
$ P{60<=X<=84}=P{-1<=frac(X-72,12)<=1}=2Phi(1)-1=2times 0.841-1=0.682. $
注：求正态随机变量在区间内取值的概率，先标准化，再查标准正态分布函数表. 本题应先根据条件求出 $sigma$.
]
]

#ezexam.question(label: n => [1994 数四 2（5）])[
设 $X_1,X_2,dots,X_n$ 是来自正态总体 $N(mu,sigma^2)$ 的简单随机样本，$overline(X)$ 是样本均值，记
$ S_1^2=1/(n-1)sum_(i=1)^n (X_i-overline(X))^2, quad S_2^2=1/n sum_(i=1)^n (X_i-overline(X))^2, $
$ S_3^2=1/(n-1)sum_(i=1)^n (X_i-mu)^2, quad S_4^2=1/n sum_(i=1)^n (X_i-mu)^2. $
则服从自由度为 $n-1$ 的 $t$ 分布的随机变量是（　）.
#choices[$t=(overline(X)-mu)/(S_1/sqrt(n-1))$][$t=(overline(X)-mu)/(S_2/sqrt(n-1))$][$t=(overline(X)-mu)/(S_3/sqrt(n))$][$t=(overline(X)-mu)/(S_4/sqrt(n))$]
#ezexam.solution(show-number: false)[
B. 标准统计量为 $(overline(X)-mu)/(S_1/sqrt(n))$，而 $S_2/sqrt(n-1)=S_1/sqrt(n)$.
]
]

#ezexam.question(label: n => [1995 数四 1（5）])[
设 $X_1,dots,X_n$ 是来自正态总体 $N(mu,sigma^2)$ 的简单随机样本，其中参数 $mu$ 和 $sigma^2$ 未知. 记 $overline(X)=1/n sum_(i=1)^n X_i$，$Q^2=sum_(i=1)^n (X_i-overline(X))^2$，则假设 $H_0:mu=0$ 的 $t$ 检验使用统计量 $t=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
样本标准差为 $S=Q/sqrt(n-1)$，故 $t=sqrt(n)overline(X)/S=overline(X)sqrt(n(n-1))/Q$.
]
]

#ezexam.question(label: n => [1996 数四 十三])[
假设 $X_1,X_2,dots,X_n$ 是来自总体 $X$ 的简单随机样本，已知 $E X^k=a_k$（$k=1,2,3,4$）. 证明当 $n$ 充分大时，$Z_n=1/n sum_(i=1)^n X_i^2$ 近似服从正态分布，并指出分布参数.
#ezexam.solution(show-number: false)[
令 $Y_i=X_i^2$，则独立同分布，$E Y_i=a_2$、$D Y_i=a_4-a_2^2$. 由中心极限定理，$Z_n$ 近似服从 $N(a_2,(a_4-a_2^2)/n)$. 若 $a_4=a_2^2$，则 $Z_n=a_2$ 几乎处处成立，分布退化为常数.
]
]

#ezexam.question(label: n => [1997 数三 1（5）])[
设随机变量 $X$ 和 $Y$ 相互独立且都服从正态分布 $N(0,3^2)$，而 $X_1,dots,X_9$ 和 $Y_1,dots,Y_9$ 分别是来自总体 $X$ 和 $Y$ 的简单随机样本，则统计量 $U=(X_1+dots+X_9)/sqrt(Y_1^2+dots+Y_9^2)$ 服从#fillin(len: 4em)[]分布（2分），参数为#fillin(len: 4em)[]（1分）.
#ezexam.solution(show-number: false)[
令 $Z=(sum X_i)/9∼N(0,1)$，$V=(sum Y_i^2)/9∼chi^2(9)$，二者独立.$U=Z/sqrt(V/9)$，故服从自由度为9的 $t$ 分布.
]
]

#ezexam.question(label: n => [1998 数一 十四])[
从正态总体 $N(3.4,6^2)$ 中抽取容量为 $n$ 的样本，如果要求其样本均值位于区间 $(1.4,5.4)$ 内的概率不小于0.95，问样本容量 $n$ 至少应取多大？

附表：标准正态分布表
$ Phi(z)=integral_(-infinity)^z frac(1,sqrt(2 pi))e^(-frac(t^2,2)) dif t $
#table(columns: 5, [$z$], [1.28], [1.645], [1.96], [2.33], [$Phi(z)$], [0.900], [0.950], [0.975], [0.990])
#ezexam.solution(show-number: false)[
以 $overline(X)$ 表示该样本均值，则
$ frac(overline(X)-3.4,6)sqrt(n) tilde N(0,1). quad "（1分）" $
从而有
$ P{1.4<overline(X)<5.4}&=P{-2<overline(X)-3.4<2} \
&=P{|overline(X)-3.4|<2}=P{frac(|overline(X)-3.4|,6)sqrt(n)<frac(2sqrt(n),6)} \
&=2Phi(frac(sqrt(n),3))-1>=0.95, quad "（2分）" $
故 $Phi(frac(sqrt(n),3))>=0.975$，由此得 $frac(sqrt(n),3)>=1.96$，即 $n>=(1.96 times 3)^2 approx 34.57$，所以 $n$ 至少应取35. （4分）
]
]

#ezexam.question(label: n => [1998 数三 1（5）])[
设 $X_1,X_2,X_3,X_4$ 是来自正态总体 $N(0,2^2)$ 的简单随机样本，$X=a(X_1-2X_2)^2+b(3X_3-4X_4)^2$. 则当 $a=$ #fillin(len: 4em)[]，$b=$ #fillin(len: 4em)[] 时，统计量 $X$ 服从 $chi^2$ 分布，其自由度为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$frac(1,20)$；$frac(1,100)$；2.
]
]

#ezexam.question(label: n => [1999 数三 12])[
设 $X_1,X_2,dots,X_9$ 是来自正态总体 $X$ 的简单随机样本，
$ Y_1=frac(1,6)(X_1+dots+X_6),quad Y_2=frac(1,3)(X_7+X_8+X_9), $
$ S^2=frac(1,2)sum_(i=7)^9(X_i-Y_2)^2,quad Z=frac(sqrt(2)(Y_1-Y_2),S), $
证明统计量 $Z$ 服从自由度为2的 $t$ 分布.
#ezexam.solution(show-number: false)[
记 $D X=sigma^2$（未知）. 易见 $E Y_1=E Y_2$，$D Y_1=sigma^2/6$，$D Y_2=sigma^2/3$. （1分）

由于 $Y_1$ 和 $Y_2$ 独立，可见 $E(Y_1-Y_2)=0$，
$ D(Y_1-Y_2)=frac(sigma^2,6)+frac(sigma^2,3)=frac(sigma^2,2). quad "（2分）" $
从而
$ U=frac(Y_1-Y_2,sigma/sqrt(2)) tilde N(0,1). quad "（3分）" $
由正态总体样本方差的性质，知
$ chi^2=frac(2S^2,sigma^2) $
服从自由度为2的 $chi^2$ 分布. （4分）

由于 $Y_1$ 与 $Y_2$，$Y_1$ 与 $S^2$ 独立，以及 $Y_2$ 与 $S^2$ 独立，可见 $Y_1-Y_2$ 与 $S^2$ 独立. （5分）

于是，由服从 $t$ 分布随机变量的结构，知
$ Z=frac(sqrt(2)(Y_1-Y_2),S)=frac(U,sqrt(chi^2/2)) $
服从自由度为2的 $t$ 分布. （7分）
]
]

#ezexam.question(label: n => [2001 数一 12])[
设总体 $X$ 服从正态分布 $N(mu,sigma^2) (sigma>0)$，从该总体中抽取简单随机样本 $X_1,X_2,dots,X_(2n) (n>=2)$，其样本均值为 $overline(X)=1/(2n) sum_(i=1)^(2n) X_i$，求统计量 $Y=sum_(i=1)^n (X_i+X_(n+i)-2overline(X))^2$ 的数学期望 $E(Y)$.
#ezexam.solution(show-number: false)[
*解法1* 考虑 $(X_1+X_(n+1)),(X_2+X_(n+2)),dots,(X_n+X_(2n))$，将其视为取自总体 $N(2mu,2sigma^2)$ 的简单随机样本，则其样本均值为
$ 1/n sum_(i=1)^n (X_i+X_(n+i))=1/n sum_(i=1)^(2n) X_i=2overline(X), $
样本方差为 $1/(n-1)Y$. 由于 $E(1/(n-1)Y)=2sigma^2$，所以 $E(Y)=(n-1)(2sigma^2)=2(n-1)sigma^2$.

*解法2* 记
$ overline(X)'=1/n sum_(i=1)^n X_i, quad overline(X)''=1/n sum_(i=1)^n X_(n+i), $
显然有 $2overline(X)=overline(X)'+overline(X)''$. 因此
$ E(Y) &= E[sum_(i=1)^n (X_i+X_(n+i)-2overline(X))^2] \
&= E{sum_(i=1)^n [(X_i-overline(X)')+(X_(n+i)-overline(X)'')]^2} \
&= E{sum_(i=1)^n [(X_i-overline(X)')^2+2(X_i-overline(X)')(X_(n+i)-overline(X)'')+(X_(n+i)-overline(X)'')^2]} \
&= E[sum_(i=1)^n (X_i-overline(X)')^2]+0+E[sum_(i=1)^n (X_(n+i)-overline(X)'')^2] \
&= (n-1)sigma^2+(n-1)sigma^2 \
&= 2(n-1)sigma^2. $
]
]

#ezexam.question(label: n => [2001 数三 1（5）])[
设总体 $X$ 服从正态分布 $N(0,2^2)$，而 $X_1,X_2,dots,X_15$ 是来自总体 $X$ 的简单随机样本，则随机变量
$ Y=(X_1^2+dots+X_10^2)/(2(X_11^2+dots+X_15^2)) $
服从#fillin(len: 4em)[]分布，参数为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$F$；$(10,5)$.
]
]

#ezexam.question(label: n => [2004 数三 6])[
设总体 $X$ 服从正态分布 $N(mu_1,sigma^2)$，总体 $Y$ 服从正态分布 $N(mu_2,sigma^2)$，$X_1,X_2,dots,X_(n_1)$ 和 $Y_1,Y_2,dots,Y_(n_2)$ 分别是来自总体 $X$ 和 $Y$ 的简单随机样本，则
$ E[(sum_(i=1)^(n_1)(X_i-overline(X))^2+sum_(j=1)^(n_2)(Y_j-overline(Y))^2)/(n_1+n_2-2)]=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$sigma^2$.
]
]

#ezexam.question(label: n => [2005 数一 14])[
设 $X_1,X_2,dots,X_n (n>=2)$ 为来自总体 $N(0,1)$ 的简单随机样本，$overline(X)$ 为样本均值，$S^2$ 为样本方差，则
#choices([$n overline(X) tilde N(0,1)$.],[$n S^2 tilde chi^2(n)$.],[$((n-1)overline(X))/S tilde t(n-1)$.],[$((n-1)X_1^2)/(sum_(i=2)^n X_i^2) tilde F(1,n-1)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2005 数一 23])[
设 $X_1,X_2,dots,X_n (n>2)$ 为来自总体 $N(0,1)$ 的简单随机样本，$overline(X)$ 为样本均值，记 $Y_i=X_i-overline(X),i=1,2,dots,n$. 求：（Ⅰ）$Y_i$ 的方差 $D Y_i,i=1,2,dots,n$；

（Ⅱ）$Y_1$ 与 $Y_n$ 的协方差 $op("Cov")(Y_1,Y_n)$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）
$ D Y_i=D(X_i-overline(X))=D[(1-1/n)X_i-1/n sum_(k=1,k!=i)^n X_k]=(n-1)/n quad (i=1,2,dots,n). $
（Ⅱ）
$ op("Cov")(Y_1,Y_n)&=E(Y_1-E Y_1)(Y_n-E Y_n) \
&=E(X_1-overline(X))(X_n-overline(X)) \
&=E(X_1 X_n)+E(overline(X)^2)-E(X_1 overline(X))-E(X_n overline(X)) \
&=E X_1 E X_n+D overline(X)-1/n E(X_1^2)-1/n sum_(k=2)^n E(X_1 X_k) \
&quad-1/n E(X_n^2)-1/n sum_(k=1)^(n-1)E(X_k X_n)=-1/n. $
]
]

#ezexam.question(label: n => [2006 数三 6])[
设总体 $X$ 的概率密度为 $f(x)=1/2 e^(-|x|) (-infinity<x<+infinity)$，$X_1,X_2,dots,X_n$ 为总体 $X$ 的简单随机样本，其样本方差为 $S^2$，则 $E S^2=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2009 数三 14])[
设 $X_1,X_2,dots,X_m$ 为来自二项分布总体 $B(n,p)$ 的简单随机样本，$overline(X)$ 和 $S^2$ 分别为样本均值和样本方差. 记统计量 $T=overline(X)-S^2$，则 $E T=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$n p^2$.
]
]

#ezexam.question(label: n => [2010 数三 14])[
设 $X_1,X_2,dots,X_n$ 是来自总体 $N(mu,sigma^2)(sigma>0)$ 的简单随机样本，记统计量 $T=1/n sum_(i=1)^n X_i^2$，则 $E T=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$sigma^2+mu^2$.
]
]

#ezexam.question(label: n => [2011 数三 8])[
设总体 $X$ 服从参数为 $lambda(lambda>0)$ 的泊松分布，$X_1,X_2,dots,X_n(n>=2)$ 为来自该总体的简单随机样本，则对于统计量 $T_1=1/n sum_(i=1)^n X_i$ 和 $T_2=1/(n-1)sum_(i=1)^(n-1)X_i+1/n X_n$，有
#choices([$E T_1>E T_2,D T_1>D T_2$.],[$E T_1>E T_2,D T_1<D T_2$.],[$E T_1<E T_2,D T_1>D T_2$.],[$E T_1<E T_2,D T_1<D T_2$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2012 数三 8])[
设 $X_1,X_2,X_3,X_4$ 为来自总体 $N(1,sigma^2) (sigma>0)$ 的简单随机样本，则统计量 $(X_1-X_2)/(|X_3+X_4-2|)$ 的分布为
#choices([$N(0,1)$.],[$t(1)$.],[$chi^2(1)$.],[$F(1,1)$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2014 数三 8])[
设 $X_1,X_2,X_3$ 为来自正态总体 $N(0,sigma^2)$ 的简单随机样本，则统计量 $S=(X_1-X_2)/(sqrt(2)|X_3|)$ 服从的分布为
#choices([$F(1,1)$.],[$F(2,1)$.],[$t(1)$.],[$t(2)$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2015 数三 8])[
设总体 $X tilde.op B(m,theta),X_1,X_2,dots,X_n$ 为来自该总体的简单随机样本，$overline(X)$ 为样本均值，则 $E[sum_(i=1)^n(X_i-overline(X))^2]=$
#choices([$(m-1)n theta(1-theta)$.], [$m(n-1)theta(1-theta)$.], [$(m-1)(n-1)theta(1-theta)$.], [$m n theta(1-theta)$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2016 数三 23])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(3x^2/theta^3 & 0<x<theta,0 & "其他"), $
其中 $theta in(0,+infinity)$ 为未知参数，$X_1,X_2,X_3$ 为来自总体 $X$ 的简单随机样本，令 $T=max{X_1,X_2,X_3}$.

（Ⅰ）求 $T$ 的概率密度；

（Ⅱ）确定 $a$，使得 $E(a T)=theta$.
#ezexam.solution(show-number: false)[
（Ⅰ）总体 $X$ 的分布函数为 $F(x)=cases(0 & x<0,x^3/theta^3 & 0<=x<theta,1 & x>=theta)$. 从而 $T$ 的分布函数为
$ F_T(z)=[F(z)]^3=cases(0 & z<0,z^9/theta^9 & 0<=z<theta,1 & z>=theta), $
所以 $T$ 的概率密度为 $f_T(z)=cases(9z^8/theta^9 & 0<z<theta,0 & "其他")$.
（Ⅱ）$E(T)=integral_(-infinity)^infinity z f_T(z)dif z=integral_0^theta (9z^9)/theta^9 dif z=9/10 theta$，从而 $E(a T)=9/10 a theta$. 令 $E(a T)=theta$，得 $a=10/9$. 所以当 $a=10/9$ 时，$E(a T)=theta$.
]
]

#ezexam.question(label: n => [2017 数一 8、数三 8])[
设 $X_1,X_2,dots,X_n$（$n>=2$）为来自总体 $N(mu,1)$ 的简单随机样本，记 $overline(X)=1/n sum_(i=1)^n X_i$，则下列结论中不正确的是（　）.
#choices([$sum_(i=1)^n (X_i-mu)^2$ 服从 $chi^2$ 分布.],[$2(X_n-X_1)^2$ 服从 $chi^2$ 分布.],[$sum_(i=1)^n (X_i-overline(X))^2$ 服从 $chi^2$ 分布.],[$n(overline(X)-mu)^2$ 服从 $chi^2$ 分布.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2018 数一 8])[
设总体 $X$ 服从正态分布 $N(mu,sigma^2)$，$x_1,x_2,dots,x_n$ 是来自总体 $X$ 的简单随机样本. 据此样本检验假设 $H_0:mu=mu_0$，$H_1:mu!=mu_0$，则（　）.
#choices(
[如果在检验水平 $alpha=0.05$ 下拒绝 $H_0$，那么在检验水平 $alpha=0.01$ 下必拒绝 $H_0$.],
[如果在检验水平 $alpha=0.05$ 下拒绝 $H_0$，那么在检验水平 $alpha=0.01$ 下必接受 $H_0$.],
[如果在检验水平 $alpha=0.05$ 下接受 $H_0$，那么在检验水平 $alpha=0.01$ 下必拒绝 $H_0$.],
[如果在检验水平 $alpha=0.05$ 下接受 $H_0$，那么在检验水平 $alpha=0.01$ 下必接受 $H_0$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2018 数三 8])[
设 $X_1,X_2,dots,X_n$（$n>=2$）为来自总体 $N(mu,sigma^2)$（$sigma>0$）的简单随机样本. 令 $overline(X)=1/n sum_(i=1)^n X_i$，$S=sqrt(1/(n-1) sum_(i=1)^n (X_i-overline(X))^2)$，$S^*=sqrt(1/n sum_(i=1)^n (X_i-mu)^2)$，则（　）.
#choices([$sqrt(n)(overline(X)-mu)/S tilde.op t(n)$], [$sqrt(n)(overline(X)-mu)/S tilde.op t(n-1)$], [$sqrt(n)(overline(X)-mu)/(S^*) tilde.op t(n)$], [$sqrt(n)(overline(X)-mu)/(S^*) tilde.op t(n-1)$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2021 数三 9])[
设 $(X_1,Y_1),(X_2,Y_2),dots,(X_n,Y_n)$ 为来自总体 $N(mu_1,mu_2;sigma_1^2,sigma_2^2;rho)$ 的简单随机样本. 令 $theta=mu_1-mu_2$，$overline(X)=1/n sum_(i=1)^n X_i$，$overline(Y)=1/n sum_(i=1)^n Y_i$，$hat(theta)=overline(X)-overline(Y)$，则（　）.
#choices([$E(hat(theta))=theta,D(hat(theta))=(sigma_1^2+sigma_2^2)/n$.],[$E(hat(theta))=theta,D(hat(theta))=(sigma_1^2+sigma_2^2-2rho sigma_1 sigma_2)/n$.],[$E(hat(theta))!=theta,D(hat(theta))=(sigma_1^2+sigma_2^2)/n$.],[$E(hat(theta))!=theta,D(hat(theta))=(sigma_1^2+sigma_2^2-2rho sigma_1 sigma_2)/n$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2023 数一 9、数三 9])[
设 $X_1,dots,X_n$ 为来自总体 $N(mu_1,sigma^2)$ 的简单随机样本，$Y_1,dots,Y_m$ 为来自总体 $N(mu_2,2sigma^2)$ 的简单随机样本，且两样本相互独立. 记 $overline(X)=sum X_i/n$，$overline(Y)=sum Y_i/m$，$S_1^2=sum(X_i-overline(X))^2/(n-1)$，$S_2^2=sum(Y_i-overline(Y))^2/(m-1)$，则（　）.
#choices([$S_1^2/S_2^2~F(n,m)$.],[$S_1^2/S_2^2~F(n-1,m-1)$.],[$2S_1^2/S_2^2~F(n,m)$.],[$2S_1^2/S_2^2~F(n-1,m-1)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2023 数三 10])[
设 $X_1,X_2$ 为来自总体 $N(mu,sigma^2)$ 的简单随机样本，其中 $sigma>0$ 是未知参数. 若 $hat(sigma)=a abs(X_1-X_2)$ 满足 $E(hat(sigma))=sigma$，则 $a=$（　）.
#choices([$sqrt(pi)/2$.],[$sqrt(2pi)/2$.],[$sqrt(pi)$.],[$sqrt(2pi)$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2024 数三 22])[
设总体 $X$ 服从 $[0,theta]$ 上的均匀分布，其中 $theta in (0,+infinity)$ 为未知参数.$X_1,X_2,dots,X_n$ 是来自总体 $X$ 的简单随机样本，记 $X_((n))=max{X_1,X_2,dots,X_n}$，$T_c=c X_((n))$.

（1）求 $c$，使得 $E(T_c)=theta$；

（2）记 $h(c)=E(T_c-theta)^2$，求 $c$ 使得 $h(c)$ 最小.
#ezexam.solution(show-number: false)[
解　（1）$X$ 的分布函数为 $F(x)=cases(0&x<0,x/theta&0<=x<=theta,1&x>=theta)$，则 $X_((n))$ 的概率密度为
$ f_((n))(x)=n[F(x)]^(n-1) F'(x)=cases(n/theta^n x^(n-1)&0<=x<=theta,0&"其他，") $
从而
$ E X_((n))=integral_(-infinity)^(+infinity) x f_((n))(x) dif x=integral_0^theta n/theta^n x^n dif x=n/(n+1)theta. $
故 $E T_c=(c n)/(n+1)theta$，所以当 $c=(n+1)/n$ 时，$E(T_c)=theta$.

（2）由（1）知
$ E X_((n))^2=integral_(-infinity)^(+infinity) x^2 f_((n))(x) dif x=integral_0^theta n/theta^n x^(n+1) dif x=n/(n+2)theta^2. $
则 $h(c)=E(T_c-theta)^2=theta^2 (n/(n+2)c^2-2n/(n+1)c+1)$. 所以当 $c=(n+2)/(n+1)$ 时，$h(c)$ 最小.
]
]

#ezexam.question(label: n => [2025 数一 9、数三 9])[
设 $X_1,X_2,dots,X_20$ 是来自总体 $B(1,0.1)$ 的简单随机样本. 令 $T=sum_(i=1)^20 X_i$，利用泊松分布近似表示二项分布的方法可得 $P{T<=1} approx$（　）.
#choices([$1/e^2$],[$2/e^2$],[$3/e^2$],[$4/e^2$])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2025 数三 10])[
设总体 $X$ 的分布函数为 $F(x)$，$X_1,X_2,dots,X_n$ 是来自总体 $X$ 的简单随机样本，样本的经验分布函数为 $F_n(x)$. 对于给定的 $x$（$0<F(x)<1$），$D(F_n(x))=$（　）.
#choices([$F(x)(1-F(x))$],[$F(x)^2$],[$1/n F(x)(1-F(x))$],[$1/n F(x)^2$])
#ezexam.solution(show-number: false)[
C.
]
]
