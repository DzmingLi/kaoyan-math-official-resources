#import "../../template.typ": collection
#show: collection.with(title: "常数项级数分类汇编", subject: "常数项级数")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：常数项级数

#ezexam.question(label: n => [1987 数一 2（3）])[
设常数 $k>0$，则级数 $sum_(n=1)^infinity (-1)^n (k+n)/n^2$（　）.
#choices([发散.],[绝对收敛.],[条件收敛.],[敛散性与 $k$ 的取值有关.])
]

#ezexam.question(label: n => [1987 数三 1（3）])[
若级数 $sum_(n=1)^infinity a_n$ 与 $sum_(n=1)^infinity b_n$ 均发散，则级数 $sum_(n=1)^infinity (a_n+b_n)$ 必发散.（　）
]

#ezexam.question(label: n => [1988 数三 8])[
讨论级数 $sum_(n=1)^infinity (n+1)!/n^(n+1)$ 的敛散性.
]

#ezexam.question(label: n => [1988 数三 9])[
设级数 $sum_(n=1)^infinity a_n^2$ 与 $sum_(n=1)^infinity b_n^2$ 均收敛，求证：级数 $sum_(n=1)^infinity a_n b_n$ 绝对收敛.
]

#ezexam.question(label: n => [1990 数一 2（3）])[
设 $a$ 为常数，则级数 $sum_(n=1)^infinity ((sin(n a))/n^2-1/sqrt(n))$（　）.
#choices([绝对收敛.],[条件收敛.],[发散.],[收敛性与 $a$ 的取值有关.])
]

#ezexam.question(label: n => [1991 数一 2（3）、数二 2（3）])[
已知级数 $sum_(n=1)^infinity (-1)^(n-1) a_n=2$，$sum_(n=1)^infinity a_(2n-1)=5$，则级数 $sum_(n=1)^infinity a_n$ 等于
#choices([3.],[7.],[8.],[9.])
]

#ezexam.question(label: n => [1991 数四 2（2）])[
设 $0<=a_n<1/n$（$n=1,2,dots$），则下列级数中肯定收敛的是
#choices([$sum_(n=1)^infinity a_n$.],[$sum_(n=1)^infinity (-1)^n a_n$.],[$sum_(n=1)^infinity sqrt(a_n)$.],[$sum_(n=1)^infinity (-1)^n a_n^2$.])
]

#ezexam.question(label: n => [1992 数一 2（2）])[
级数 $sum_(n=1)^infinity (-1)^n(1-cos(alpha/n))$（常数 $alpha>0$）（　）.
#choices([发散.],[条件收敛.],[绝对收敛.],[收敛性与 $alpha$ 有关.])
]

#ezexam.question(label: n => [1993 数一 5、数二 5])[
求级数 $sum_(n=0)^infinity ((-1)^n (n^2-n+1))/2^n$ 之和.
]

#ezexam.question(label: n => [1993 数四 1（3）])[
级数 $sum_(n=0)^infinity (ln 3)^n/2^n$ 的和为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1994 数一 2（3）、数二 2（3）、数四 2（2）])[
设常数 $lambda>0$，且级数 $sum_(n=1)^infinity a_n^2$ 收敛，则级数 $sum_(n=1)^infinity (-1)^n abs(a_n)/sqrt(n^2+lambda)$（　）.
#choices[发散][条件收敛][绝对收敛][收敛性与 $lambda$ 有关]
]

#ezexam.question(label: n => [1994 数一 6、数二 6])[
设 $f(x)$ 在点 $x=0$ 的某一邻域内具有二阶连续导数，且 $lim_(x arrow 0)f(x)/x=0$，证明级数 $sum_(n=1)^infinity f(1/n)$ 绝对收敛.
]

#ezexam.question(label: n => [1995 数一 2（4）、数二 2（4）])[
设 $u_n=(-1)^n ln(1+1/sqrt(n))$，则（　）.
#choices[$sum_(n=1)^infinity u_n$ 与 $sum_(n=1)^infinity u_n^2$ 都收敛][$sum_(n=1)^infinity u_n$ 与 $sum_(n=1)^infinity u_n^2$ 都发散][$sum_(n=1)^infinity u_n$ 收敛而 $sum_(n=1)^infinity u_n^2$ 发散][$sum_(n=1)^infinity u_n$ 发散而 $sum_(n=1)^infinity u_n^2$ 收敛]
]

#ezexam.question(label: n => [1996 数一 2（3）])[
设 $a_n>0$（$n=1,2,dots$），且 $sum_(n=1)^infinity a_n$ 收敛，常数 $lambda in (0,pi/2)$，则级数 $sum_(n=1)^infinity (-1)^n (n tan(lambda/n))a_(2n)$（　）.
#choices[绝对收敛][条件收敛][发散][敛散性与 $lambda$ 有关]
]

#ezexam.question(label: n => [1996 数一 5])[
求级数 $sum_(n=2)^infinity 1/((n^2-1)2^n)$ 的和.
]

#ezexam.question(label: n => [1996 数四 2（2）])[
下述各选项正确的是（　）.
#choices[若 $sum_(n=1)^infinity u_n^2$ 和 $sum_(n=1)^infinity v_n^2$ 都收敛，则 $sum_(n=1)^infinity (u_n+v_n)^2$ 收敛][若 $sum_(n=1)^infinity abs(u_n v_n)$ 收敛，则 $sum_(n=1)^infinity u_n^2$ 与 $sum_(n=1)^infinity v_n^2$ 都收敛][若正项级数 $sum_(n=1)^infinity u_n$ 发散，则 $u_n>=1/n$][若 $sum_(n=1)^infinity u_n$ 收敛，且 $u_n>=v_n$，则 $sum_(n=1)^infinity v_n$ 也收敛]
]

#ezexam.question(label: n => [1997 数一 6])[
设 $a_1=2$，$a_(n+1)=1/2 (a_n+1/a_n)$（$n=1,2,dots$）. 证明：

（1）$lim_(n arrow infinity)a_n$ 存在；

（2）级数 $sum_(n=1)^infinity (a_n/a_(n+1)-1)$ 收敛.
]

#ezexam.question(label: n => [1998 数一 8])[
设正项数列 $ {a_n} $ 单调减少，且级数 $sum_(n=1)^infinity (-1)^n a_n$ 发散，问级数 $sum_(n=1)^infinity (frac(1,a_n+1))^n$ 是否收敛？并说明理由.
]

#ezexam.question(label: n => [1998 数三 7])[
设有两条抛物线 $y=n x^2+frac(1,n)$ 和 $y=(n+1)x^2+frac(1,n+1)$，记它们交点的横坐标的绝对值为 $a_n$.

（1）求这两条抛物线所围成的平面图形的面积 $S_n$；

（2）求级数 $sum_(n=1)^infinity frac(S_n,a_n)$ 的和.
]

#ezexam.question(label: n => [1999 数一 9])[
设 $a_n=integral_0^(frac(pi,4)) tan^n x dif x$，

（1）求 $sum_(n=1)^infinity frac(1,n)(a_n+a_(n+2))$ 的值；

（2）试证：对任意的常数 $lambda>0$，级数 $sum_(n=1)^infinity frac(a_n,n^lambda)$ 收敛.
]

#ezexam.question(label: n => [1999 数三 1（2）])[
$sum_(n=1)^infinity n(frac(1,2))^(n-1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1999 数二 10])[
设 $f(x)$ 是区间 $[0,+infinity)$ 上单调减少且非负的连续函数，$a_n=sum_(k=1)^n f(k)-integral_1^n f(x)dif x$（$n=1,2,dots$），证明数列 $ {a_n} $ 的极限存在.
]

#ezexam.question(label: n => [2000 数一 2（3）])[
设级数 $sum_(n=1)^infinity u_n$ 收敛，则必收敛的级数为（　）.
#choices[$sum_(n=1)^infinity (-1)^n frac(u_n,n)$.][$sum_(n=1)^infinity u_n^2$.][$sum_(n=1)^infinity (u_(2n-1)-u_(2n))$.][$sum_(n=1)^infinity (u_n+u_(n+1))$.]
]

#ezexam.question(label: n => [2000 数三 7])[
设 $I_n=integral_0^(pi/4)sin^n x cos x dif x$，$n=0,1,2,dots$，求 $sum_(n=0)^infinity I_n$.
]

#ezexam.question(label: n => [2001 数三 8])[
已知 $f_n (x)$ 满足
$ f'_n (x)=f_n (x)+x^(n-1)e^x quad (n #text[为正整数]), $
且 $f_n (1)=e/n$，求函数项级数 $sum_(n=1)^infinity f_n (x)$ 之和.
]

#ezexam.question(label: n => [2002 数一 2（2）])[
设 $u_n != 0 (n=1,2,3,dots)$，且 $lim_(n->infinity) n/u_n=1$，则级数 $sum_(n=1)^infinity (-1)^(n+1)(1/u_n+1/u_(n+1))$（　）.
#choices[发散.][绝对收敛.][条件收敛.][收敛性根据所给条件不能判定.]
]

#ezexam.question(label: n => [2003 数三 2（3）])[
设 $p_n=(a_n+|a_n|)/2,q_n=(a_n-|a_n|)/2,n=1,2,dots$，则下列命题正确的是（　）.
#choices[若 $sum_(n=1)^infinity a_n$ 条件收敛，则 $sum_(n=1)^infinity p_n$ 与 $sum_(n=1)^infinity q_n$ 都收敛.][若 $sum_(n=1)^infinity a_n$ 绝对收敛，则 $sum_(n=1)^infinity p_n$ 与 $sum_(n=1)^infinity q_n$ 都收敛.][若 $sum_(n=1)^infinity a_n$ 条件收敛，则 $sum_(n=1)^infinity p_n$ 与 $sum_(n=1)^infinity q_n$ 的敛散性都不定.][若 $sum_(n=1)^infinity a_n$ 绝对收敛，则 $sum_(n=1)^infinity p_n$ 与 $sum_(n=1)^infinity q_n$ 的敛散性都不定.]
]

#ezexam.question(label: n => [2004 数一 9])[
设 $sum_(n=1)^infinity a_n$ 为正项级数，下列结论中正确的是
#choices([若 $lim_(n->infinity) n a_n=0$，则级数 $sum_(n=1)^infinity a_n$ 收敛.],[若存在非零常数 $lambda$，使得 $lim_(n->infinity) n a_n=lambda$，则级数 $sum_(n=1)^infinity a_n$ 发散.],[若级数 $sum_(n=1)^infinity a_n$ 收敛，则 $lim_(n->infinity) n^2 a_n=0$.],[若级数 $sum_(n=1)^infinity a_n$ 发散，则存在非零常数 $lambda$，使得 $lim_(n->infinity) n a_n=lambda$.])
]

#ezexam.question(label: n => [2004 数一 18])[
设有方程 $x^n+n x-1=0$，其中 $n$ 为正整数. 证明此方程存在唯一正实根 $x_n$，并证明当 $a>1$ 时，级数 $sum_(n=1)^infinity x_n^a$ 收敛.
]

#ezexam.question(label: n => [2004 数三 10])[
设有以下命题：

①若 $sum_(n=1)^infinity(u_(2n-1)+u_(2n))$ 收敛，则 $sum_(n=1)^infinity u_n$ 收敛；

②若 $sum_(n=1)^infinity u_n$ 收敛，则 $sum_(n=1)^infinity u_(n+1000)$ 收敛；

③若 $lim_(n->infinity)u_(n+1)/u_n>1$，则 $sum_(n=1)^infinity u_n$ 发散；

④若 $sum_(n=1)^infinity(u_n+v_n)$ 收敛，则 $sum_(n=1)^infinity u_n,sum_(n=1)^infinity v_n$ 都收敛. 则以上命题中正确的是
#choices[①②.][②③.][③④.][①④.]
]

#ezexam.question(label: n => [2005 数三 9])[
设 $a_n>0,n=1,2,dots$，若 $sum_(n=1)^infinity a_n$ 发散，$sum_(n=1)^infinity(-1)^(n-1)a_n$ 收敛，则下列结论正确的是
#choices([$sum_(n=1)^infinity a_(2n-1)$ 收敛，$sum_(n=1)^infinity a_(2n)$ 发散.],[$sum_(n=1)^infinity a_(2n)$ 收敛，$sum_(n=1)^infinity a_(2n-1)$ 发散.],[$sum_(n=1)^infinity(a_(2n-1)+a_(2n))$ 收敛.],[$sum_(n=1)^infinity(a_(2n-1)-a_(2n))$ 收敛.])
]

#ezexam.question(label: n => [2006 数一 9、数三 9])[
若级数 $sum_(n=1)^infinity a_n$ 收敛，则级数
#choices([$sum_(n=1)^infinity |a_n|$ 收敛.],[$sum_(n=1)^infinity(-1)^n a_n$ 收敛.],[$sum_(n=1)^infinity a_n a_(n+1)$ 收敛.],[$sum_(n=1)^infinity(a_n+a_(n+1))/2$ 收敛.])
]

#ezexam.question(label: n => [2008 数三 19])[
设银行存款的年利率为 $r=0.05$，并依年复利计算. 某基金会希望通过存款 $A$ 万元实现第一年提取19万元，第二年提取28万元，……，第 $n$ 年提取 $(10+9n)$ 万元，并能按此规律一直提取下去，问 $A$ 至少应为多少万元？
]

#ezexam.question(label: n => [2009 数一 4])[
设有两个数列 ${a_n},{b_n}$，若 $lim_(n->infinity)a_n=0$，则
#choices([当 $sum_(n=1)^infinity b_n$ 收敛时，$sum_(n=1)^infinity a_n b_n$ 收敛.],[当 $sum_(n=1)^infinity b_n$ 发散时，$sum_(n=1)^infinity a_n b_n$ 发散.],[当 $sum_(n=1)^infinity|b_n|$ 收敛时，$sum_(n=1)^infinity a_n^2 b_n^2$ 收敛.],[当 $sum_(n=1)^infinity|b_n|$ 发散时，$sum_(n=1)^infinity a_n^2 b_n^2$ 发散.])
]

#ezexam.question(label: n => [2009 数一 16])[
设 $a_n$ 为曲线 $y=x^n$ 与 $y=x^(n+1)(n=1,2,dots)$ 所围成区域的面积，记 $S_1=sum_(n=1)^infinity a_n,S_2=sum_(n=1)^infinity a_(2n-1)$，求 $S_1$ 与 $S_2$ 的值.
]

#ezexam.question(label: n => [2011 数三 3])[
设 ${u_n}$ 是数列，则下列命题正确的是
#choices([若 $sum_(n=1)^infinity u_n$ 收敛，则 $sum_(n=1)^infinity(u_(2n-1)+u_(2n))$ 收敛.],[若 $sum_(n=1)^infinity(u_(2n-1)+u_(2n))$ 收敛，则 $sum_(n=1)^infinity u_n$ 收敛.],[若 $sum_(n=1)^infinity u_n$ 收敛，则 $sum_(n=1)^infinity(u_(2n-1)-u_(2n))$ 收敛.],[若 $sum_(n=1)^infinity(u_(2n-1)-u_(2n))$ 收敛，则 $sum_(n=1)^infinity u_n$ 收敛.])
]

#ezexam.question(label: n => [2012 数三 4])[
已知级数 $sum_(n=1)^infinity(-1)^n sqrt(n)sin(1/n^alpha)$ 绝对收敛，级数 $sum_(n=1)^infinity(-1)^n/n^(2-alpha)$ 条件收敛，则
#choices([$0<alpha<=1/2$.],[$1/2<alpha<=1$.],[$1<alpha<=3/2$.],[$3/2<alpha<2$.])
]

#ezexam.question(label: n => [2013 数三 4])[
设 $a_n$ 为正项数列，下列选项正确的是
#choices([若 $a_n>a_(n+1)$，则 $sum_(n=1)^infinity(-1)^(n-1)a_n$ 收敛.],[若 $sum_(n=1)^infinity(-1)^(n-1)a_n$ 收敛，则 $a_n>a_(n+1)$.],[若 $sum_(n=1)^infinity a_n$ 收敛，则存在常数 $p>1$，使 $lim_(n->infinity)n^p a_n$ 存在.],[若存在常数 $p>1$，使 $lim_(n->infinity)n^p a_n$ 存在，则 $sum_(n=1)^infinity a_n$ 收敛.])
]

#ezexam.question(label: n => [2015 数三 4])[
下列级数中发散的是
#choices([$sum_(n=1)^infinity n/3^n$.], [$sum_(n=1)^infinity 1/sqrt(n)ln(1+1/n)$.], [$sum_(n=2)^infinity (-1)^(n+1)/(ln n)$.], [$sum_(n=1)^infinity n!/n^n$.])
]

#ezexam.question(label: n => [2016 数一 19])[
已知函数 $f(x)$ 可导，且 $f(0)=1,0<f'(x)<1/2$. 设数列 $\{x_n\}$ 满足 $x_(n+1)=f(x_n)$（$n=1,2,dots$）. 证明：

（Ⅰ）级数 $sum_(n=1)^infinity (x_(n+1)-x_n)$ 绝对收敛；

（Ⅱ）$lim_(n->infinity)x_n$ 存在，且 $0<lim_(n->infinity)x_n<2$.
]

#ezexam.question(label: n => [2016 数三 4])[
级数 $sum_(n=1)^infinity (1/sqrt(n)-1/sqrt(n+1))sin(n+k)$（$k$ 为常数）（　）.
#choices([绝对收敛.],[条件收敛.],[发散.],[收敛性与 $k$ 有关.])
]

#ezexam.question(label: n => [2017 数三 4])[
若级数 $sum_(n=2)^infinity[sin(1/n)-k ln(1-1/n)]$ 收敛，则 $k=$（　）.
#choices([1.],[2.],[$-1$.],[$-2$.])
]

#ezexam.question(label: n => [2018 数一 3])[
$sum_(n=0)^infinity (-1)^n (2n+3)/((2n+1)!)=$（　）.
#choices([$sin 1+cos 1$], [$2sin 1+cos 1$], [$2sin 1+2cos 1$], [$2sin 1+3cos 1$])
]

#ezexam.question(label: n => [2018 数三 18])[
已知 $cos 2x-1/(1+x)^2=sum_(n=0)^infinity a_n x^n$（$-1<x<1$），求 $a_n$.
]

#ezexam.question(label: n => [2019 数一 3])[
设 $u_n$ 是单调增加的有界数列，则下列级数中收敛的是（　）.
#choices([$sum_(n=1)^infinity u_n/n$.],[$sum_(n=1)^infinity (-1)^n 1/u_n$.],[$sum_(n=1)^infinity (1-u_n/u_(n+1))$.],[$sum_(n=1)^infinity (u_(n+1)^2-u_n^2)$.])
]

#ezexam.question(label: n => [2019 数三 4])[
若 $sum_(n=1)^infinity n u_n$ 绝对收敛，$sum_(n=1)^infinity v_n/n$ 条件收敛，则（　）.
#choices([$sum_(n=1)^infinity u_n v_n$ 条件收敛.],[$sum_(n=1)^infinity u_n v_n$ 绝对收敛.],[$sum_(n=1)^infinity(u_n+v_n)$ 收敛.],[$sum_(n=1)^infinity(u_n+v_n)$ 发散.])
]

#ezexam.question(label: n => [2021 数一 4、数二 7])[
设函数 $f(x)$ 在区间 $[0,1]$ 上连续，则 $integral_0^1 f(x)dif x=$（　）.
#choices([$lim_(n->infinity)sum_(k=1)^n f((2k-1)/(2n))1/(2n)$.],[$lim_(n->infinity)sum_(k=1)^n f((2k-1)/(2n))1/n$.],[$lim_(n->infinity)sum_(k=1)^(2n)f((k-1)/(2n))1/n$.],[$lim_(n->infinity)sum_(k=1)^(2n)f(k/(2n))2/n$.])
]

#ezexam.question(label: n => [2023 数一 4、数三 4])[
已知 $a_n<b_n$（$n=1,2,dots$）. 若级数 $sum a_n$ 与 $sum b_n$ 均收敛，则“$sum a_n$ 绝对收敛”是“$sum b_n$ 绝对收敛”的（　）.
#choices([充分必要条件.],[充分不必要条件.],[必要不充分条件.],[既不充分也不必要条件.])
]

#ezexam.question(label: n => [2023 数一 13])[
设 $f(x)$ 是周期为2的偶函数，且 $f(x)=1-x$，$x in [0,1]$. 若 $f(x)=a_0/2+sum_(n=1)^infinity a_n cos n pi x$，则 $sum_(n=1)^infinity a_(2n)=$#fillin[].
]

#ezexam.question(label: n => [2023 数三 13])[
求 $sum_(n=0)^infinity x^(2n)/((2n)!)=$#fillin[].
]

#ezexam.question(label: n => [2024 数一 13])[
已知函数 $f(x)=x+1$. 若 $f(x)=a_0/2+sum_(n=1)^infinity a_n cos n x$，$x in [0,pi]$，则 $lim_(n->infinity) n^2 sin a_(2n-1)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2025 数一 2])[
已知级数：① $sum_(n=1)^infinity sin (n^3 pi)/(n^2+1)$；② $sum_(n=1)^infinity (-1)^n (1/root(3,n^2)-tan(1/root(3,n^2)))$，则（　）.
#choices([①与②均条件收敛.],[①条件收敛，②绝对收敛.],[①绝对收敛，②条件收敛.],[①与②均绝对收敛.])
]

#ezexam.question(label: n => [2025 数三 3])[
已知 $k$ 为常数，则级数 $sum_(n=1)^infinity (-1)^n [1/n-ln(1+k/n^2)]$（　）.
#choices([绝对收敛.],[条件收敛.],[发散.],[敛散性与 $k$ 的取值有关.])
]
