#import "../../template.typ": collection
#show: collection.with(title: "常数项级数分类汇编", subject: "常数项级数")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：常数项级数

#ezexam.question(label: n => [1987 数一 2（3）])[
设常数 $k>0$，则级数 $sum_(n=1)^infinity (-1)^n (k+n)/n^2$（　）.
#choices([发散.],[绝对收敛.],[条件收敛.],[敛散性与 $k$ 的取值有关.])
#ezexam.solution(show-number: false)[
$frac(k+n,n^2) tilde frac(1,n)$，所以原级数不绝对收敛. 又因为 $sum_(n=1)^infinity(-1)^n frac(k,n^2)$ 和 $sum_(n=1)^infinity(-1)^n frac(1,n)$ 都收敛，所以原级数为条件收敛，故选 C. 或从 $sum_(n=1)^infinity frac((-1)^n k,n^2)$ 绝对收敛而 $sum_(n=1)^infinity(-1)^n frac(n,n^2)$ 条件收敛，得出原级数条件收敛. 注：条件收敛级数与绝对收敛级数之和为条件收敛级数.
]
]

#ezexam.question(label: n => [1987 数三 1（3）])[
若级数 $sum_(n=1)^infinity a_n$ 与 $sum_(n=1)^infinity b_n$ 均发散，则级数 $sum_(n=1)^infinity (a_n+b_n)$ 必发散.（　）
#ezexam.solution(show-number: false)[
此判断错误. 易举出反例：令 $a_n=1,b_n=-1$，显然 $sum_(n=1)^infinity a_n$ 发散，$sum_(n=1)^infinity b_n$ 发散，但 $sum_(n=1)^infinity(a_n+b_n)$ 收敛. 注　敛散性有如下结论：

（1）若 $sum a_n$ 和 $sum b_n$ 均收敛，则 $sum(a_n+b_n)$ 也收敛；若 $sum a_n$ 收敛，$sum b_n$ 发散，则 $sum(a_n+b_n)$ 发散.

（2）若 $sum a_n$ 收敛，则任意加括号后组成的新级数仍收敛；若 $sum a_n$ 加括号后的级数发散，则原级数必定发散.
]
]

#ezexam.question(label: n => [1988 数三 8])[
讨论级数 $sum_(n=1)^infinity (n+1)!/n^(n+1)$ 的敛散性.
#ezexam.solution(show-number: false)[
令 $u_n=frac((n+1)!,n^(n+1))$，则
$ lim_(n->infinity)frac(u_(n+1),u_n)&=lim_(n->infinity)frac(frac((n+2)!,(n+1)^(n+2)),frac((n+1)!,n^(n+1))) \
&=lim_(n->infinity)frac(1,(1+1/n)^n)frac(n(n+2),(n+1)^2)=frac(1,e)<1. $
故达朗贝尔判别法知，级数 $sum_(n=1)^infinity frac((n+1)!,n^(n+1))$ 收敛. 注：此题考查正项级数收敛的达朗贝尔判别法（比值判别法）：$lim_(n->infinity)frac(u_(n+1),u_n)=l$，则 $l<1$ 时，级数 $sum_(n=1)^infinity u_n$ 收敛；$l>1$ 时，发散；$l=1$ 时，不能做出结论. 使用达朗贝尔判别法不需另找级数比较，但当 $l=1$ 时必须使用其他办法讨论.
]
]

#ezexam.question(label: n => [1988 数三 9])[
设级数 $sum_(n=1)^infinity a_n^2$ 与 $sum_(n=1)^infinity b_n^2$ 均收敛，求证：级数 $sum_(n=1)^infinity a_n b_n$ 绝对收敛.
#ezexam.solution(show-number: false)[
显然应使用比较判别法. 因为 $|a_n b_n|<=frac(a_n^2+b_n^2,2)$，而 $sum_(n=1)^infinity a_n^2$ 和 $sum_(n=1)^infinity b_n^2$ 均收敛，则 $sum_(n=1)^infinity frac(1,2)(a_n^2+b_n^2)$ 也收敛. 由比较判别法知 $sum_(n=1)^infinity|a_n b_n|$ 收敛，即 $sum_(n=1)^infinity a_n b_n$ 绝对收敛. 注：此题考查了绝对收敛的概念和正项级数收敛的比较判别法：若 $0<=u_n<=v_n$，则级数 $sum_(n=1)^infinity v_n$ 收敛时，级数 $sum_(n=1)^infinity u_n$ 收敛；当级数 $sum_(n=1)^infinity u_n$ 发散时，级数 $sum_(n=1)^infinity v_n$ 发散.
]
]

#ezexam.question(label: n => [1990 数一 2（3）])[
设 $a$ 为常数，则级数 $sum_(n=1)^infinity ((sin(n a))/n^2-1/sqrt(n))$（　）.
#choices([绝对收敛.],[条件收敛.],[发散.],[收敛性与 $a$ 的取值有关.])
#ezexam.solution(show-number: false)[
因为 $|frac(sin(n a),n^2)|<=frac(1,n^2)$，所以 $sum_(n=1)^infinity frac(sin(n a),n^2)$ 绝对收敛，而 $sum_(n=1)^infinity frac(1,sqrt(n))$ 发散. 故原级数发散，选 C.
]
]

#ezexam.question(label: n => [1991 数一 2（3）、数二 2（3）])[
已知级数 $sum_(n=1)^infinity (-1)^(n-1) a_n=2$，$sum_(n=1)^infinity a_(2n-1)=5$，则级数 $sum_(n=1)^infinity a_n$ 等于
#choices([3.],[7.],[8.],[9.])
#ezexam.solution(show-number: false)[
*C.* 奇数项部分和趋于5，由交错形式的偶数部分和可知偶数项和为 $5-2=3$. 又 $a_n arrow 0$，故原级数收敛，和为 $5+3=8$.
]
]

#ezexam.question(label: n => [1991 数四 2（2）])[
设 $0<=a_n<1/n$（$n=1,2,dots$），则下列级数中肯定收敛的是
#choices([$sum_(n=1)^infinity a_n$.],[$sum_(n=1)^infinity (-1)^n a_n$.],[$sum_(n=1)^infinity sqrt(a_n)$.],[$sum_(n=1)^infinity (-1)^n a_n^2$.])
#ezexam.solution(show-number: false)[
*D.* 因 $0<=a_n^2<1/n^2$，由比较判别法知D项绝对收敛. 题设未保证 $a_n$ 单调，故不能直接对B项使用莱布尼茨判别法.
]
]

#ezexam.question(label: n => [1992 数一 2（2）])[
级数 $sum_(n=1)^infinity (-1)^n(1-cos(alpha/n))$（常数 $alpha>0$）（　）.
#choices([发散.],[条件收敛.],[绝对收敛.],[收敛性与 $alpha$ 有关.])
#ezexam.solution(show-number: false)[
$1-cos(a/n)>0$，故 $sum_(n=1)^infinity (1-cos(a/n))$ 为正项级数，且
$ lim_(n->infinity)frac(1-cos(a/n),a^2/(2n^2))=1. $
级数 $sum_(n=1)^infinity frac(a^2,2n^2)$ 收敛（$p$ 级数，$p=2$），由比较判别法的极限形式，正项级数收敛，所以所给交错级数绝对收敛，选 C. 注：判断正项级数是否收敛，通常注意 $a_n$ 关于 $1/n$ 的阶数，与 $p$ 级数比较.
]
]

#ezexam.question(label: n => [1993 数一 5、数二 5])[
求级数 $sum_(n=0)^infinity ((-1)^n (n^2-n+1))/2^n$ 之和.
#ezexam.solution(show-number: false)[
由几何级数逐项求导，$sum_(n=0)^infinity n(n-1)x^n=2x^2/(1-x)^3$（$abs(x)<1$）. 令 $x=-1/2$，得该项之和为 $4/27$. 又 $sum_(n=0)^infinity (-1/2)^n=2/3$，所以所求和为 $4/27+2/3=22/27$.
]
]

#ezexam.question(label: n => [1993 数四 1（3）])[
级数 $sum_(n=0)^infinity (ln 3)^n/2^n$ 的和为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
这是公比 $ln 3/2∈(0,1)$ 的几何级数，其和为 $1/(1-ln 3/2)=2/(2-ln 3)$.
]
]

#ezexam.question(label: n => [1994 数一 2（3）、数二 2（3）、数四 2（2）])[
设常数 $lambda>0$，且级数 $sum_(n=1)^infinity a_n^2$ 收敛，则级数 $sum_(n=1)^infinity (-1)^n abs(a_n)/sqrt(n^2+lambda)$（　）.
#choices[发散][条件收敛][绝对收敛][收敛性与 $lambda$ 有关]
#ezexam.solution(show-number: false)[
C. 由 $abs(a_n)/sqrt(n^2+lambda)<=1/2(a_n^2+1/(n^2+lambda))$ 及比较判别法，知绝对值级数收敛.
]
]

#ezexam.question(label: n => [1994 数一 6、数二 6])[
设 $f(x)$ 在点 $x=0$ 的某一邻域内具有二阶连续导数，且 $lim_(x arrow 0)f(x)/x=0$，证明级数 $sum_(n=1)^infinity f(1/n)$ 绝对收敛.
#ezexam.solution(show-number: false)[
由条件得 $f(0)=f'(0)=0$. 泰勒公式给出 $f(x)=1/2 f''(theta x)x^2$，$0<theta<1$. 在原点附近取闭区间，由连续性存在 $M>0$ 使 $abs(f'')<=M$. 于是充分大的 $n$ 有 $abs(f(1/n))<=M/(2n^2)$. 由 $sum 1/n^2$ 收敛及比较判别法即得结论.
]
]

#ezexam.question(label: n => [1995 数一 2（4）、数二 2（4）])[
设 $u_n=(-1)^n ln(1+1/sqrt(n))$，则（　）.
#choices[$sum_(n=1)^infinity u_n$ 与 $sum_(n=1)^infinity u_n^2$ 都收敛][$sum_(n=1)^infinity u_n$ 与 $sum_(n=1)^infinity u_n^2$ 都发散][$sum_(n=1)^infinity u_n$ 收敛而 $sum_(n=1)^infinity u_n^2$ 发散][$sum_(n=1)^infinity u_n$ 发散而 $sum_(n=1)^infinity u_n^2$ 收敛]
#ezexam.solution(show-number: false)[
C. 前者由莱布尼茨判别法收敛，后者因 $u_n^2∼1/n$ 而发散.
]
]

#ezexam.question(label: n => [1996 数一 2（3）])[
设 $a_n>0$（$n=1,2,dots$），且 $sum_(n=1)^infinity a_n$ 收敛，常数 $lambda in (0,pi/2)$，则级数 $sum_(n=1)^infinity (-1)^n (n tan(lambda/n))a_(2n)$（　）.
#choices[绝对收敛][条件收敛][发散][敛散性与 $lambda$ 有关]
#ezexam.solution(show-number: false)[
A.$n tan(lambda/n) arrow lambda$，故此因子有界，而正项子级数 $sum a_(2n)$ 收敛，由比较判别法得绝对收敛.
]
]

#ezexam.question(label: n => [1996 数一 5])[
求级数 $sum_(n=2)^infinity 1/((n^2-1)2^n)$ 的和.
#ezexam.solution(show-number: false)[
令 $s(x)=sum_(n=2)^infinity x^n/(n^2-1)$，利用 $1/(n^2-1)=1/2 (1/(n-1)-1/(n+1))$ 及 $sum_(n=1)^infinity x^n/n=-ln(1-x)$，得
$ s(x)=(2+x)/4+(1-x^2)/(2x)ln(1-x), quad 0<abs(x)<1. $
因此所求和为 $s(1/2)=5/8-3/4 ln 2$.
]
]

#ezexam.question(label: n => [1996 数四 2（2）])[
下述各选项正确的是（　）.
#choices[若 $sum_(n=1)^infinity u_n^2$ 和 $sum_(n=1)^infinity v_n^2$ 都收敛，则 $sum_(n=1)^infinity (u_n+v_n)^2$ 收敛][若 $sum_(n=1)^infinity abs(u_n v_n)$ 收敛，则 $sum_(n=1)^infinity u_n^2$ 与 $sum_(n=1)^infinity v_n^2$ 都收敛][若正项级数 $sum_(n=1)^infinity u_n$ 发散，则 $u_n>=1/n$][若 $sum_(n=1)^infinity u_n$ 收敛，且 $u_n>=v_n$，则 $sum_(n=1)^infinity v_n$ 也收敛]
#ezexam.solution(show-number: false)[
A. 由 $(u_n+v_n)^2<=2u_n^2+2v_n^2$，应用比较判别法即得.
]
]

#ezexam.question(label: n => [1997 数一 6])[
设 $a_1=2$，$a_(n+1)=1/2 (a_n+1/a_n)$（$n=1,2,dots$）. 证明：

（1）$lim_(n arrow infinity)a_n$ 存在；

（2）级数 $sum_(n=1)^infinity (a_n/a_(n+1)-1)$ 收敛.
#ezexam.solution(show-number: false)[
（1）由算术—几何平均不等式，$a_(n+1)>=1$；又 $a_(n+1)-a_n=(1-a_n^2)/(2a_n)<=0$. 故数列单调有下界，极限存在，且由递推式知极限为1.

（2）有 $0<=a_n/a_(n+1)-1<=(a_n-a_(n+1))$. 而 $sum_(n=1)^m (a_n-a_(n+1))=a_1-a_(m+1)arrow 1$，由比较判别法，所给级数收敛.
]
]

#ezexam.question(label: n => [1998 数一 8])[
设正项数列 $ {a_n} $ 单调减少，且级数 $sum_(n=1)^infinity (-1)^n a_n$ 发散，问级数 $sum_(n=1)^infinity (frac(1,a_n+1))^n$ 是否收敛？并说明理由.
#ezexam.solution(show-number: false)[
级数 $sum_(n=1)^infinity (frac(1,a_n+1))^n$ 收敛. （1分）

理由：由于正项数列 $ {a_n} $ 单调减少有下界，故 $lim_(n -> infinity) a_n$ 存在，记这个极限值为 $a$，则 $a>=0$. （2分）

若 $a=0$，则由莱布尼兹定理知 $sum_(n=1)^infinity (-1)^n a_n$ 收敛，与题设矛盾，故 $a>0$. （3分）

于是 $frac(1,a_n+1)<frac(1,a+1)<1$，从而
$ (frac(1,a_n+1))^n<(frac(1,a+1))^n. $
而 $sum_(n=1)^infinity (frac(1,a+1))^n$ 是公比为 $frac(1,a+1)<1$ 的几何级数，故收敛. 因此由比较判别法知原级数收敛. （5分）

注：（1）若未说明 $a>0$，本题至多给2分.（2）本题也可用根值法判敛.
]
]

#ezexam.question(label: n => [1998 数三 7])[
设有两条抛物线 $y=n x^2+frac(1,n)$ 和 $y=(n+1)x^2+frac(1,n+1)$，记它们交点的横坐标的绝对值为 $a_n$.

（1）求这两条抛物线所围成的平面图形的面积 $S_n$；

（2）求级数 $sum_(n=1)^infinity frac(S_n,a_n)$ 的和.
#ezexam.solution(show-number: false)[
由 $y=n x^2+frac(1,n)$ 与 $y=(n+1)x^2+frac(1,n+1)$ 得
$ a_n=frac(1,sqrt(n(n+1))). quad "（2分）" $
因图形关于 $y$ 轴对称，所以
$ S_n&=2integral_0^(a_n) [n x^2+frac(1,n)-(n+1)x^2-frac(1,n+1)] dif x \
&=2integral_0^(a_n) [frac(1,n(n+1))-x^2] dif x \
&=frac(4,3)frac(1,n(n+1)sqrt(n(n+1))). quad "（4分）" $
因此
$ frac(S_n,a_n)=frac(4,3)frac(1,n(n+1))=frac(4,3)(frac(1,n)-frac(1,n+1)), quad "（5分）" $
从而
$ sum_(n=1)^infinity frac(S_n,a_n)=lim_(n -> infinity)sum_(k=1)^n frac(S_k,a_k)=lim_(n -> infinity)[frac(4,3)(1-frac(1,n+1))]=frac(4,3). quad "（6分）" $
]
]

#ezexam.question(label: n => [1999 数一 9])[
设 $a_n=integral_0^(frac(pi,4)) tan^n x dif x$，

（1）求 $sum_(n=1)^infinity frac(1,n)(a_n+a_(n+2))$ 的值；

（2）试证：对任意的常数 $lambda>0$，级数 $sum_(n=1)^infinity frac(a_n,n^lambda)$ 收敛.
#ezexam.solution(show-number: false)[
（1）因为
$ frac(1,n)(a_n+a_(n+2))&=frac(1,n)integral_0^(frac(pi,4)) tan^n x(1+tan^2 x)dif x \
&=frac(1,n)integral_0^(frac(pi,4)) tan^n x sec^2 x dif x \
&=frac(1,n)integral_0^1 t^n dif t quad (tan x=t) \
&=frac(1,n(n+1)), quad "（2分）" \
S_n&=sum_(i=1)^n frac(1,i)(a_i+a_(i+2))=sum_(i=1)^n frac(1,i(i+1))=1-frac(1,n+1), $
所以
$ sum_(n=1)^infinity frac(1,n)(a_n+a_(n+2))=lim_(n -> infinity) S_n=1. quad "（4分）" $
（2）因为
$ a_n&=integral_0^(frac(pi,4)) tan^n x dif x=integral_0^1 frac(t^n,1+t^2)dif t quad (tan x=t) \
&<integral_0^1 t^n dif t=frac(1,n+1), quad "（6分）" $
所以 $frac(a_n,n^lambda)<frac(1,n^lambda (n+1))<frac(1,n^(lambda+1))$，由 $lambda+1>1$，知 $sum_(n=1)^infinity frac(1,n^(lambda+1))$ 收敛，从而 $sum_(n=1)^infinity frac(a_n,n^lambda)$ 收敛. （7分）
]
]

#ezexam.question(label: n => [1999 数三 1（2）])[
$sum_(n=1)^infinity n(frac(1,2))^(n-1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
4.
]
]

#ezexam.question(label: n => [1999 数二 10])[
设 $f(x)$ 是区间 $[0,+infinity)$ 上单调减少且非负的连续函数，$a_n=sum_(k=1)^n f(k)-integral_1^n f(x)dif x$（$n=1,2,dots$），证明数列 $ {a_n} $ 的极限存在.
#ezexam.solution(show-number: false)[
由题设可得
$ f(k+1)<=integral_k^(k+1) f(x)dif x<=f(k) quad (k=1,2,dots), quad "（2分）" $
因此
$ a_n&=sum_(k=1)^n f(k)-integral_1^n f(x)dif x \
&=sum_(k=1)^n f(k)-sum_(k=1)^(n-1)integral_k^(k+1) f(x)dif x \
&=sum_(k=1)^(n-1)[f(k)-integral_k^(k+1) f(x)dif x]+f(n)>=0, quad "（5分）" $
即数列 $ {a_n} $ 有下界. 又
$ a_(n+1)-a_n=f(n+1)-integral_n^(n+1) f(x)dif x<=0, $
即数列 $ {a_n} $ 单调下降，故由单调有界数列必有极限的准则知数列 $ {a_n} $ 的极限存在. （7分）
]
]

#ezexam.question(label: n => [2000 数一 2（3）])[
设级数 $sum_(n=1)^infinity u_n$ 收敛，则必收敛的级数为（　）.
#choices[$sum_(n=1)^infinity (-1)^n frac(u_n,n)$.][$sum_(n=1)^infinity u_n^2$.][$sum_(n=1)^infinity (u_(2n-1)-u_(2n))$.][$sum_(n=1)^infinity (u_n+u_(n+1))$.]
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2000 数三 7])[
设 $I_n=integral_0^(pi/4)sin^n x cos x dif x$，$n=0,1,2,dots$，求 $sum_(n=0)^infinity I_n$.
#ezexam.solution(show-number: false)[
由
$ I_n=integral_0^(pi/4)sin^n x dif(sin x)=frac(1,n+1)(sin x)^(n+1)|_0^(pi/4)=frac(1,n+1)(frac(sqrt(2),2))^(n+1), $
有
$ sum_(n=0)^infinity I_n=sum_(n=0)^infinity frac(1,n+1)(frac(sqrt(2),2))^(n+1). quad "（2分）" $
令 $S(x)=sum_(n=0)^infinity frac(1,n+1)x^(n+1)$，则其收敛半径 $R=1$，在 $(-1,1)$ 内有
$ S'(x)=sum_(n=0)^infinity x^n=frac(1,1-x). quad "（3分）" $
于是
$ S(x)=integral_0^x frac(1,1-t)dif t=-ln|1-x|. quad "（4分）" $
令 $x=frac(sqrt(2),2)in(-1,1)$，则
$ S(frac(sqrt(2),2))=sum_(n=0)^infinity frac(1,n+1)(frac(sqrt(2),2))^(n+1)=-ln|1-frac(sqrt(2),2)|. $
从而
$ sum_(n=0)^infinity I_n=sum_(n=0)^infinity integral_0^(pi/4)sin^n x cos x dif x=ln(2+sqrt(2)). quad "（6分）" $
]
]

#ezexam.question(label: n => [2001 数三 8])[
已知 $f_n (x)$ 满足
$ f'_n (x)=f_n (x)+x^(n-1)e^x quad (n #text[为正整数]), $
且 $f_n (1)=e/n$，求函数项级数 $sum_(n=1)^infinity f_n (x)$ 之和.
#ezexam.solution(show-number: false)[
*解* 由已知条件可见，$f'_n (x)-f_n (x)=x^(n-1)e^x$，其通解为
$ f_n (x)=e^(integral dif x)(integral x^(n-1)e^x e^(-integral dif x) dif x+C)=e^x (x^n/n+C). $
由条件 $f_n (1)=e/n$，得 $C=0$，故 $f_n (x)=(x^n e^x)/n$. 从而
$ sum_(n=1)^infinity f_n (x)=sum_(n=1)^infinity (x^n e^x)/n=e^x sum_(n=1)^infinity x^n/n. $
记 $s(x)=sum_(n=1)^infinity x^n/n$，其收敛域为 $[-1,1)$，当 $x in (-1,1)$ 时，有
$ s'(x)=sum_(n=1)^infinity x^(n-1)=1/(1-x), $
故 $s(x)=integral_0^x 1/(1-t) dif t=-ln(1-x)$. 当 $x=-1$ 时，$sum_(n=1)^infinity f_n (x)=-e^(-1) ln 2$. 于是，当 $-1<=x<1$ 时，有
$ sum_(n=1)^infinity f_n (x)=-e^x ln(1-x). $
]
]

#ezexam.question(label: n => [2002 数一 2（2）])[
设 $u_n != 0 (n=1,2,3,dots)$，且 $lim_(n->infinity) n/u_n=1$，则级数 $sum_(n=1)^infinity (-1)^(n+1)(1/u_n+1/u_(n+1))$（　）.
#choices[发散.][绝对收敛.][条件收敛.][收敛性根据所给条件不能判定.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2003 数三 2（3）])[
设 $p_n=(a_n+|a_n|)/2,q_n=(a_n-|a_n|)/2,n=1,2,dots$，则下列命题正确的是（　）.
#choices[若 $sum_(n=1)^infinity a_n$ 条件收敛，则 $sum_(n=1)^infinity p_n$ 与 $sum_(n=1)^infinity q_n$ 都收敛.][若 $sum_(n=1)^infinity a_n$ 绝对收敛，则 $sum_(n=1)^infinity p_n$ 与 $sum_(n=1)^infinity q_n$ 都收敛.][若 $sum_(n=1)^infinity a_n$ 条件收敛，则 $sum_(n=1)^infinity p_n$ 与 $sum_(n=1)^infinity q_n$ 的敛散性都不定.][若 $sum_(n=1)^infinity a_n$ 绝对收敛，则 $sum_(n=1)^infinity p_n$ 与 $sum_(n=1)^infinity q_n$ 的敛散性都不定.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2004 数一 9])[
设 $sum_(n=1)^infinity a_n$ 为正项级数，下列结论中正确的是
#choices([若 $lim_(n->infinity) n a_n=0$，则级数 $sum_(n=1)^infinity a_n$ 收敛.],[若存在非零常数 $lambda$，使得 $lim_(n->infinity) n a_n=lambda$，则级数 $sum_(n=1)^infinity a_n$ 发散.],[若级数 $sum_(n=1)^infinity a_n$ 收敛，则 $lim_(n->infinity) n^2 a_n=0$.],[若级数 $sum_(n=1)^infinity a_n$ 发散，则存在非零常数 $lambda$，使得 $lim_(n->infinity) n a_n=lambda$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2004 数一 18])[
设有方程 $x^n+n x-1=0$，其中 $n$ 为正整数. 证明此方程存在唯一正实根 $x_n$，并证明当 $a>1$ 时，级数 $sum_(n=1)^infinity x_n^a$ 收敛.
#ezexam.solution(show-number: false)[
证　记 $f_n(x)=x^n+n x-1$. 当 $x>0$ 时，$f_n'(x)=n x^(n-1)+n>0$，故 $f_n(x)$ 在 $[0,+infinity)$ 上单调增加. 而 $f_n(0)=-1<0,f_n(1)=n>0$，由连续函数的介值定理知 $x^n+n x-1=0$ 存在唯一正实根 $x_n$. 由 $x_n^n+n x_n-1=0$ 与 $x_n>0$ 知
$ 0<x_n=(1-x_n^n)/n<1/n, $
故当 $a>1$ 时，$0<x_n^a<(1/n)^a$. 而正项级数 $sum_(n=1)^infinity (1/n)^a$ 收敛，所以当 $a>1$ 时，级数 $sum_(n=1)^infinity x_n^a$ 收敛.
]
]

#ezexam.question(label: n => [2004 数三 10])[
设有以下命题：

①若 $sum_(n=1)^infinity(u_(2n-1)+u_(2n))$ 收敛，则 $sum_(n=1)^infinity u_n$ 收敛；

②若 $sum_(n=1)^infinity u_n$ 收敛，则 $sum_(n=1)^infinity u_(n+1000)$ 收敛；

③若 $lim_(n->infinity)u_(n+1)/u_n>1$，则 $sum_(n=1)^infinity u_n$ 发散；

④若 $sum_(n=1)^infinity(u_n+v_n)$ 收敛，则 $sum_(n=1)^infinity u_n,sum_(n=1)^infinity v_n$ 都收敛. 则以上命题中正确的是
#choices[①②.][②③.][③④.][①④.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2005 数三 9])[
设 $a_n>0,n=1,2,dots$，若 $sum_(n=1)^infinity a_n$ 发散，$sum_(n=1)^infinity(-1)^(n-1)a_n$ 收敛，则下列结论正确的是
#choices([$sum_(n=1)^infinity a_(2n-1)$ 收敛，$sum_(n=1)^infinity a_(2n)$ 发散.],[$sum_(n=1)^infinity a_(2n)$ 收敛，$sum_(n=1)^infinity a_(2n-1)$ 发散.],[$sum_(n=1)^infinity(a_(2n-1)+a_(2n))$ 收敛.],[$sum_(n=1)^infinity(a_(2n-1)-a_(2n))$ 收敛.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2006 数一 9、数三 9])[
若级数 $sum_(n=1)^infinity a_n$ 收敛，则级数
#choices([$sum_(n=1)^infinity |a_n|$ 收敛.],[$sum_(n=1)^infinity(-1)^n a_n$ 收敛.],[$sum_(n=1)^infinity a_n a_(n+1)$ 收敛.],[$sum_(n=1)^infinity(a_n+a_(n+1))/2$ 收敛.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2008 数三 19])[
设银行存款的年利率为 $r=0.05$，并依年复利计算. 某基金会希望通过存款 $A$ 万元实现第一年提取19万元，第二年提取28万元，……，第 $n$ 年提取 $(10+9n)$ 万元，并能按此规律一直提取下去，问 $A$ 至少应为多少万元？
#ezexam.solution(show-number: false)[
解　设 $A_n$ 为用于第 $n$ 年提取 $(10+9n)$ 万元的贴现值，则
$ A_n=(1+r)^(-n)(10+9n), $
故
$ A=sum_(n=1)^infinity A_n=sum_(n=1)^infinity (10+9n)/(1+r)^n \
=10sum_(n=1)^infinity 1/(1+r)^n+sum_(n=1)^infinity (9n)/(1+r)^n \
=200+9sum_(n=1)^infinity n/(1+r)^n. $
设 $S(x)=sum_(n=1)^infinity n x^n$，$x in (-1,1)$. 因为
$ S(x)=x(sum_(n=1)^infinity x^n)'=x(x/(1-x))'=x/(1-x)^2, quad x in (-1,1), $
所以 $S(1/(1+r))=S(1/1.05)=420$（万元），故 $A=200+9 times 420=3980$（万元），即至少应存入3980万元.
]
]

#ezexam.question(label: n => [2009 数一 4])[
设有两个数列 ${a_n},{b_n}$，若 $lim_(n->infinity)a_n=0$，则
#choices([当 $sum_(n=1)^infinity b_n$ 收敛时，$sum_(n=1)^infinity a_n b_n$ 收敛.],[当 $sum_(n=1)^infinity b_n$ 发散时，$sum_(n=1)^infinity a_n b_n$ 发散.],[当 $sum_(n=1)^infinity|b_n|$ 收敛时，$sum_(n=1)^infinity a_n^2 b_n^2$ 收敛.],[当 $sum_(n=1)^infinity|b_n|$ 发散时，$sum_(n=1)^infinity a_n^2 b_n^2$ 发散.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2009 数一 16])[
设 $a_n$ 为曲线 $y=x^n$ 与 $y=x^(n+1)(n=1,2,dots)$ 所围成区域的面积，记 $S_1=sum_(n=1)^infinity a_n,S_2=sum_(n=1)^infinity a_(2n-1)$，求 $S_1$ 与 $S_2$ 的值.
#ezexam.solution(show-number: false)[
解　曲线 $y=x^n$ 与 $y=x^(n+1)$ 的交点为 $(0,0)$ 和 $(1,1)$，所围区域的面积
$ a_n=integral_0^1(x^n-x^(n+1))dif x=1/(n+1)-1/(n+2). $
$ S_1=sum_(n=1)^infinity a_n=sum_(n=1)^infinity(1/(n+1)-1/(n+2))=1/2, $
$ S_2=sum_(n=1)^infinity a_(2n-1)=sum_(n=1)^infinity(1/(2n)-1/(2n+1))=sum_(n=2)^infinity(-1)^n 1/n. $
考察幂级数 $sum_(n=1)^infinity((-1)^n)/n x^n$，知其收敛域为 $(-1,1]$，和函数为 $-ln(1+x)$. 因为 $S(x)=sum_(n=2)^infinity((-1)^n)/n x^n=x-ln(1+x)$，令 $x=1$，得
$ S_2=sum_(n=1)^infinity a_(2n-1)=S(1)=1-ln 2. $
]
]

#ezexam.question(label: n => [2011 数三 3])[
设 ${u_n}$ 是数列，则下列命题正确的是
#choices([若 $sum_(n=1)^infinity u_n$ 收敛，则 $sum_(n=1)^infinity(u_(2n-1)+u_(2n))$ 收敛.],[若 $sum_(n=1)^infinity(u_(2n-1)+u_(2n))$ 收敛，则 $sum_(n=1)^infinity u_n$ 收敛.],[若 $sum_(n=1)^infinity u_n$ 收敛，则 $sum_(n=1)^infinity(u_(2n-1)-u_(2n))$ 收敛.],[若 $sum_(n=1)^infinity(u_(2n-1)-u_(2n))$ 收敛，则 $sum_(n=1)^infinity u_n$ 收敛.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2012 数三 4])[
已知级数 $sum_(n=1)^infinity(-1)^n sqrt(n)sin(1/n^alpha)$ 绝对收敛，级数 $sum_(n=1)^infinity(-1)^n/n^(2-alpha)$ 条件收敛，则
#choices([$0<alpha<=1/2$.],[$1/2<alpha<=1$.],[$1<alpha<=3/2$.],[$3/2<alpha<2$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2013 数三 4])[
设 $a_n$ 为正项数列，下列选项正确的是
#choices([若 $a_n>a_(n+1)$，则 $sum_(n=1)^infinity(-1)^(n-1)a_n$ 收敛.],[若 $sum_(n=1)^infinity(-1)^(n-1)a_n$ 收敛，则 $a_n>a_(n+1)$.],[若 $sum_(n=1)^infinity a_n$ 收敛，则存在常数 $p>1$，使 $lim_(n->infinity)n^p a_n$ 存在.],[若存在常数 $p>1$，使 $lim_(n->infinity)n^p a_n$ 存在，则 $sum_(n=1)^infinity a_n$ 收敛.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2015 数三 4])[
下列级数中发散的是
#choices([$sum_(n=1)^infinity n/3^n$.], [$sum_(n=1)^infinity 1/sqrt(n)ln(1+1/n)$.], [$sum_(n=2)^infinity (-1)^(n+1)/(ln n)$.], [$sum_(n=1)^infinity n!/n^n$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2016 数一 19])[
已知函数 $f(x)$ 可导，且 $f(0)=1,0<f'(x)<1/2$. 设数列 $\{x_n\}$ 满足 $x_(n+1)=f(x_n)$（$n=1,2,dots$）. 证明：

（Ⅰ）级数 $sum_(n=1)^infinity (x_(n+1)-x_n)$ 绝对收敛；

（Ⅱ）$lim_(n->infinity)x_n$ 存在，且 $0<lim_(n->infinity)x_n<2$.
#ezexam.solution(show-number: false)[
（Ⅰ）因为 $x_(n+1)=f(x_n)$，所以
$ abs(x_(n+1)-x_n)=abs(f(x_n)-f(x_(n-1)))=abs(f'(xi)(x_n-x_(n-1))), $
其中 $xi$ 介于 $x_n$ 与 $x_(n-1)$ 之间. 又 $0<f'(x)<1/2$，所以
$ abs(x_(n+1)-x_n)<=1/2 abs(x_n-x_(n-1))<=dots<=1/2^(n-1)abs(x_2-x_1). $
由于级数 $sum_(n=1)^infinity 1/2^(n-1)abs(x_2-x_1)$ 收敛，所以级数 $sum_(n=1)^infinity (x_(n+1)-x_n)$ 绝对收敛.
（Ⅱ）设 $sum_(n=1)^infinity (x_(n+1)-x_n)$ 的前 $n$ 项和为 $S_n$，则 $S_n=x_(n+1)-x_1$. 由（Ⅰ）知，$lim_(n->infinity)S_n$ 存在，即 $lim_(n->infinity)(x_(n+1)-x_1)$ 存在，所以 $lim_(n->infinity)x_n$ 存在. 设 $lim_(n->infinity)x_n=c$，由 $x_(n+1)=f(x_n)$ 及 $f(x)$ 连续，得 $c=f(c)$，即 $c$ 是 $g(x)=x-f(x)$ 的零点. 因为 $g(0)=-1,g(2)=2-f(2)=1-[f(2)-f(0)]=1-2f'(eta)>0$，其中 $eta in(0,2)$，且 $g'(x)=1-f'(x)>0$，所以 $g(x)$ 存在唯一零点，且零点位于区间 $(0,2)$ 内. 于是 $0<c<2$，即 $0<lim_(n->infinity)x_n<2$.
]
]

#ezexam.question(label: n => [2016 数三 4])[
级数 $sum_(n=1)^infinity (1/sqrt(n)-1/sqrt(n+1))sin(n+k)$（$k$ 为常数）（　）.
#choices([绝对收敛.],[条件收敛.],[发散.],[收敛性与 $k$ 有关.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2017 数三 4])[
若级数 $sum_(n=2)^infinity[sin(1/n)-k ln(1-1/n)]$ 收敛，则 $k=$（　）.
#choices([1.],[2.],[$-1$.],[$-2$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2018 数一 3])[
$sum_(n=0)^infinity (-1)^n (2n+3)/((2n+1)!)=$（　）.
#choices([$sin 1+cos 1$], [$2sin 1+cos 1$], [$2sin 1+2cos 1$], [$2sin 1+3cos 1$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2018 数三 18])[
已知 $cos 2x-1/(1+x)^2=sum_(n=0)^infinity a_n x^n$（$-1<x<1$），求 $a_n$.
#ezexam.solution(show-number: false)[
解　因为
$ cos 2x=sum_(n=0)^infinity ((-1)^n (2x)^(2n))/((2n)!) \
 =sum_(n=0)^infinity ((-1)^n 4^n x^(2n))/((2n)!),quad x in (-infinity,+infinity), \
 1/(1+x)^2=(-1/(1+x))' \
 =-(sum_(n=0)^infinity (-1)^n x^n)' \
 =-sum_(n=1)^infinity (-1)^n n x^(n-1) \
 =-sum_(n=0)^infinity (-1)^(n+1)(n+1)x^n,quad -1<x<1, $
所以
$ cos 2x-1/(1+x)^2 \
 =sum_(n=0)^infinity ((-1)^n 4^n x^(2n))/((2n)!)+sum_(n=0)^infinity (-1)^(n+1)(n+1)x^n, $
$-1<x<1$. 由题设知
$ sum_(n=0)^infinity a_n x^n \
 =sum_(n=0)^infinity ((-1)^n 4^n x^(2n))/((2n)!)+sum_(n=0)^infinity (-1)^(n+1)(n+1)x^n $
（$-1<x<1$）. 故
$ cases(a_(2n)=((-1)^n 4^n)/((2n)!)-2n-1, a_(2n+1)=2n+2),quad (n=0,1,2,dots). $
]
]

#ezexam.question(label: n => [2019 数一 3])[
设 $u_n$ 是单调增加的有界数列，则下列级数中收敛的是（　）.
#choices([$sum_(n=1)^infinity u_n/n$.],[$sum_(n=1)^infinity (-1)^n 1/u_n$.],[$sum_(n=1)^infinity (1-u_n/u_(n+1))$.],[$sum_(n=1)^infinity (u_(n+1)^2-u_n^2)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2019 数三 4])[
若 $sum_(n=1)^infinity n u_n$ 绝对收敛，$sum_(n=1)^infinity v_n/n$ 条件收敛，则（　）.
#choices([$sum_(n=1)^infinity u_n v_n$ 条件收敛.],[$sum_(n=1)^infinity u_n v_n$ 绝对收敛.],[$sum_(n=1)^infinity(u_n+v_n)$ 收敛.],[$sum_(n=1)^infinity(u_n+v_n)$ 发散.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2021 数一 4、数二 7])[
设函数 $f(x)$ 在区间 $[0,1]$ 上连续，则 $integral_0^1 f(x)dif x=$（　）.
#choices([$lim_(n->infinity)sum_(k=1)^n f((2k-1)/(2n))1/(2n)$.],[$lim_(n->infinity)sum_(k=1)^n f((2k-1)/(2n))1/n$.],[$lim_(n->infinity)sum_(k=1)^(2n)f((k-1)/(2n))1/n$.],[$lim_(n->infinity)sum_(k=1)^(2n)f(k/(2n))2/n$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2023 数一 4、数三 4])[
已知 $a_n<b_n$（$n=1,2,dots$）. 若级数 $sum a_n$ 与 $sum b_n$ 均收敛，则“$sum a_n$ 绝对收敛”是“$sum b_n$ 绝对收敛”的（　）.
#choices([充分必要条件.],[充分不必要条件.],[必要不充分条件.],[既不充分也不必要条件.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2023 数一 13])[
设 $f(x)$ 是周期为2的偶函数，且 $f(x)=1-x$，$x in [0,1]$. 若 $f(x)=a_0/2+sum_(n=1)^infinity a_n cos n pi x$，则 $sum_(n=1)^infinity a_(2n)=$#fillin[].
#ezexam.solution(show-number: false)[
$sum_(n=1)^infinity a_(2n)=0$. 分析　本题考查傅里叶级数展开，特别是余弦级数展开（偶延拓）. 解　
$ a_n=2integral_0^1(1-x)cos n pi x dif x=-2/(n pi)[(1-x)sin n pi x|_0^1+integral_0^1 sin n pi x dif x] $
$ =-2/(n^2 pi^2)cos n pi x|_0^1=2/(n^2 pi^2)[1-(-1)^n]. $
因此 $a_(2n)=0$，所求和为0. 典型错误　记错傅里叶系数公式或定积分计算错误；把 $a_0$ 加入和式.
]
]

#ezexam.question(label: n => [2023 数三 13])[
求 $sum_(n=0)^infinity x^(2n)/((2n)!)=$#fillin[].
#ezexam.solution(show-number: false)[
$(e^x+e^(-x))/2$. 分析　本题考查简单函数的泰勒展开及收敛级数的运算性质. 解法1　因为 $e^x=sum_(n=0)^infinity x^n/n!$，$e^(-x)=sum_(n=0)^infinity(-1)^n x^n/n!$，相加得
$ e^x+e^(-x)=sum_(n=0)^infinity [1+(-1)^n]x^n/n!=2sum_(n=0)^infinity x^(2n)/(2n)!. $
所以所求和为 $(e^x+e^(-x))/2$. 解法2　令 $y(x)=sum_(n=0)^infinity x^(2n)/(2n)!$，逐项求导得 $y''=y$，且 $y(0)=1,y'(0)=0$. 解初值问题得 $y=(e^x+e^(-x))/2$. 典型错误　没有掌握 $e^x$ 的麦克劳林展开式；级数运算错误，或在答案中带入任意常数.
]
]

#ezexam.question(label: n => [2024 数一 13])[
已知函数 $f(x)=x+1$. 若 $f(x)=a_0/2+sum_(n=1)^infinity a_n cos n x$，$x in [0,pi]$，则 $lim_(n->infinity) n^2 sin a_(2n-1)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-1/pi$.
]
]

#ezexam.question(label: n => [2025 数一 2])[
已知级数：① $sum_(n=1)^infinity sin (n^3 pi)/(n^2+1)$；② $sum_(n=1)^infinity (-1)^n (1/root(3,n^2)-tan(1/root(3,n^2)))$，则（　）.
#choices([①与②均条件收敛.],[①条件收敛，②绝对收敛.],[①绝对收敛，②条件收敛.],[①与②均绝对收敛.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2025 数三 3])[
已知 $k$ 为常数，则级数 $sum_(n=1)^infinity (-1)^n [1/n-ln(1+k/n^2)]$（　）.
#choices([绝对收敛.],[条件收敛.],[发散.],[敛散性与 $k$ 的取值有关.])
#ezexam.solution(show-number: false)[
B.
]
]
