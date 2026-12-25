#import "../../template.typ": collection
#show: collection.with(title: "向量分类汇编", subject: "向量")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：向量

#ezexam.question(label: n => [1987 数一 1（5）])[
已知三维向量空间的基底为 $alpha_1=(1,1,0), alpha_2=(1,0,1), alpha_3=(0,1,1)$，则向量 $beta=(2,0,0)$ 在此基底下的坐标是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1987 数三 2（4）、数四 2（4）])[
设 $n$ 阶方阵 $A$ 的秩 $r<n$，则在 $A$ 的 $n$ 个行向量中（　）.
#choices([必有 $r$ 个行向量线性无关.],[任意 $r$ 个行向量均可构成极大无关组.],[任意 $r$ 个行向量均线性无关.],[任一个行向量均可由其他 $r$ 个行向量线性表示.])
]

#ezexam.question(label: n => [1988 数一 2（5）])[
$n$ 维向量 $alpha_1,alpha_2,dots,alpha_s (3<=s<=n)$ 线性无关的充要条件是：（　）.
#choices([存在一组不全为零的数 $k_1,k_2,dots,k_s$，使 $k_1 alpha_1+k_2 alpha_2+dots+k_s alpha_s!=0$.],[$alpha_1,alpha_2,dots,alpha_s$ 中任意两个向量均线性无关.],[$alpha_1,alpha_2,dots,alpha_s$ 中存在一个向量不能用其余向量线性表示.],[$alpha_1,alpha_2,dots,alpha_s$ 中任意一个向量都不能用其余向量线性表示.])
]

#ezexam.question(label: n => [1988 数三 12、数四 11])[
设向量组 $alpha_1,alpha_2,dots,alpha_s (s>=2)$ 线性无关，且 $beta_1=alpha_1+alpha_2,beta_2=alpha_2+alpha_3,dots,beta_(s-1)=alpha_(s-1)+alpha_s,beta_s=alpha_s+alpha_1$，讨论向量组 $beta_1,beta_2,dots,beta_s$ 的线性相关性.
]

#ezexam.question(label: n => [1989 数三 8])[
设 $alpha_1=(1,1,1),alpha_2=(1,2,3),alpha_3=(1,3,t)$.

（1）问当 $t$ 为何值时，向量组 $alpha_1,alpha_2,alpha_3$ 线性无关？（3分）

（2）问当 $t$ 为何值时，向量组 $alpha_1,alpha_2,alpha_3$ 线性相关？（1分）

（3）当向量组 $alpha_1,alpha_2,alpha_3$ 线性相关时，将 $alpha_3$ 表示为 $alpha_1$ 和 $alpha_2$ 的线性组合.（2分）
]

#ezexam.question(label: n => [1989 数四 7])[
讨论向量组 $alpha_1=(1,1,0),alpha_2=(1,3,-1),alpha_3=(5,3,t)$ 的线性相关性.
]

#ezexam.question(label: n => [1990 数一 1（5）])[
已知向量组 $alpha_1=(1,2,3,4),alpha_2=(2,3,4,5),alpha_3=(3,4,5,6),alpha_4=(4,5,6,7)$，则该向量组的秩是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1990 数三 2（3）、数四 2（3）])[
向量组 $alpha_1,alpha_2,dots,alpha_s$ 线性无关的充分条件是（　）.
#choices([$alpha_1,alpha_2,dots,alpha_s$ 均不为零向量.],[$alpha_1,alpha_2,dots,alpha_s$ 中任意两个向量的分量不成比例.],[$alpha_1,alpha_2,dots,alpha_s$ 中任意一个向量均不能由其余 $s-1$ 个向量线性表示.],[$alpha_1,alpha_2,dots,alpha_s$ 中有一部分向量线性无关.])
]

#ezexam.question(label: n => [1991 数一 7、数二 7])[
已知 $alpha_1=(1,0,2,3)$，$alpha_2=(1,1,3,5)$，$alpha_3=(1,-1,a+2,1)$，$alpha_4=(1,2,4,a+8)$ 及 $beta=(1,1,b+3,5)$.

（1）$a,b$ 为何值时，$beta$ 不能表示成 $alpha_1,alpha_2,alpha_3,alpha_4$ 的线性组合？

（2）$a,b$ 为何值时，$beta$ 有 $alpha_1,alpha_2,alpha_3,alpha_4$ 的唯一的线性表示式？并写出该表示式.
]

#ezexam.question(label: n => [1991 数四 9、数五 11])[
设有三维列向量
$ alpha_1=vec(1+lambda,1,1), quad alpha_2=vec(1,1+lambda,1), quad alpha_3=vec(1,1,1+lambda), quad beta=vec(0,lambda,lambda^2). $
问 $lambda$ 取何值时，

（1）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，且表达式唯一？

（2）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，但表达式不唯一？

（3）$beta$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表示？
]

#ezexam.question(label: n => [1991 数四 11])[
试证明 $n$ 维列向量组 $alpha_1,alpha_2,dots,alpha_n$ 线性无关的充分必要条件是
$ D=mat(delim: "|",alpha_1^T alpha_1,alpha_1^T alpha_2,dots,alpha_1^T alpha_n;
alpha_2^T alpha_1,alpha_2^T alpha_2,dots,alpha_2^T alpha_n;
dots.v,dots.v,dots,dots.v;
alpha_n^T alpha_1,alpha_n^T alpha_2,dots,alpha_n^T alpha_n)!=0, $
其中 $alpha_i^T$ 表示列向量 $alpha_i$ 的转置，$i=1,2,dots,n$.
]

#ezexam.question(label: n => [1992 数一 8])[
设向量组 $alpha_1,alpha_2,alpha_3$ 线性相关；向量组 $alpha_2,alpha_3,alpha_4$ 线性无关，问：

（1）$alpha_1$ 能否由 $alpha_2,alpha_3$ 线性表出？证明你的结论.

（2）$alpha_4$ 能否由 $alpha_1,alpha_2,alpha_3$ 线性表出？证明你的结论.
]

#ezexam.question(label: n => [1992 数四 2（4）])[
设 $alpha_1,alpha_2,dots,alpha_m$ 均为 $n$ 维向量，那么，下列结论正确的是（　）.
#choices([若 $k_1 alpha_1+k_2 alpha_2+dots+k_m alpha_m=0$，则 $alpha_1,alpha_2,dots,alpha_m$ 线性相关.],[若对任意一组不全为零的数 $k_1,k_2,dots,k_m$ 都有 $k_1 alpha_1+k_2 alpha_2+dots+k_m alpha_m!=0$，则 $alpha_1,alpha_2,dots,alpha_m$ 线性无关.],[若 $alpha_1,alpha_2,dots,alpha_m$ 线性相关，则对任意一组不全为零的数 $k_1,k_2,dots,k_m$ 都有 $k_1 alpha_1+k_2 alpha_2+dots+k_m alpha_m=0$.],[若 $0alpha_1+0alpha_2+dots+0alpha_m=0$，则 $alpha_1,alpha_2,dots,alpha_m$ 线性无关.])
]

#ezexam.question(label: n => [1993 数一 8、数二 8])[
设 $A$ 是 $n times m$ 矩阵，$B$ 是 $m times n$ 矩阵，其中 $n<m$，$I$ 是 $n$ 阶单位矩阵. 若 $A B=I$，证明 $B$ 的列向量组线性无关.
]

#ezexam.question(label: n => [1993 数二 4（3）])[
已知 $bold(upright(R))^3$ 的两个基为
$ alpha_1=(1,1,1)^T, quad alpha_2=(1,0,-1)^T, quad alpha_3=(1,0,1)^T; $
$ beta_1=(1,2,1)^T, quad beta_2=(2,3,4)^T, quad beta_3=(3,4,3)^T, $
求由基 $alpha_1,alpha_2,alpha_3$ 到基 $beta_1,beta_2,beta_3$ 的过渡矩阵.
]

#ezexam.question(label: n => [1993 数五 9])[
设 $A$ 是 $m times n$ 矩阵，$B$ 是 $n times m$ 矩阵，$E$ 是 $n$ 阶单位矩阵（$m>n$）. 已知 $B A=E$，试判断 $A$ 的列向量组是否线性相关？为什么？
]

#ezexam.question(label: n => [1994 数一 2（5）、数二 2（5）])[
已知向量组 $alpha_1,alpha_2,alpha_3,alpha_4$ 线性无关，则（　）.
#choices[$alpha_1+alpha_2,alpha_2+alpha_3,alpha_3+alpha_4,alpha_4+alpha_1$ 线性无关][$alpha_1-alpha_2,alpha_2-alpha_3,alpha_3-alpha_4,alpha_4-alpha_1$ 线性无关][$alpha_1+alpha_2,alpha_2+alpha_3,alpha_3+alpha_4,alpha_4-alpha_1$ 线性无关][$alpha_1+alpha_2,alpha_2+alpha_3,alpha_3-alpha_4,alpha_4-alpha_1$ 线性无关]
]

#ezexam.question(label: n => [1994 数五 2（4）])[
设有向量组 $alpha_1=(1,-1,2,4)$、$alpha_2=(0,3,1,2)$、$alpha_3=(3,0,7,14)$、$alpha_4=(1,-2,2,0)$、$alpha_5=(2,1,5,10)$，则该向量组的极大线性无关组是（　）.
#choices[$alpha_1,alpha_2,alpha_3$][$alpha_1,alpha_2,alpha_4$][$alpha_1,alpha_2,alpha_5$][$alpha_1,alpha_2,alpha_4,alpha_5$]
]

#ezexam.question(label: n => [1995 数MBA 1（5）])[
设向量组 $alpha_1=(1,1,2,-2)$，$alpha_2=(1,3,-x,-2x)$，$alpha_3=(1,-1,6,0)$ 的秩为2，则 $x=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1995 数四 2（3）])[
设矩阵 $A_(m times n)$ 的秩为 $op("rank")A=m<n$，$I_m$ 为 $m$ 阶单位矩阵，下述结论中正确的是（　）.
#choices[$A$ 的任意 $m$ 个列向量必线性无关][$A$ 的任意一个 $m$ 阶子式不等于零][若矩阵 $B$ 满足 $B A=0$，则 $B=0$][$A$ 通过初等行变换，必可以化为 $(I_m,0)$ 的形式]
]

#ezexam.question(label: n => [1995 数四 9])[
已知向量组（Ⅰ）$alpha_1,alpha_2,alpha_3$；（Ⅱ）$alpha_1,alpha_2,alpha_3,alpha_4$；（Ⅲ）$alpha_1,alpha_2,alpha_3,alpha_5$，其秩分别为 $R("Ⅰ")=R("Ⅱ")=3$、$R("Ⅲ")=4$. 证明向量组 $alpha_1,alpha_2,alpha_3,alpha_5-alpha_4$ 的秩为4.
]

#ezexam.question(label: n => [1996 数四 2（4）、数五 2（4）])[
设有任意两个 $n$ 维向量组 $alpha_1,dots,alpha_m$ 和 $beta_1,dots,beta_m$. 若存在两组不全为零的数 $lambda_1,dots,lambda_m$ 和 $k_1,dots,k_m$，使
$ sum_(i=1)^m (lambda_i+k_i)alpha_i+sum_(i=1)^m (lambda_i-k_i)beta_i=0, $
则（　）.
#choices[两原向量组都线性相关][两原向量组都线性无关][$alpha_1+beta_1,dots,alpha_m+beta_m,alpha_1-beta_1,dots,alpha_m-beta_m$ 线性无关][$alpha_1+beta_1,dots,alpha_m+beta_m,alpha_1-beta_1,dots,alpha_m-beta_m$ 线性相关]
]

#ezexam.question(label: n => [1997 数一 2（4）])[
设 $alpha_1=(a_1,a_2,a_3)^T$、$alpha_2=(b_1,b_2,b_3)^T$、$alpha_3=(c_1,c_2,c_3)^T$，则三条直线
$ a_1 x+b_1 y+c_1=0, quad a_2 x+b_2 y+c_2=0, quad a_3 x+b_3 y+c_3=0 $
（其中 $a_i^2+b_i^2≠0$，$i=1,2,3$）交于一点的充要条件是（　）.
#choices[$alpha_1,alpha_2,alpha_3$ 线性相关][$alpha_1,alpha_2,alpha_3$ 线性无关][$op("r")(alpha_1,alpha_2,alpha_3)=op("r")(alpha_1,alpha_2)$][$alpha_1,alpha_2,alpha_3$ 线性相关，$alpha_1,alpha_2$ 线性无关]
]

#ezexam.question(label: n => [1997 数三 2（3）、数四 2（3）])[
设向量组 $alpha_1,alpha_2,alpha_3$ 线性无关，则下列向量组中线性无关的是（　）.
#choices[$alpha_1+alpha_2,alpha_2+alpha_3,alpha_3-alpha_1$][$alpha_1+alpha_2,alpha_2+alpha_3,alpha_1+2alpha_2+alpha_3$][$alpha_1+2alpha_2,2alpha_2+3alpha_3,3alpha_3+alpha_1$][$alpha_1+alpha_2+alpha_3,2alpha_1-3alpha_2+22alpha_3,3alpha_1+5alpha_2-5alpha_3$]
]

#ezexam.question(label: n => [1997 数二 1（5）])[
已知向量组 $alpha_1=(1,2,-1,1)$、$alpha_2=(2,0,t,0)$、$alpha_3=(0,-4,5,-2)$ 的秩为2，则 $t=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1998 数二 十三])[
已知 $bold(alpha)_1=[1,4,0,2]^"T"$，$bold(alpha)_2=[2,7,1,3]^"T"$，$bold(alpha)_3=[0,1,-1,a]^"T"$，$bold(beta)=[3,10,b,4]^"T"$，问

（1）$a,b$ 取何值时，$bold(beta)$ 不能由 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性表示？

（2）$a,b$ 取何值时，$bold(beta)$ 可由 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性表示？并写出此表示式.
]

#ezexam.question(label: n => [1998 数四 2（3）])[
若向量组 $bold(alpha),bold(beta),bold(gamma)$ 线性无关；$bold(alpha),bold(beta),bold(delta)$ 线性相关，则（　）.
#choices[$bold(alpha)$ 必可由 $bold(beta),bold(gamma),bold(delta)$ 线性表示.][$bold(beta)$ 必不可由 $bold(alpha),bold(gamma),bold(delta)$ 线性表示.][$bold(delta)$ 必可由 $bold(alpha),bold(beta),bold(gamma)$ 线性表示.][$bold(delta)$ 必不可由 $bold(alpha),bold(beta),bold(gamma)$ 线性表示.]
]

#ezexam.question(label: n => [1999 数三 2（3）、数四 2（3）])[
设向量 $bold(beta)$ 可由向量组 $bold(alpha)_1,bold(alpha)_2,dots,bold(alpha)_m$ 线性表示，但不能由向量组（Ⅰ）：$bold(alpha)_1,bold(alpha)_2,dots,bold(alpha)_(m-1)$ 线性表示，记向量组（Ⅱ）：$bold(alpha)_1,bold(alpha)_2,dots,bold(alpha)_(m-1),bold(beta)$，则（　）.
#choices[$bold(alpha)_m$ 不能由（Ⅰ）线性表示，也不能由（Ⅱ）线性表示.][$bold(alpha)_m$ 不能由（Ⅰ）线性表示，但可由（Ⅱ）线性表示.][$bold(alpha)_m$ 可由（Ⅰ）线性表示，也可由（Ⅱ）线性表示.][$bold(alpha)_m$ 可由（Ⅰ）线性表示，但不可由（Ⅱ）线性表示.]
]

#ezexam.question(label: n => [1999 数二 12])[
设向量组 $bold(alpha)_1=[1,1,1,3]^"T"$，$bold(alpha)_2=[-1,-3,5,1]^"T"$，$bold(alpha)_3=[3,2,-1,p+2]^"T"$，$bold(alpha)_4=[-2,-6,10,p]^"T"$，

（1）$p$ 为何值时，该向量组线性无关？并在此时将向量 $bold(alpha)=[4,1,6,10]^"T"$ 用 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4$ 线性表出；

（2）$p$ 为何值时，该向量组线性相关？并在此时求出它的秩和一个极大线性无关组.
]

#ezexam.question(label: n => [2000 数一 2（4）])[
设 $n$ 维列向量组 $alpha_1,dots,alpha_m$（$m<n$）线性无关，则 $n$ 维列向量组 $beta_1,dots,beta_m$ 线性无关的充分必要条件为（　）.
#choices[向量组 $alpha_1,dots,alpha_m$ 可由向量组 $beta_1,dots,beta_m$ 线性表示.][向量组 $beta_1,dots,beta_m$ 可由向量组 $alpha_1,dots,alpha_m$ 线性表示.][向量组 $alpha_1,dots,alpha_m$ 与向量组 $beta_1,dots,beta_m$ 等价.][矩阵 $A=(alpha_1,dots,alpha_m)$ 与矩阵 $B=(beta_1,dots,beta_m)$ 等价.]
]

#ezexam.question(label: n => [2000 数三 9])[
设向量组 $alpha_1=(a,2,10)^T,alpha_2=(-2,1,5)^T,alpha_3=(-1,1,4)^T,beta=(1,b,c)^T$. 试问：当 $a,b,c$ 满足什么条件时，

（1）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表出，且表示唯一？

（2）$beta$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表出？

（3）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表出，但表示不唯一？并求出一般表达式.
]

#ezexam.question(label: n => [2000 数二 十三])[
已知向量组 $beta_1=mat(0;1;-1),beta_2=mat(a;2;1),beta_3=mat(b;1;0)$ 与向量组 $alpha_1=mat(1;2;-3),alpha_2=mat(3;0;1),alpha_3=mat(9;6;-7)$ 具有相同的秩，且 $beta_3$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，求 $a,b$ 的值.
]

#ezexam.question(label: n => [2001 数一 10])[
已知3阶矩阵 $A$ 与三维向量 $x$，使得向量组 $x,A x,A^2 x$ 线性无关，且满足
$ A^3 x=3A x-2A^2 x. $
（1）记 $P=(x,A x,A^2 x)$，求3阶矩阵 $B$，使 $A=P B P^(-1)$；

（2）计算行列式 $|A+E|$.
]

#ezexam.question(label: n => [2002 数三 1（3）])[
设三阶矩阵 $A=mat(1,2,-2;2,1,2;3,0,4)$，三维列向量 $alpha=(a,1,1)^T$. 已知 $A alpha$ 与 $alpha$ 线性相关，则 $a=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2002 数二 2（5）])[
设向量组 $alpha_1,alpha_2,alpha_3$ 线性无关，$beta_1$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，$beta_2$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表示，则对任意常数 $k$，必有（　）.
#choices[$alpha_1,alpha_2,alpha_3,k beta_1+beta_2$ 线性无关.][$alpha_1,alpha_2,alpha_3,k beta_1+beta_2$ 线性相关.][$alpha_1,alpha_2,alpha_3,beta_1+k beta_2$ 线性无关.][$alpha_1,alpha_2,alpha_3,beta_1+k beta_2$ 线性相关.]
]

#ezexam.question(label: n => [2002 数四 1（4）])[
设向量组 $alpha_1=(a,0,c),alpha_2=(b,c,0),alpha_3=(0,a,b)$ 线性无关，则 $a,b,c$ 必满足关系式#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2003 数一 1（4）])[
从 $bold(upright(R))^2$ 的基 $alpha_1=mat(1;0),alpha_2=mat(1;-1)$ 到基 $beta_1=mat(1;1),beta_2=mat(1;2)$ 的过渡矩阵为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2003 数一 2（4）、数二 2（6）])[
设向量组Ⅰ：$alpha_1,alpha_2,dots,alpha_r$ 可由向量组Ⅱ：$beta_1,beta_2,dots,beta_s$ 线性表示，则（　）.
#choices[当 $r<s$ 时，向量组Ⅱ必线性相关.][当 $r>s$ 时，向量组Ⅱ必线性相关.][当 $r<s$ 时，向量组Ⅰ必线性相关.][当 $r>s$ 时，向量组Ⅰ必线性相关.]
]

#ezexam.question(label: n => [2003 数三 2（5）])[
设 $alpha_1,alpha_2,dots,alpha_s$ 均为 $n$ 维向量，下列结论不正确的是（　）.
#choices[若对于任一组不全为零的数 $k_1,k_2,dots,k_s$，都有 $k_1 alpha_1+k_2 alpha_2+dots+k_s alpha_s != 0$，则 $alpha_1,alpha_2,dots,alpha_s$ 线性无关.][若 $alpha_1,alpha_2,dots,alpha_s$ 线性相关，则对于任意一组不全为零的数 $k_1,k_2,dots,k_s$，有 $k_1 alpha_1+k_2 alpha_2+dots+k_s alpha_s=0$.][$alpha_1,alpha_2,dots,alpha_s$ 线性无关的充分必要条件是此向量组的秩为 $s$.][$alpha_1,alpha_2,dots,alpha_s$ 线性无关的必要条件是其中任意两个向量线性无关.]
]

#ezexam.question(label: n => [2003 数四 9])[
设有向量组（Ⅰ）：$alpha_1=(1,0,2)^T,alpha_2=(1,1,3)^T,alpha_3=(1,-1,a+2)^T$ 和向量组（Ⅱ）：$beta_1=(1,2,a+3)^T,beta_2=(2,1,a+6)^T,beta_3=(2,1,a+4)^T$. 试问：当 $a$ 为何值时，向量组（Ⅰ）与（Ⅱ）等价？当 $a$ 为何值时，向量组（Ⅰ）与（Ⅱ）不等价？
]

#ezexam.question(label: n => [2004 数一 12、数二 14])[
设 $A,B$ 为满足 $A B=O$ 的任意两个非零矩阵，则必有
#choices([$A$ 的列向量组线性相关，$B$ 的行向量组线性相关.],[$A$ 的列向量组线性相关，$B$ 的列向量组线性相关.],[$A$ 的行向量组线性相关，$B$ 的行向量组线性相关.],[$A$ 的行向量组线性相关，$B$ 的列向量组线性相关.])
]

#ezexam.question(label: n => [2004 数三 20])[
设
$ alpha_1=(1,2,0)^"T",quad alpha_2=(1,a+2,-3a)^"T", \
alpha_3=(-1,-b-2,a+2b)^"T",quad beta=(1,3,-3)^"T", $
试讨论当 $a,b$ 为何值时，

（Ⅰ）$beta$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表示；

（Ⅱ）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 唯一地线性表示，并求出表示式；

（Ⅲ）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，但表示式不唯一，并求出表示式.
]

#ezexam.question(label: n => [2005 数三 4、数四 4])[
设行向量组 $(2,1,1,1),(2,1,a,a),(3,2,1,a),(4,3,2,1)$ 线性相关，且 $a!=1$，则 $a=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2005 数二 22])[
确定常数 $a$，使向量组 $alpha_1=(1,1,a)^T,alpha_2=(1,a,1)^T,alpha_3=(a,1,1)^T$ 可由向量组 $beta_1=(1,1,a)^T,beta_2=(-2,a,4)^T,beta_3=(-2,a,a)^T$ 线性表示，但向量组 $beta_1,beta_2,beta_3$ 不能由向量组 $alpha_1,alpha_2,alpha_3$ 线性表示.
]

#ezexam.question(label: n => [2006 数一 11、数二 13、数三 12])[
设 $alpha_1,alpha_2,dots,alpha_s$ 均为 $n$ 维列向量，$A$ 是 $m times n$ 矩阵，下列选项正确的是
#choices([若 $alpha_1,alpha_2,dots,alpha_s$ 线性相关，则 $A alpha_1,A alpha_2,dots,A alpha_s$ 线性相关.],[若 $alpha_1,alpha_2,dots,alpha_s$ 线性相关，则 $A alpha_1,A alpha_2,dots,A alpha_s$ 线性无关.],[若 $alpha_1,alpha_2,dots,alpha_s$ 线性无关，则 $A alpha_1,A alpha_2,dots,A alpha_s$ 线性相关.],[若 $alpha_1,alpha_2,dots,alpha_s$ 线性无关，则 $A alpha_1,A alpha_2,dots,A alpha_s$ 线性无关.])
]

#ezexam.question(label: n => [2006 数三 20、数四 20])[
设四维向量组 $alpha_1=(1+a,1,1,1)^T,alpha_2=(2,2+a,2,2)^T,alpha_3=(3,3,3+a,3)^T,alpha_4=(4,4,4,4+a)^T$，问 $a$ 为何值时，$alpha_1,alpha_2,alpha_3,alpha_4$ 线性相关？当 $alpha_1,alpha_2,alpha_3,alpha_4$ 线性相关时，求其一个极大线性无关组，并将其余向量用该极大线性无关组线性表出.
]

#ezexam.question(label: n => [2007 数一 7、数二 9、数三 7、数四 7])[
设向量组 $alpha_1,alpha_2,alpha_3$ 线性无关，则下列向量组线性相关的是
#choices([$alpha_1-alpha_2,alpha_2-alpha_3,alpha_3-alpha_1$.],[$alpha_1+alpha_2,alpha_2+alpha_3,alpha_3+alpha_1$.],[$alpha_1-2alpha_2,alpha_2-2alpha_3,alpha_3-2alpha_1$.],[$alpha_1+2alpha_2,alpha_2+2alpha_3,alpha_3+2alpha_1$.])
]

#ezexam.question(label: n => [2008 数一 20])[
设 $alpha,beta$ 为3维列向量，矩阵 $A=alpha alpha^T+beta beta^T$，其中 $alpha^T,beta^T$ 分别是 $alpha,beta$ 的转置. 证明：

（Ⅰ）秩 $r(A)<=2$；

（Ⅱ）若 $alpha,beta$ 线性相关，则秩 $r(A)<2$.
]

#ezexam.question(label: n => [2009 数一 5])[
设 $alpha_1,alpha_2,alpha_3$ 是3维向量空间 $bold(upright(R))^3$ 的一组基，则由基 $alpha_1,1/2 alpha_2,1/3 alpha_3$ 到基 $alpha_1+alpha_2,alpha_2+alpha_3,alpha_3+alpha_1$ 的过渡矩阵为
#choices([$mat(1,0,1;2,2,0;0,3,3)$.],[$mat(1,2,0;0,2,3;1,0,3)$.],[$mat(1/2,1/4,-1/6;-1/2,1/4,1/6;1/2,-1/4,1/6)$.],[$mat(1/2,-1/2,1/2;1/4,1/4,-1/4;-1/6,1/6,1/6)$.])
]

#ezexam.question(label: n => [2009 数一 20、数二 22、数三 20])[
设 $A=mat(1,-1,-1;-1,1,1;0,-4,-2),xi_1=mat(-1;1;-2)$.

（Ⅰ）求满足 $A xi_2=xi_1,A^2 xi_3=xi_1$ 的所有向量 $xi_2,xi_3$；

（Ⅱ）对（Ⅰ）中的任意向量 $xi_2,xi_3$，证明 $xi_1,xi_2,xi_3$ 线性无关.
]

#ezexam.question(label: n => [2010 数一 13])[
设 $alpha_1=(1,2,-1,0)^T,alpha_2=(1,1,0,2)^T,alpha_3=(2,1,1,a)^T$. 若由 $alpha_1,alpha_2,alpha_3$ 生成的向量空间的维数为2，则 $a=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2010 数二 7、数三 5])[
设向量组Ⅰ：$alpha_1,alpha_2,dots,alpha_r$ 可由向量组Ⅱ：$beta_1,beta_2,dots,beta_s$ 线性表示. 下列命题正确的是
#choices([若向量组Ⅰ线性无关，则 $r<=s$.],[若向量组Ⅰ线性相关，则 $r>s$.],[若向量组Ⅱ线性无关，则 $r<=s$.],[若向量组Ⅱ线性相关，则 $r>s$.])
]

#ezexam.question(label: n => [2011 数一 20、数二 22、数三 20])[
设向量组 $alpha_1=(1,0,1)^T,alpha_2=(0,1,1)^T,alpha_3=(1,3,5)^T$ 不能由向量组 $beta_1=(1,1,1)^T,beta_2=(1,2,3)^T,beta_3=(3,4,a)^T$ 线性表示.
（Ⅰ）求 $a$ 的值；
（Ⅱ）将 $beta_1,beta_2,beta_3$ 用 $alpha_1,alpha_2,alpha_3$ 线性表示.
]

#ezexam.question(label: n => [2012 数一 5、数二 7、数三 5])[
设 $alpha_1=mat(0;0;c_1),alpha_2=mat(0;1;c_2),alpha_3=mat(1;-1;c_3),alpha_4=mat(-1;1;c_4)$，其中 $c_1,c_2,c_3,c_4$ 为任意常数，则下列向量组线性相关的为
#choices([$alpha_1,alpha_2,alpha_3$.],[$alpha_1,alpha_2,alpha_4$.],[$alpha_1,alpha_3,alpha_4$.],[$alpha_2,alpha_3,alpha_4$.])
]

#ezexam.question(label: n => [2013 数一 5、数二 7、数三 5])[
设 $A,B,C$ 均为 $n$ 阶矩阵，且 $A B=C$. 若 $B$ 可逆，则
#choices([$C$ 的行向量组与 $A$ 的行向量组等价.],[$C$ 的列向量组与 $A$ 的列向量组等价.],[$C$ 的行向量组与 $B$ 的行向量组等价.],[$C$ 的列向量组与 $B$ 的列向量组等价.])
]

#ezexam.question(label: n => [2014 数一 6、数二 8、数三 6])[
设 $alpha_1,alpha_2,alpha_3$ 均为3维向量，则对任意常数 $k,l$，向量组 $alpha_1+k alpha_3,alpha_2+l alpha_3$ 线性无关是向量组 $alpha_1,alpha_2,alpha_3$ 线性无关的
#choices([必要非充分条件.],[充分非必要条件.],[充分必要条件.],[既非充分也非必要条件.])
]

#ezexam.question(label: n => [2015 数一 20])[
设向量组 $alpha_1,alpha_2,alpha_3$ 为 $bold(upright(R))^3$ 的一个基，$beta_1=2alpha_1+2k alpha_3,beta_2=2alpha_2,beta_3=alpha_1+(k+1)alpha_3$.

（Ⅰ）证明向量组 $beta_1,beta_2,beta_3$ 为 $bold(upright(R))^3$ 的一个基；

（Ⅱ）当 $k$ 为何值时，存在非零向量 $xi$ 在基 $alpha_1,alpha_2,alpha_3$ 与基 $beta_1,beta_2,beta_3$ 下的坐标相同，并求所有的 $xi$.
]

#ezexam.question(label: n => [2017 数一 13、数三 13])[
设矩阵 $A=mat(1,0,1;1,1,2;0,1,1)$，$alpha_1,alpha_2,alpha_3$ 为线性无关的3维列向量组，则向量组 $A alpha_1,A alpha_2,A alpha_3$ 的秩为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2018 数三 13])[
设 $A$ 为 3 阶矩阵，$alpha_1,alpha_2,alpha_3$ 是线性无关的向量组. 若 $A alpha_1=alpha_1+alpha_2$，$A alpha_2=alpha_2+alpha_3$，$A alpha_3=alpha_1+alpha_3$，则 $|A|=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2019 数一 20])[
设向量 $bold(alpha)_1=(1,2,1)^T$，$bold(alpha)_2=(1,3,2)^T$，$bold(alpha)_3=(1,a,3)^T$ 为 $bold(R)^3$ 的一个基，$bold(beta)=(1,1,1)^T$ 在这个基下的坐标为 $(b,c,1)^T$.

（1）求 $a,b,c$；

（2）证明 $bold(alpha)_2,bold(alpha)_3,bold(beta)$ 为 $bold(R)^3$ 的一个基，并求 $bold(alpha)_2,bold(alpha)_3,bold(beta)$ 到 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 的过渡矩阵.
]

#ezexam.question(label: n => [2019 数二 22、数三 20])[
已知向量组Ⅰ：$bold(alpha)_1=(1,1,4)^T$，$bold(alpha)_2=(1,0,4)^T$，$bold(alpha)_3=(1,2,a^2+3)^T$；向量组Ⅱ：$bold(beta)_1=(1,1,a+3)^T$，$bold(beta)_2=(0,2,1-a)^T$，$bold(beta)_3=(1,3,a^2+3)^T$. 若向量组Ⅰ与向量组Ⅱ等价，求 $a$ 的取值，并将 $bold(beta)_3$ 用 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性表示.
]

#ezexam.question(label: n => [2020 数一 6])[
已知直线 $l_1:(x-a_2)/a_1=(y-b_2)/b_1=(z-c_2)/c_1$ 与直线 $l_2:(x-a_3)/a_2=(y-b_3)/b_2=(z-c_3)/c_2$ 相交于一点. 记向量 $bold(alpha)_i=(a_i,b_i,c_i)^T$，$i=1,2,3$，则（　）.
#choices([$bold(alpha)_1$ 可由 $bold(alpha)_2,bold(alpha)_3$ 线性表示.],[$bold(alpha)_2$ 可由 $bold(alpha)_1,bold(alpha)_3$ 线性表示.],[$bold(alpha)_3$ 可由 $bold(alpha)_1,bold(alpha)_2$ 线性表示.],[$bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性无关.])
]

#ezexam.question(label: n => [2020 数二 7、数三 5])[
设4阶矩阵 $A=(a_(i j))$ 不可逆，$a_(1 2)$ 的代数余子式 $A_(1 2)!=0$，$bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4$ 为矩阵 $A$ 的列向量组，$A^*$ 为 $A$ 的伴随矩阵，则方程组 $A^* bold(x)=bold(0)$ 的通解为（　）.
#choices([$bold(x)=k_1 bold(alpha)_1+k_2 bold(alpha)_2+k_3 bold(alpha)_3$，其中 $k_1,k_2,k_3$ 为任意常数.],[$bold(x)=k_1 bold(alpha)_1+k_2 bold(alpha)_2+k_3 bold(alpha)_4$，其中 $k_1,k_2,k_3$ 为任意常数.],[$bold(x)=k_1 bold(alpha)_1+k_2 bold(alpha)_3+k_3 bold(alpha)_4$，其中 $k_1,k_2,k_3$ 为任意常数.],[$bold(x)=k_1 bold(alpha)_2+k_2 bold(alpha)_3+k_3 bold(alpha)_4$，其中 $k_1,k_2,k_3$ 为任意常数.])
]

#ezexam.question(label: n => [2021 数二 9])[
设3阶矩阵 $A=(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3)$，$B=(bold(beta)_1,bold(beta)_2,bold(beta)_3)$. 若向量组 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 可以由向量组 $bold(beta)_1,bold(beta)_2,bold(beta)_3$ 线性表示出，则（　）.
#choices([$A bold(x)=bold(0)$ 的解均为 $B bold(x)=bold(0)$ 的解.],[$A^T bold(x)=bold(0)$ 的解均为 $B^T bold(x)=bold(0)$ 的解.],[$B bold(x)=bold(0)$ 的解均为 $A bold(x)=bold(0)$ 的解.],[$B^T bold(x)=bold(0)$ 的解均为 $A^T bold(x)=bold(0)$ 的解.])
]

#ezexam.question(label: n => [2022 数一 7、数二 10、数三 7])[
设 $bold(alpha)_1=(lambda,1,1)^T$，$bold(alpha)_2=(1,lambda,1)^T$，$bold(alpha)_3=(1,1,lambda)^T$，$bold(alpha)_4=(1,lambda,lambda^2)^T$. 若向量组 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 与 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_4$ 等价，则 $lambda$ 的取值范围是（　）.
#choices([${0,1}$.],[${lambda | lambda in bold(R),lambda!=-2}$.],[${lambda | lambda in bold(R),lambda!=-1,lambda!=-2}$.],[${lambda | lambda in bold(R),lambda!=-1}$.])
]

#ezexam.question(label: n => [2023 数一 7、数二 10、数三 7])[
已知向量 $bold(alpha)_1=(1,2,3)^T$，$bold(alpha)_2=(2,1,1)^T$，$bold(beta)_1=(2,5,9)^T$，$bold(beta)_2=(1,0,1)^T$. 若 $bold(gamma)$ 既可由 $bold(alpha)_1,bold(alpha)_2$ 线性表示，也可由 $bold(beta)_1,bold(beta)_2$ 线性表示，则 $bold(gamma)=$（　）.
#choices([$k(3,3,4)^T$，$k in bold(R)$.],[$k(3,5,10)^T$，$k in bold(R)$.],[$k(-1,1,2)^T$，$k in bold(R)$.],[$k(1,5,8)^T$，$k in bold(R)$.])
]

#ezexam.question(label: n => [2024 数一 6])[
设向量 $bold(alpha)_1=mat(a;1;-1;1)$，$bold(alpha)_2=mat(1;1;b;a)$，$bold(alpha)_3=mat(1;a;-1;1)$. 若 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性相关，且其中任意两个向量均线性无关，则（　）.
#choices([$a=1,b!=-1$],[$a=1,b=-1$],[$a!=-2,b=2$],[$a=-2,b=2$])
]

#ezexam.question(label: n => [2024 数二 16])[
设向量 $bold(alpha)_1=mat(a;1;-1;1)$，$bold(alpha)_2=mat(1;1;b;a)$，$bold(alpha)_3=mat(1;a;-1;1)$. 若 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性相关，且其中任意两个向量均线性无关，则 $a b=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2025 数一 6])[
设 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4$ 是 $n$ 维列向量，$bold(alpha)_1,bold(alpha)_2$ 线性无关，$bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性相关，且 $bold(alpha)_1+bold(alpha)_2+bold(alpha)_4=bold(0)$. 在空间直角坐标系 $O-x y z$ 中，关于 $x,y,z$ 的方程组 $x bold(alpha)_1+y bold(alpha)_2+z bold(alpha)_3=bold(alpha)_4$ 的几何图形是（　）.
#choices([过原点的一个平面.],[过原点的一条直线.],[不过原点的一个平面.],[不过原点的一条直线.])
]

#ezexam.question(label: n => [2025 数三 21])[
设矩阵 $A=mat(1,-1,3,0,-1;-1,0,-2,-a,-1;1,1,a,2,3)$ 的秩为2.

（1）求 $a$ 的值；

（2）求 $A$ 的列向量组的一个极大线性无关组 $bold(alpha),bold(beta)$，并求矩阵 $H$，使得 $A=G H$，其中 $G=(bold(alpha),bold(beta))$.
]

#ezexam.question(label: n => [2025 数二 16])[
设矩阵 $A=(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4)$. 若 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性无关，且 $bold(alpha)_1+bold(alpha)_2=bold(alpha)_3+bold(alpha)_4$，则方程组 $A bold(x)=bold(alpha)_1+4bold(alpha)_4$ 的通解为 $bold(x)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2026 数一 6])[
设 $A,B$ 为 $n$ 阶矩阵，$bold(beta)$ 是 $n$ 维列向量. 若 $A$ 的列向量组可由 $B$ 的列向量组线性表示，则（　）.
#choices([当 $A bold(x)=bold(beta)$ 有解时，$B bold(x)=bold(beta)$ 有解.],[当 $A^"T" bold(x)=bold(beta)$ 有解时，$B^"T" bold(x)=bold(beta)$ 有解.],[当 $B bold(x)=bold(beta)$ 有解时，$A bold(x)=bold(beta)$ 有解.],[当 $B^"T" bold(x)=bold(beta)$ 有解时，$A^"T" bold(x)=bold(beta)$ 有解.])
]

#ezexam.question(label: n => [2026 数一 21、数二 22、数三 21])[
已知向量组 $bold(alpha)_1=(1,0,-1,-1)^"T"$，$bold(alpha)_2=(1,-1,0,-2)^"T"$，$bold(alpha)_3=(0,-1,1,-1)^"T"$，$bold(alpha)_4=(0,1,-1,1)^"T"$. 记 $A=(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4)$，$G=(bold(alpha)_1,bold(alpha)_2)$.

（1）证明：$bold(alpha)_1,bold(alpha)_2$ 是向量组的极大线性无关组；

（2）求矩阵 $H$ 使得 $A=G H$，并求 $A^10$.
]
