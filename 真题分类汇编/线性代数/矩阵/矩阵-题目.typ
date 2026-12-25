#import "../../template.typ": collection
#show: collection.with(title: "矩阵分类汇编", subject: "矩阵")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：矩阵

#ezexam.question(label: n => [1987 数一 7])[
设矩阵 $A$ 和 $B$ 满足关系式 $A B=A+2B$，其中 $A=mat(3,0,1;1,1,0;0,1,4)$，求矩阵 $B$.
]

#ezexam.question(label: n => [1987 数三 1（4）])[
设 $D$ 是矩阵 $A$ 的 $r$ 阶非零子式且含 $D$ 的一切 $r+1$ 阶子式均为0，则矩阵 $A$ 的一切 $r+1$ 阶子式均为0.（　）
]

#ezexam.question(label: n => [1987 数三 11、数四 11])[
设矩阵 $A=mat(4,2,3;1,1,0;-1,2,3)$，且 $A B=A+2B$，求矩阵 $B$.
]

#ezexam.question(label: n => [1987 数四 1（4）])[
设 $A$ 为 $n$ 阶方阵，$k$ 为常数，则 $abs(k A)=k abs(A)$.（　）
]

#ezexam.question(label: n => [1988 数一 9])[
已知 $A P=P B$，其中 $B=mat(1,0,0;0,0,0;0,0,-1),P=mat(1,0,0;2,-1,0;2,1,1)$，求 $A,A^5$.
]

#ezexam.question(label: n => [1988 数一 10])[
已知矩阵 $A=mat(2,0,0;0,0,1;0,1,x)$ 与 $B=mat(2,0,0;0,y,0;0,0,-1)$ 相似.

（1）求 $x$ 与 $y$.

（2）求一个满足 $P^(-1)A P=B$ 的可逆阵 $P$.
]

#ezexam.question(label: n => [1988 数三 1（4）、数四 1（4）])[
若 $A$ 与 $B$ 均为 $n$ 阶非零方阵且 $A B=O$，则秩 $r(A)<n$.（　）
]

#ezexam.question(label: n => [1988 数三 2（3）、数四 2（3）])[
设 $A=mat(0,0,0,1;0,0,1,0;0,1,0,0;1,0,0,0)$，则 $A^(-1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1988 数三 11])[
设3阶方阵 $A$ 的伴随矩阵为 $A^*$，且 $abs(A)=1/2$，求 $abs((3A)^(-1)-2A^*)$.
]

#ezexam.question(label: n => [1988 数四 10])[
设 $n$ 阶方阵 $A$ 满足矩阵方程 $A^2-3A-2E=0$（$A$ 是给定的，$E$ 是 $n$ 阶单位阵），求证 $A$ 可逆，并求其逆.
]

#ezexam.question(label: n => [1989 数一 1（5）])[
设矩阵 $A=mat(3,0,0;1,4,0;0,0,3),E=mat(1,0,0;0,1,0;0,0,1)$，则矩阵 $(A-2E)^(-1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数三 2（3）、数四 2（3）])[
设 $A$ 为 $n$ 阶方阵且 $abs(A)=0$，则（　）.
#choices([$A$ 中必有两行（列）的元素对应成比例.],[$A$ 中任意一行（列）向量是其余各行（列）向量的线性组合.],[$A$ 中必有一行（列）向量是其余各行（列）向量的线性组合.],[$A$ 中至少有一行（列）的元素全为0.])
]

#ezexam.question(label: n => [1989 数三 2（4）])[
设 $A$ 和 $B$ 均为 $n times n$ 矩阵，则必有（　）.
#choices([$abs(A+B)=abs(A)+abs(B)$],[$A B=B A$],[$abs(A B)=abs(B A)$],[$(A+B)^(-1)=A^(-1)+B^(-1)$])
]

#ezexam.question(label: n => [1989 数三 7、数四 6])[
已知 $X=A X+B$，其中
$ A=mat(0,1,0;-1,1,1;-1,0,-1),quad B=mat(1,-1;2,0;5,-3), $
求矩阵 $X$.
]

#ezexam.question(label: n => [1990 数一 7])[
设四阶矩阵
$ B=mat(1,-1,0,0;0,1,-1,0;0,0,1,-1;0,0,0,1),quad C=mat(2,1,3,4;0,2,1,3;0,0,2,1;0,0,0,2) $
且矩阵 $A$ 满足关系式 $A(E-C^(-1)B)^T C^T=E$，其中 $E$ 为四阶单位矩阵，$C^(-1)$ 表示 $C$ 的逆矩阵，$C^T$ 表示 $C$ 的转置矩阵. 将上述关系式化简并求矩阵 $A$.
]

#ezexam.question(label: n => [1990 数三 7])[
已知对于 $n$ 阶方阵 $A$，存在自然数 $k$，使得 $A^k=O$，试证明矩阵 $E-A$ 可逆并写出其逆矩阵的表达式（$E$ 为 $n$ 阶单位阵）.
]

#ezexam.question(label: n => [1990 数四 2（4）])[
设 $A$ 是 $n$ 阶可逆矩阵，$A^*$ 是 $A$ 的伴随矩阵，则（　）.
#choices([$abs(A^*)=abs(A)^(n-1)$],[$abs(A^*)=abs(A)$],[$abs(A^*)=abs(A)^n$],[$abs(A^*)=abs(A^(-1))$])
]

#ezexam.question(label: n => [1991 数一 1（5）、数二 1（5）])[
设4阶方阵 $A=mat(5,2,0,0;2,1,0,0;0,0,1,-2;0,0,1,1)$，则 $A$ 的逆阵 $A^(-1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1991 数一 2（5）、数二 2（5）])[
设 $n$ 阶方阵 $A$、$B$、$C$ 满足关系式 $A B C=E$，其中 $E$ 是 $n$ 阶单位阵，则必有
#choices([$A C B=E$.],[$C B A=E$.],[$B A C=E$.],[$B C A=E$.])
]

#ezexam.question(label: n => [1991 数五 2（3）])[
设 $A,B$ 为 $n$ 阶方阵，满足等式 $A B=0$，则必有
#choices([$A=0$ 或 $B=0$.],[$A+B=0$.],[$abs(A)=0$ 或 $abs(B)=0$.],[$abs(A)+abs(B)=0$.])
]

#ezexam.question(label: n => [1991 数五 10])[
设 $n$ 阶矩阵 $A$ 和 $B$ 满足条件 $A+B=A B$.

（1）证明 $A-E$ 为可逆矩阵，其中 $E$ 是 $n$ 阶单位矩阵；

（2）已知 $B=mat(1,-3,0;2,1,0;0,0,2)$，求矩阵 $A$.
]

#ezexam.question(label: n => [1991 数四 1（4）])[
设 $A$ 和 $B$ 为可逆矩阵，$X=mat(0,A;B,0)$ 为分块矩阵，则 $X^(-1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1991 数四 2（3）])[
设 $A$ 为 $n$ 阶可逆矩阵，$lambda$ 是 $A$ 的一个特征根，则 $A$ 的伴随矩阵 $A^*$ 的特征根之一是
#choices([$lambda^(-1) abs(A)^n$.],[$lambda^(-1) abs(A)$.],[$lambda abs(A)$.],[$lambda abs(A)^n$.])
]

#ezexam.question(label: n => [1992 数一 1（5）])[
设 $A=mat(a_1 b_1,a_1 b_2,dots,a_1 b_n;a_2 b_1,a_2 b_2,dots,a_2 b_n;dots.v,dots.v,,dots.v;a_n b_1,a_n b_2,dots,a_n b_n)$，其中 $a_i!=0,b_i!=0 (i=1,2,dots,n)$. 则矩阵 $A$ 的秩 $r(A)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数三 1（4）])[
设 $A$ 为 $m$ 阶方阵，$B$ 为 $n$ 阶方阵，且 $abs(A)=a,abs(B)=b,C=mat(O,A;B,O)$，则 $abs(C)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数三 9])[
设矩阵 $A$ 与 $B$ 相似，其中
$ A=mat(-2,0,0;2,x,2;3,1,1),quad B=mat(-1,0,0;0,2,0;0,0,y). $
（1）求 $x$ 和 $y$ 的值；

（2）求可逆矩阵 $P$，使得 $P^(-1)A P=B$.
]

#ezexam.question(label: n => [1992 数三 10])[
已知三阶矩阵 $B!=O$，且 $B$ 的每一个向量都是以下方程组的解：
$ cases(x_1+2x_2-2x_3=0,2x_1-x_2+lambda x_3=0,3x_1+x_2-x_3=0) $
（1）求 $lambda$ 的值；

（2）证明 $abs(B)=0$.
]

#ezexam.question(label: n => [1992 数四 2（3）])[
设 $A,B,A+B,A^(-1)+B^(-1)$ 均为 $n$ 阶可逆矩阵，则 $(A^(-1)+B^(-1))^(-1)$ 等于（　）.
#choices([$A^(-1)+B^(-1)$],[$A+B$],[$A(A+B)^(-1)B$],[$(A+B)^(-1)$])
]

#ezexam.question(label: n => [1992 数四 10])[
设矩阵 $A=mat(1,0,1;0,2,0;1,0,1)$，矩阵 $X$ 满足 $A X+E=A^2+X$，其中 $E$ 为三阶单位矩阵，试求出矩阵 $X$.
]

#ezexam.question(label: n => [1993 数一 2（5）、数二 2（5）])[
已知 $Q=mat(1,2,3;2,4,t;3,6,9)$，$P$ 为三阶非零矩阵，且满足 $P Q=0$，则（　）.
#choices[$t=6$ 时 $P$ 的秩必为1][$t=6$ 时 $P$ 的秩必为2][$t≠6$ 时 $P$ 的秩必为1][$t≠6$ 时 $P$ 的秩必为2]
]

#ezexam.question(label: n => [1993 数四 1（4）、数五 1（4）])[
设4阶方阵 $A$ 的秩为2，则其伴随矩阵 $A^*$ 的秩为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1993 数五 8])[
已知三阶矩阵 $A$ 的逆矩阵为
$ A^(-1)=mat(1,1,1;1,2,1;1,1,3), $
试求伴随矩阵 $A^*$ 的逆矩阵.
]

#ezexam.question(label: n => [1994 数一 1（5）、数二 1（5）])[
已知 $alpha=(1,2,3)$，$beta=(1,1/2,1/3)$. 设 $A=alpha^T beta$，其中 $alpha^T$ 为 $alpha$ 的转置，则 $A^n=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1994 数一 9、数二 9])[
设 $A$ 为 $n$ 阶非零方阵，$A^*$ 是 $A$ 的伴随矩阵，$A^T$ 是 $A$ 的转置矩阵. 当 $A^*=A^T$ 时，证明 $det A≠0$.
]

#ezexam.question(label: n => [1994 数二 8（2）])[
设四元线性齐次方程组（Ⅰ）为 $cases(x_1+x_2=0,x_2-x_4=0)$，又已知线性齐次方程组（Ⅱ）的通解为 $k_1(0,1,1,0)+k_2(-1,2,2,1)$.
]

#ezexam.question(label: n => [1994 数四 1（4）、数五 1（4）])[
设 $A=mat(0,a_1,0,dots,0;0,0,a_2,dots,0;dots,dots,dots,dots,dots;0,0,0,dots,a_(n-1);a_n,0,0,dots,0)$，其中 $a_i≠0$，$i=1,2,dots,n$，则 $A^(-1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1994 数五 2（3）])[
设 $A,B$ 都是 $n$ 阶非零矩阵，且 $A B=0$，则 $A$ 和 $B$ 的秩（　）.
#choices[必有一个等于零][都小于 $n$][一个小于 $n$，一个等于 $n$][都等于 $n$]
]

#ezexam.question(label: n => [1994 数四 2（3）])[
设 $A$ 是 $m times n$ 矩阵，$C$ 是 $n$ 阶可逆矩阵，矩阵 $A$ 的秩为 $r$，矩阵 $B=A C$ 的秩为 $r_1$，则（　）.
#choices[$r>r_1$][$r<r_1$][$r=r_1$][$r$ 与 $r_1$ 的关系依 $C$ 而定]
]

#ezexam.question(label: n => [1995 数MBA 8])[
设三维列向量 $alpha=(1,0,-1)^T$，三阶方阵 $A=3I-alpha alpha^T$，其中 $I$ 为三阶单位矩阵.

（1）求矩阵 $A$；

（2）$A$ 是否可逆？若可逆，求 $A^(-1)$.
]

#ezexam.question(label: n => [1995 数一 1（5）、数二 1（5）])[
设三阶方阵 $A,B$ 满足 $A^(-1)B A=6A+B A$，且 $A=mat(1/3,0,0;0,1/4,0;0,0,1/7)$，则 $B=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1995 数一 2（5）、数二 2（5）])[
设 $A=mat(a_11,a_12,a_13;a_21,a_22,a_23;a_31,a_32,a_33)$，$B=mat(a_21,a_22,a_23;a_11,a_12,a_13;a_31+a_11,a_32+a_12,a_33+a_13)$，$P_1=mat(0,1,0;1,0,0;0,0,1)$，$P_2=mat(1,0,0;0,1,0;1,0,1)$，则必有（　）.
#choices[$A P_1 P_2=B$][$A P_2 P_1=B$][$P_1 P_2 A=B$][$P_2 P_1 A=B$]
]

#ezexam.question(label: n => [1995 数四 1（4）、数五 1（4）])[
设 $A=mat(1,0,0;2,2,0;3,4,5)$，$A^*$ 是 $A$ 的伴随矩阵，则 $(A^*)^(-1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1995 数五 2（3）])[
设 $n$ 维行向量 $alpha=(1/2,0,dots,0,1/2)$，$A=I-alpha^T alpha$，$B=I+2alpha^T alpha$，其中 $I$ 为 $n$ 阶单位矩阵，则 $A B=$（　）.
#choices[0][$-I$][$I$][$I+alpha^T alpha$]
]

#ezexam.question(label: n => [1995 数五 10])[
已知三阶矩阵 $A$ 满足 $A alpha_i=i alpha_i$（$i=1,2,3$），其中 $alpha_1=(1,2,2)^T$，$alpha_2=(2,-2,1)^T$，$alpha_3=(-2,-1,2)^T$. 求 $A$.
]

#ezexam.question(label: n => [1996 数一 1（5）])[
设 $A$ 是 $4 times 3$ 矩阵，且秩 $r(A)=2$，而 $B=mat(1,0,2;0,2,0;-1,0,3)$，则 $r(A B)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1996 数一 8])[
设 $A=I-xi xi^T$，其中 $I$ 是 $n$ 阶单位矩阵，$xi$ 是 $n$ 维非零列向量，$xi^T$ 是其转置. 证明：

（1）$A^2=A$ 的充要条件是 $xi^T xi=1$；

（2）当 $xi^T xi=1$ 时，$A$ 是不可逆矩阵.
]

#ezexam.question(label: n => [1996 数四 2（3）、数五 2（3）])[
设 $n$ 阶矩阵 $A$ 非奇异（$n>=2$），$A^*$ 为伴随矩阵，则（　）.
#choices[$(A^*)^*=(det A)^(n-1)A$][$(A^*)^*=(det A)^(n+1)A$][$(A^*)^*=(det A)^(n-2)A$][$(A^*)^*=(det A)^(n+2)A$]
]

#ezexam.question(label: n => [1997 数一 1（4）])[
设 $A=mat(1,2,-2;4,t,3;3,-1,1)$，$B$ 为三阶非零矩阵，且 $A B=0$，则 $t=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1997 数一 8])[
设 $A$ 是 $n$ 阶可逆方阵，将 $A$ 的第 $i$ 行和第 $j$ 行对换后得到的矩阵记为 $B$.

（1）证明 $B$ 可逆；

（2）求 $A B^(-1)$.
]

#ezexam.question(label: n => [1997 数三 2（4）])[
设 $A,B$ 为同阶可逆矩阵，则（　）.
#choices[$A B=B A$][存在可逆矩阵 $P$，使 $P^(-1)A P=B$][存在可逆矩阵 $C$，使 $C^T A C=B$][存在可逆矩阵 $P$ 和 $Q$，使 $P A Q=B$]
]

#ezexam.question(label: n => [1997 数三 9、数四 9])[
设 $A$ 为 $n$ 阶非奇异矩阵，$alpha$ 为 $n$ 维列向量，$b$ 为常数. 记分块矩阵
$ P=mat(I,0;-alpha^T A^*,det A), quad Q=mat(A,alpha;alpha^T,b), $
其中 $A^*$ 是矩阵 $A$ 的伴随矩阵，$I$ 为 $n$ 阶单位矩阵.

（1）计算并化简 $P Q$；

（2）证明：矩阵 $Q$ 可逆的充要条件是 $alpha^T A^(-1)alpha≠b$.
]

#ezexam.question(label: n => [1997 数二 3（6）])[
已知 $A=mat(1,1,-1;0,1,1;0,0,-1)$，且 $A^2-A B=I$，其中 $I$ 是三阶单位矩阵. 求矩阵 $B$.
]

#ezexam.question(label: n => [1997 数四 1（3）])[
设 $n$ 阶矩阵
$ A=mat(0,1,1,dots,1,1;1,0,1,dots,1,1;1,1,0,dots,1,1;dots.v,dots.v,dots.v,dots.down,dots.v,dots.v;1,1,1,dots,0,1;1,1,1,dots,1,0), $
则 $det A=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1997 数四 10])[
设矩阵 $A$ 与 $B$ 相似，且
$ A=mat(1,-1,1;2,4,-2;-3,-3,a), quad B=mat(2,0,0;0,2,0;0,0,b). $
（1）求 $a,b$ 的值；

（2）求可逆矩阵 $P$，使 $P^(-1)A P=B$.
]

#ezexam.question(label: n => [1998 数一 2（4）])[
设矩阵 $mat(a_1,b_1,c_1;a_2,b_2,c_2;a_3,b_3,c_3)$ 是满秩的，则直线
$ frac(x-a_3,a_1-a_2)=frac(y-b_3,b_1-b_2)=frac(z-c_3,c_1-c_2) $
与直线
$ frac(x-a_1,a_2-a_3)=frac(y-b_1,b_2-b_3)=frac(z-c_1,c_2-c_3) $
（　）.
#choices[相交于一点.][重合.][平行但不重合.][异面.]
]

#ezexam.question(label: n => [1998 数三 1（4）、数四 1（3）])[
设矩阵 $A,B$ 满足 $A^* B A=2B A-8E$，其中 $A=mat(1,0,0;0,-2,0;0,0,1)$，$E$ 为单位矩阵，$A^*$ 为 $A$ 的伴随矩阵，则 $B=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1998 数三 2（4）])[
设 $n$（$n>=3$）阶矩阵
$ A=mat(1,a,a,dots,a;a,1,a,dots,a;a,a,1,dots,a;dots.v,dots.v,dots.v,,dots.v;a,a,a,dots,1), $
若矩阵 $A$ 的秩为 $n-1$，则 $a$ 必为（　）.
#choices[1.][$frac(1,1-n)$.][$-1$.][$frac(1,n-1)$.]
]

#ezexam.question(label: n => [1998 数二 2（5）])[
设 $A$ 是任一 $n$（$n>=3$）阶方阵，$A^*$ 是其伴随矩阵，又 $k$ 为常数，且 $k!=0,plus.minus 1$，则必有 $(k A)^*=$（　）.
#choices[$k A^*$.][$k^(n-1) A^*$.][$k^n A^*$.][$k^(-1) A^*$.]
]

#ezexam.question(label: n => [1998 数二 12])[
设 $(2E-C^(-1)B)A^"T"=C^(-1)$，其中 $E$ 是4阶单位矩阵，$A^"T"$ 是4阶矩阵 $A$ 的转置矩阵，
$ B=mat(1,2,-3,-2;0,1,2,-3;0,0,1,2;0,0,0,1), quad C=mat(1,2,0,1;0,1,2,0;0,0,1,2;0,0,0,1), $
求 $A$.
]

#ezexam.question(label: n => [1999 数三 1（3）])[
设 $A=mat(1,0,1;0,2,0;1,0,1)$，而 $n>=2$ 为正整数，则 $A^n-2A^(n-1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1999 数二 11])[
设矩阵 $A=mat(1,1,-1;-1,1,1;1,-1,1)$，矩阵 $X$ 满足 $A^* X=A^(-1)+2X$，其中 $A^*$ 是 $A$ 的伴随矩阵，求矩阵 $X$.
]

#ezexam.question(label: n => [1999 数四 1（3）])[
设 $A=mat(1,0,1;0,2,0;1,0,1)$，而 $n>=2$ 为整数，则 $A^n-2A^(n-1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1999 数四 1（4）])[
已知 $A B-B=A$，其中 $B=mat(1,-2,0;2,1,0;0,0,2)$，则 $A=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1999 数四 9])[
设矩阵 $A=mat(3,2,-2;-k,-1,k;4,2,-3)$. 问当 $k$ 为何值时，存在可逆矩阵 $P$，使得 $P^(-1)A P$ 为对角矩阵？并求出 $P$ 和相应的对角矩阵.
]

#ezexam.question(label: n => [2000 数一 1（4）])[
已知方程组 $mat(1,2,1;2,3,a+2;1,a,-2)mat(x_1;x_2;x_3)=mat(1;3;0)$ 无解，则 $a=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2000 数一 10])[
设矩阵 $A$ 的伴随矩阵 $A^*=mat(1,0,0,0;0,1,0,0;1,0,1,0;0,-3,0,8)$，且
$ A B A^(-1)=B A^(-1)+3E, $
其中 $E$ 为4阶单位矩阵，求矩阵 $B$.
]

#ezexam.question(label: n => [2000 数二 1（5）])[
设 $A=mat(1,0,0,0;-2,3,0,0;0,-4,5,0;0,0,-6,7)$，$E$ 为4阶单位矩阵，且 $B=(E+A)^(-1)(E-A)$，则 $(E+B)^(-1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2000 数二 12])[
设 $alpha=mat(1;2;1),beta=mat(1;frac(1,2);0),gamma=mat(0;0;8)$，$A=alpha beta^T,B=beta^T alpha$，其中 $beta^T$ 是 $beta$ 的转置，求解方程
$ 2B^2 A^2 x=A^4 x+B^4 x+gamma. $
]

#ezexam.question(label: n => [2001 数一 1（4）])[
设矩阵 $A$ 满足 $A^2+A-4E=O$，其中 $E$ 为单位矩阵，则 $(A-E)^(-1)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2001 数三 1（3）、数四 1（4）])[
设矩阵 $A=mat(k,1,1,1;1,k,1,1;1,1,k,1;1,1,1,k)$，且秩 $(A)=3$，则 $k=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2001 数三 2（3）、数四 2（3）])[
设
$ A=mat(a_11,a_12,a_13,a_14;a_21,a_22,a_23,a_24;a_31,a_32,a_33,a_34;a_41,a_42,a_43,a_44), quad B=mat(a_14,a_13,a_12,a_11;a_24,a_23,a_22,a_21;a_34,a_33,a_32,a_31;a_44,a_43,a_42,a_41), \
P_1=mat(0,0,0,1;0,1,0,0;0,0,1,0;1,0,0,0), quad P_2=mat(1,0,0,0;0,0,1,0;0,1,0,0;0,0,0,1), $
其中 $A$ 可逆，则 $B^(-1)$ 等于（　）.
#choices[$A^(-1) P_1 P_2$.][$P_1 A^(-1) P_2$.][$P_1 P_2 A^(-1)$.][$P_2 A^(-1) P_1$.]
]

#ezexam.question(label: n => [2001 数二 1（5）])[
设方程 $mat(a,1,1;1,a,1;1,1,a)mat(x_1;x_2;x_3)=mat(1;1;-2)$ 有无穷多个解，则 $a=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2001 数二 11])[
已知矩阵 $A=mat(1,0,0;1,1,0;1,1,1)$，$B=mat(0,1,1;1,0,1;1,1,0)$，且矩阵 $X$ 满足 $A X A+B X B=A X B+B X A+E$，其中 $E$ 是3阶单位阵，求 $X$.
]

#ezexam.question(label: n => [2002 数二 11])[
已知 $A,B$ 为3阶矩阵，且满足 $2A^(-1)B=B-4E$，其中 $E$ 是3阶单位矩阵.

（1）证明：矩阵 $A-2E$ 可逆；

（2）若 $B=mat(1,-2,0;1,2,0;0,0,2)$，求矩阵 $A$.
]

#ezexam.question(label: n => [2002 数四 1（3）])[
设矩阵 $A=mat(1,-1;2,3),B=A^2-3A+2E$，则 $B^(-1)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2002 数四 2（3）])[
设 $A,B$ 为 $n$ 阶矩阵，$A^*,B^*$ 分别为 $A,B$ 对应的伴随矩阵. 分块矩阵 $C=mat(A,O;O,B)$，则 $C$ 的伴随矩阵 $C^*=$（　）.
#choices[$mat(|A|A^*,O;O,|B|B^*)$.][$mat(|B|B^*,O;O,|A|A^*)$.][$mat(|A|B^*,O;O,|B|A^*)$.][$mat(|B|A^*,O;O,|A|B^*)$.]
]

#ezexam.question(label: n => [2003 数三 1（4）、数四 1（5）])[
设 $n$ 维向量 $alpha=(a,0,dots,0,a)^T,a<0$；$E$ 为 $n$ 阶单位矩阵，矩阵
$ A=E-alpha alpha^T,B=E+1/a alpha alpha^T, $
其中 $A$ 的逆矩阵为 $B$，则 $a=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2003 数三 2（4）])[
设三阶矩阵 $A=mat(a,b,b;b,a,b;b,b,a)$，若 $A$ 的伴随矩阵的秩等于1，则必有（　）.
#choices[$a=b$ 或 $a+2b=0$.][$a=b$ 或 $a+2b != 0$.][$a != b$ 且 $a+2b=0$.][$a != b$ 且 $a+2b != 0$.]
]

#ezexam.question(label: n => [2003 数二 1（5）])[
设 $alpha$ 为3维列向量，$alpha^T$ 是 $alpha$ 的转置. 若 $alpha alpha^T=mat(1,-1,1;-1,1,-1;1,-1,1)$，则 $alpha^T alpha=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2003 数四 1（4）])[
设 $A,B$ 均为三阶矩阵，$E$ 是三阶单位矩阵. 已知 $A B=2A+B,B=mat(2,0,2;0,4,0;2,0,2)$，则 $(A-E)^(-1)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2004 数一 11、数二 13])[
设 $A$ 是三阶方阵，将 $A$ 的第1列与第2列交换得 $B$，再把 $B$ 的第2列加到第3列得 $C$，则满足 $A Q=C$ 的可逆矩阵 $Q$ 为
#choices([$mat(0,1,0;1,0,0;1,0,1)$.],[$mat(0,1,0;1,0,1;0,0,1)$.],[$mat(0,1,0;1,0,0;0,1,1)$.],[$mat(0,1,1;1,0,0;0,0,1)$.])
]

#ezexam.question(label: n => [2004 数四 4])[
设 $A=mat(0,-1,0;1,0,0;0,0,-1),B=P^(-1)A P$，其中 $P$ 为三阶可逆矩阵，则 $B^2004-2A^2=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2005 数一 12、数二 14])[
设 $A$ 为 $n (n>=2)$ 阶可逆矩阵，交换 $A$ 的第1行与第2行得矩阵 $B$，$A^*,B^*$ 分别为 $A,B$ 的伴随矩阵，则
#choices([交换 $A^*$ 的第1列与第2列得 $B^*$.],[交换 $A^*$ 的第1行与第2行得 $B^*$.],[交换 $A^*$ 的第1列与第2列得 $-B^*$.],[交换 $A^*$ 的第1行与第2行得 $-B^*$.])
]

#ezexam.question(label: n => [2005 数三 12])[
设矩阵 $A=(a_(i j))_(3 times 3)$ 满足 $A^*=A^T$，其中 $A^*$ 为 $A$ 的伴随矩阵，$A^T$ 为 $A$ 的转置矩阵. 若 $a_11,a_12,a_13$ 为三个相等的正数，则 $a_11$ 为
#choices([$sqrt(3)/3$.],[3.],[$1/3$.],[$sqrt(3)$.])
]

#ezexam.question(label: n => [2005 数四 12])[
设 $A,B,C$ 均为 $n$ 阶矩阵，$E$ 为 $n$ 阶单位矩阵，若 $B=E+A B,C=A+C A$，则 $B-C$ 为
#choices([$E$.],[$-E$.],[$A$.],[$-A$.])
]

#ezexam.question(label: n => [2006 数一 12、数二 14、数三 13、数四 12])[
设 $A$ 为三阶矩阵，将 $A$ 的第2行加到第1行得 $B$，再将 $B$ 的第1列的 $-1$ 倍加到第2列得 $C$，记 $P=mat(1,1,0;0,1,0;0,0,1)$，则
#choices([$C=P^(-1)A P$.],[$C=P A P^(-1)$.],[$C=P^T A P$.],[$C=P A P^T$.])
]

#ezexam.question(label: n => [2006 数四 5])[
设矩阵 $A=mat(2,1;-1,2)$，$E$ 为二阶单位矩阵，矩阵 $B$ 满足 $B A=B+2E$，则 $B=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2007 数一 15、数二 16、数三 15、数四 15])[
设矩阵 $A=mat(0,1,0,0;0,0,1,0;0,0,0,1;0,0,0,0)$，则 $A^3$ 的秩为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2008 数一 5、数二 7、数三 5、数四 5])[
设 $A$ 为 $n$ 阶非零矩阵，$E$ 为 $n$ 阶单位矩阵. 若 $A^3=O$，则（　）.
#choices([$E-A$ 不可逆，$E+A$ 不可逆], [$E-A$ 不可逆，$E+A$ 可逆], [$E-A$ 可逆，$E+A$ 可逆], [$E-A$ 可逆，$E+A$ 不可逆])
]

#ezexam.question(label: n => [2009 数二 8、数三 6])[
设 $A,P$ 均为3阶矩阵，$P^T$ 为 $P$ 的转置矩阵，且 $P^T A P=mat(1,0,0;0,1,0;0,0,2)$. 若 $P=(alpha_1,alpha_2,alpha_3),Q=(alpha_1+alpha_2,alpha_2,alpha_3)$，则 $Q^T A Q$ 为
#choices([$mat(2,1,0;1,1,0;0,0,2)$.],[$mat(1,1,0;1,2,0;0,0,2)$.],[$mat(2,0,0;0,1,0;0,0,2)$.],[$mat(1,0,0;0,2,0;0,0,2)$.])
]

#ezexam.question(label: n => [2010 数一 5])[
设 $A$ 为 $m times n$ 矩阵，$B$ 为 $n times m$ 矩阵，$E$ 为 $m$ 阶单位矩阵. 若 $A B=E$，则
#choices([秩 $r(A)=m$，秩 $r(B)=m$.],[秩 $r(A)=m$，秩 $r(B)=n$.],[秩 $r(A)=n$，秩 $r(B)=m$.],[秩 $r(A)=n$，秩 $r(B)=n$.])
]

#ezexam.question(label: n => [2010 数二 23、数三 21])[
设 $A=mat(0,-1,4;-1,3,a;4,a,0)$，正交矩阵 $Q$ 使得 $Q^T A Q$ 为对角矩阵. 若 $Q$ 的第1列为 $1/sqrt(6)(1,2,1)^T$，求 $a,Q$.
]

#ezexam.question(label: n => [2011 数一 5、数二 7、数三 5])[
设 $A$ 为3阶矩阵，将 $A$ 的第2列加到第1列得矩阵 $B$，再交换 $B$ 的第2行与第3行得单位矩阵. 记
$ P_1=mat(1,0,0;1,1,0;0,0,1),quad P_2=mat(1,0,0;0,0,1;0,1,0), $
则 $A=$
#choices([$P_1 P_2$.],[$P_1^(-1)P_2$.],[$P_2 P_1$.],[$P_2 P_1^(-1)$.])
]

#ezexam.question(label: n => [2012 数一 6、数二 8、数三 6])[
设 $A$ 为3阶矩阵，$P$ 为3阶可逆矩阵，且 $P^(-1)A P=mat(1,0,0;0,1,0;0,0,2)$. 若 $P=(alpha_1,alpha_2,alpha_3),Q=(alpha_1+alpha_2,alpha_2,alpha_3)$，则 $Q^(-1)A Q=$
#choices([$mat(1,0,0;0,2,0;0,0,1)$.],[$mat(1,0,0;0,1,0;0,0,2)$.],[$mat(2,0,0;0,1,0;0,0,2)$.],[$mat(2,0,0;0,2,0;0,0,1)$.])
]

#ezexam.question(label: n => [2012 数一 13])[
设 $alpha$ 为3维单位列向量，$E$ 为3阶单位矩阵，则矩阵 $E-alpha alpha^T$ 的秩为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2013 数一 6、数二 8、数三 6])[
矩阵 $mat(1,a,1;a,b,a;1,a,1)$ 与 $mat(2,0,0;0,b,0;0,0,0)$ 相似的充分必要条件为
#choices([$a=0,b=2$.],[$a=0,b$ 为任意常数.],[$a=2,b=0$.],[$a=2,b$ 为任意常数.])
]

#ezexam.question(label: n => [2013 数一 20、数二 22、数三 20])[
设 $A=mat(1,a;1,0),B=mat(0,1;1,b)$. 问 $a,b$ 为何值时，存在矩阵 $C$ 使得 $A C-C A=B$，并求所有矩阵 $C$.
]

#ezexam.question(label: n => [2014 数一 21、数二 23、数三 21])[
证明 $n$ 阶矩阵 $mat(1,1,dots,1;1,1,dots,1;dots.v,dots.v,,dots.v;1,1,dots,1)$ 与 $mat(0,dots,0,1;0,dots,0,2;dots.v,,dots.v,dots.v;0,dots,0,n)$ 相似.
]

#ezexam.question(label: n => [2015 数二 22、数三 20])[
设矩阵 $A=mat(a,1,0;1,a,-1;0,1,a)$，且 $A^3=O$.

（Ⅰ）求 $a$ 的值；

（Ⅱ）若矩阵 $X$ 满足 $X-X A^2-A X+A X A^2=E$，其中 $E$ 为 3 阶单位矩阵，求 $X$.
]

#ezexam.question(label: n => [2016 数一 5])[
设 $A,B$ 是可逆矩阵，且 $A$ 与 $B$ 相似，则下列结论错误的是
#choices([$A^T$ 与 $B^T$ 相似.], [$A^(-1)$ 与 $B^(-1)$ 相似.], [$A+A^T$ 与 $B+B^T$ 相似.], [$A+A^(-1)$ 与 $B+B^(-1)$ 相似.])
]

#ezexam.question(label: n => [2016 数一 20])[
设矩阵 $A=mat(1,-1,-1;2,a,1;-1,1,a),B=mat(2,2;1,a;-a-1,-2)$. 当 $a$ 为何值时，方程 $A X=B$ 无解、有唯一解、有无穷多解？在有解时，求解此方程.
]

#ezexam.question(label: n => [2016 数一 21、数二 23、数三 21])[
已知矩阵 $A=mat(0,-1,1;2,-3,0;0,0,0)$.

（Ⅰ）求 $A^99$；

（Ⅱ）设 3 阶矩阵 $B=(alpha_1,alpha_2,alpha_3)$ 满足 $B^2=B A$. 记 $B^100=(beta_1,beta_2,beta_3)$，将 $beta_1,beta_2,beta_3$ 分别表示为 $alpha_1,alpha_2,alpha_3$ 的线性组合.
]

#ezexam.question(label: n => [2016 数二 7、数三 5])[
设 $A,B$ 是可逆矩阵，且 $A$ 与 $B$ 相似，则下列结论错误的是（　）.
#choices([$A^T$ 与 $B^T$ 相似.],[$A^(-1)$ 与 $B^(-1)$ 相似.],[$A+A^T$ 与 $B+B^T$ 相似.],[$A+A^(-1)$ 与 $B+B^(-1)$ 相似.])
]

#ezexam.question(label: n => [2016 数二 22、数三 20])[
设矩阵 $A=mat(1,1,1-a;1,0,a;a+1,1,a+1)$，$beta=mat(0;1;2a-2)$，且方程组 $A x=beta$ 无解.

（Ⅰ）求 $a$ 的值；

（Ⅱ）求方程组 $A^T A x=A^T beta$ 的通解.
]

#ezexam.question(label: n => [2016 数二 14])[
设矩阵 $mat(a,-1,-1;-1,a,-1;-1,-1,a)$ 与 $mat(1,1,0;0,-1,1;1,0,1)$ 等价，则 $a=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2017 数一 5、数三 5])[
设 $alpha$ 为 $n$ 维单位列向量，$E$ 为 $n$ 阶单位矩阵，则（　）.
#choices([$E-alpha alpha^T$ 不可逆.],[$E+alpha alpha^T$ 不可逆.],[$E+2alpha alpha^T$ 不可逆.],[$E-2alpha alpha^T$ 不可逆.])
]

#ezexam.question(label: n => [2017 数一 6、数二 8、数三 6])[
已知矩阵 $A=mat(2,0,0;0,2,1;0,0,1)$，$B=mat(2,1,0;0,2,0;0,0,1)$，$C=mat(1,0,0;0,2,0;0,0,2)$，则（　）.
#choices([$A$ 与 $C$ 相似，$B$ 与 $C$ 相似.],[$A$ 与 $C$ 相似，$B$ 与 $C$ 不相似.],[$A$ 与 $C$ 不相似，$B$ 与 $C$ 相似.],[$A$ 与 $C$ 不相似，$B$ 与 $C$ 不相似.])
]

#ezexam.question(label: n => [2017 数二 7])[
设 $A$ 为3阶矩阵，$P=(alpha_1,alpha_2,alpha_3)$ 为可逆矩阵，使得 $P^(-1)A P=mat(0,0,0;0,1,0;0,0,2)$，则 $A(alpha_1+alpha_2+alpha_3)=$（　）.
#choices([$alpha_1+alpha_2$],[$alpha_2+2alpha_3$],[$alpha_2+alpha_3$],[$alpha_1+2alpha_2$])
]

#ezexam.question(label: n => [2018 数一 5、数二 7、数三 5])[
下列矩阵中，与矩阵 $mat(1,1,0;0,1,1;0,0,1)$ 相似的为（　）.
#choices([$mat(1,1,-1;0,1,1;0,0,1)$], [$mat(1,0,-1;0,1,1;0,0,1)$], [$mat(1,1,-1;0,1,0;0,0,1)$], [$mat(1,0,-1;0,1,0;0,0,1)$])
]

#ezexam.question(label: n => [2018 数一 6、数二 8、数三 6])[
设 $A,B$ 为 $n$ 阶矩阵，记 $r(X)$ 为矩阵 $X$ 的秩，$(X quad Y)$ 表示分块矩阵，则（　）.
#choices([$r(A quad A B)=r(A)$], [$r(A quad B A)=r(A)$], [$r(A quad B)=max{r(A),r(B)}$], [$r(A quad B)=r(A^"T" B^"T")$])
]

#ezexam.question(label: n => [2018 数一 21、数二 23、数三 21])[
已知 $a$ 是常数，且矩阵 $A=mat(1,2,a;1,3,0;2,7,-a)$ 可经初等列变换化为矩阵 $B=mat(1,a,2;0,1,1;-1,1,1)$.

（Ⅰ）求 $a$；

（Ⅱ）求满足 $A P=B$ 的可逆矩阵 $P$.
]

#ezexam.question(label: n => [2019 数一 21、数二 23、数三 21])[
已知矩阵 $A=mat(-2,-2,1;2,x,-2;0,0,-2)$ 与 $B=mat(2,1,0;0,-1,0;0,0,y)$ 相似.

（1）求 $x,y$；

（2）求可逆矩阵 $P$ 使得 $P^(-1)A P=B$.
]

#ezexam.question(label: n => [2019 数三 12])[
以 $p_A,p_B$ 分别表示 $A,B$ 两种商品的价格，设商品 $A$ 的需求函数为 $Q_A=500-p_A^2-p_A p_B+2p_B^2$，则当 $p_A=10,p_B=20$ 时，商品 $A$ 的需求量对自身价格的弹性 $eta_(A A)$（$eta_(A A)>0$）为#fillin[].
]

#ezexam.question(label: n => [2021 数一 6])[
已知 $bold(alpha)_1=(1,0,1)^T$，$bold(alpha)_2=(1,2,1)^T$，$bold(alpha)_3=(3,1,2)^T$，记 $bold(beta)_1=bold(alpha)_1$，$bold(beta)_2=bold(alpha)_2-k bold(beta)_1$，$bold(beta)_3=bold(alpha)_3-l_1 bold(beta)_1-l_2 bold(beta)_2$. 若 $bold(beta)_1,bold(beta)_2,bold(beta)_3$ 两两正交，则 $l_1,l_2$ 依次为（　）.
#choices([$5/2,1/2$.],[$-5/2,1/2$.],[$5/2,-1/2$.],[$-5/2,-1/2$.])
]

#ezexam.question(label: n => [2021 数一 7])[
设 $A,B$ 为 $n$ 阶实矩阵，下列结论不成立的是（　）.
#choices([$r(mat(A,O;O,A^T))=2r(A)$.],[$r(mat(A,A B;O,A^T))=2r(A)$.],[$r(mat(A,B A;O,A A^T))=2r(A)$.],[$r(mat(A,O;B A,A^T))=2r(A)$.])
]

#ezexam.question(label: n => [2021 数二 10、数三 7])[
已知矩阵 $A=mat(1,0,-1;2,-1,1;-1,2,-5)$. 若下三角可逆矩阵 $P$ 和上三角可逆矩阵 $Q$，使得 $P A Q$ 为对角矩阵，则 $P,Q$ 可以分别取（　）.
#choices([$mat(1,0,0;0,1,0;0,0,1),mat(1,0,1;0,1,3;0,0,1)$.],[$mat(1,0,0;2,-1,0;-3,2,1),mat(1,0,0;0,1,0;0,0,1)$.],[$mat(1,0,0;2,-1,0;-3,2,1),mat(1,0,1;0,1,3;0,0,1)$.],[$mat(1,0,0;0,1,0;1,3,1),mat(1,2,-3;0,-1,2;0,0,1)$.])
]

#ezexam.question(label: n => [2022 数一 15])[
已知矩阵 $A$ 和 $E-A$ 可逆，其中 $E$ 为单位矩阵. 若矩阵 $B$ 满足 $(E-(E-A)^(-1))B=A$，则 $B-A=$#fillin[].
]

#ezexam.question(label: n => [2022 数二 16、数三 15])[
设 $A$ 为3阶矩阵，交换 $A$ 的第2行和第3行，再将第2列的−1倍加到第1列，得到矩阵 $mat(-2,1,-1;1,-1,0;-1,0,0)$，则 $A^(-1)$ 的迹 $op("tr")(A^(-1))=$#fillin[].
]

#ezexam.question(label: n => [2023 数一 5])[
已知 $n$ 阶矩阵 $A,B,C$ 满足 $A B C=O$，$E$ 为 $n$ 阶单位矩阵. 记矩阵 $mat(O,A;B C,E)$、$mat(A B,C;O,E)$、$mat(E,A B;A B,O)$ 的秩分别为 $r_1,r_2,r_3$，则（　）.
#choices([$r_1<=r_2<=r_3$.],[$r_1<=r_3<=r_2$.],[$r_3<=r_1<=r_2$.],[$r_2<=r_1<=r_3$.])
]

#ezexam.question(label: n => [2023 数一 15])[
已知向量 $bold(alpha)_1=(1,0,1,1)^T$，$bold(alpha)_2=(-1,-1,0,1)^T$，$bold(alpha)_3=(0,1,-1,1)^T$，$bold(beta)=(1,1,1,-1)^T$，$bold(gamma)=k_1 bold(alpha)_1+k_2 bold(alpha)_2+k_3 bold(alpha)_3$. 若 $bold(gamma)^T bold(alpha)_i=bold(beta)^T bold(alpha)_i$（$i=1,2,3$），则 $k_1^2+k_2^2+k_3^2=$#fillin[].
]

#ezexam.question(label: n => [2023 数三 5])[
设 $A,B$ 为 $n$ 阶可逆矩阵，$E$ 为 $n$ 阶单位矩阵，$M^*$ 为矩阵 $M$ 的伴随矩阵，则 $mat(A,E;O,B)^*=$（　）.
#choices([$mat(abs(A)B^*,-B^* A^*;O,abs(B)A^*)$.],[$mat(abs(B)A^*,-A^* B^*;O,abs(A)B^*)$.],[$mat(abs(B)A^*,-B^* A^*;O,abs(A)B^*)$.],[$mat(abs(A)B^*,-A^* B^*;O,abs(B)A^*)$.])
]

#ezexam.question(label: n => [2023 数二 22、数三 21])[
设矩阵 $A$ 满足：对任意 $x_1,x_2,x_3$ 均有 $A mat(x_1;x_2;x_3)=mat(x_1+x_2+x_3;2x_1-x_2+x_3;x_2-x_3)$.

（1）求 $A$；

（2）求可逆矩阵 $P$ 与对角矩阵 $Lambda$，使 $P^(-1)A P=Lambda$.
]

#ezexam.question(label: n => [2023 数二 8])[
设 $A,B$ 为 $n$ 阶可逆矩阵，$E$ 为 $n$ 阶单位矩阵，$M^*$ 为矩阵 $M$ 的伴随矩阵，则 $mat(A,E;O,B)^*=$（　）.
#choices([$mat(abs(A)B^*,-B^* A^*;O,abs(B)A^*)$.],[$mat(abs(A)B^*,-A^* B^*;O,abs(B)A^*)$.],[$mat(abs(B)A^*,-B^* A^*;O,abs(A)B^*)$.],[$mat(abs(B)A^*,-A^* B^*;O,abs(A)B^*)$.])
]

#ezexam.question(label: n => [2024 数一 5])[
在空间直角坐标系 $O-x y z$ 中，三张平面 $pi_i:a_i x+b_i y+c_i z=d_i$（$i=1,2,3$）的位置关系如图所示，记 $bold(alpha)_i=(a_i,b_i,c_i)$，$bold(beta)_i=(a_i,b_i,c_i,d_i)$. 若 $r(mat(delim:"[",bold(alpha)_1;bold(alpha)_2;bold(alpha)_3))=m$，$r(mat(delim:"[",bold(beta)_1;bold(beta)_2;bold(beta)_3))=n$，则（　）.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 line((0,0),(1,-0.6),(3.4,-0.6),(2.4,0),close:true)
 line((0,0),(1,-0.6),(3.2,0.6),(2.2,1.2),close:true)
 line((0,0),(1,-0.6),(2,1.6),(1,2.2),close:true)
 line((0,0),(2.4,0),stroke:(dash:"dashed"))
 content((2.45,-0.33),$pi_1$);content((2.45,0.7),$pi_2$);content((1.18,1.55),$pi_3$)
})
#choices([$m=1,n=2$],[$m=n=2$],[$m=2,n=3$],[$m=n=3$])
]

#ezexam.question(label: n => [2024 数一 7])[
设 $A$ 是秩为2的3阶矩阵，$bold(alpha)$ 是满足 $A bold(alpha)=bold(0)$ 的非零向量. 若对满足 $bold(beta)^"T" bold(alpha)=0$ 的3维列向量 $bold(beta)$，均有 $A bold(beta)=bold(beta)$，则（　）.
#choices([$A^3$ 的迹为2.],[$A^3$ 的迹为5.],[$A^3$ 的迹为8.],[$A^3$ 的迹为9.])
]

#ezexam.question(label: n => [2024 数一 15])[
设实矩阵 $A=mat(delim:"[",a+1,a;a,a)$. 若对任意实向量 $bold(alpha)=mat(delim:"[",x_1;x_2)$，$bold(beta)=mat(delim:"[",y_1;y_2)$，$(bold(alpha)^"T" A bold(beta))^2<=bold(alpha)^"T" A bold(alpha) dot bold(beta)^"T" A bold(beta)$ 都成立，则 $a$ 的取值范围是#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2024 数一 21])[
已知数列 $\{x_n\}$，$\{y_n\}$，$\{z_n\}$ 满足 $x_0=-1,y_0=0,z_0=2$，且
$ cases(x_n=-2x_(n-1)+2z_(n-1),y_n=-2y_(n-1)-2z_(n-1),z_n=-6x_(n-1)-3y_(n-1)+3z_(n-1))， $
记 $bold(alpha)_n=mat(delim:"[",x_n;y_n;z_n)$，写出满足 $bold(alpha)_n=A bold(alpha)_(n-1)$ 的矩阵 $A$，并求 $A^n$ 及 $x_n,y_n,z_n$（$n=1,2,dots$）.
]

#ezexam.question(label: n => [2024 数二 8、数三 6])[
设 $A$ 为3阶矩阵，$P=mat(1,0,0;0,1,0;1,0,1)$. 若 $P^"T" A P^2=mat(a+2c,0,c;0,b,0;2c,0,c)$，则 $A=$（　）.
#choices([$mat(c,0,0;0,a,0;0,0,b)$],[$mat(b,0,0;0,c,0;0,0,a)$],[$mat(a,0,0;0,b,0;0,0,c)$],[$mat(c,0,0;0,b,0;0,0,a)$])
]

#ezexam.question(label: n => [2024 数三 15])[
设 $A$ 为3阶矩阵，$A^*$ 为 $A$ 的伴随矩阵，$E$ 为3阶单位矩阵. 若 $r(2E-A)=1$，$r(E+A)=2$，则 $abs(A^*)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2024 数二 9])[
设 $A$ 为4阶矩阵，$A^*$ 为 $A$ 的伴随矩阵. 若 $A(A-A^*)=O$，且 $A!=A^*$，则 $r(A)$ 取值为（　）.
#choices([0或1.],[1或3.],[2或3.],[1或2.])
]

#ezexam.question(label: n => [2025 数一 7])[
设 $n$ 阶矩阵 $A,B,C$ 满足 $r(A)+r(B)+r(C)=r(A B C)+2n$，给出下列四个结论：

① $r(A B C)+n=r(A B)+r(C)$；② $r(A B)+n=r(A)+r(B)$；

③ $r(A)=r(B)=r(C)=n$；④ $r(A B)=r(B C)=n$. 其中正确结论的序号是（　）.
#choices([①②.],[①③.],[②④.],[③④.])
]

#ezexam.question(label: n => [2025 数三 5])[
已知 $A$ 是 $m times n$ 矩阵，$bold(beta)$ 是 $m$ 维非零列向量，若 $A$ 有 $k$ 阶非零子式，则（　）.
#choices([当 $k=m$ 时，$A bold(x)=bold(beta)$ 有解.],[当 $k=m$ 时，$A bold(x)=bold(beta)$ 无解.],[当 $k<m$ 时，$A bold(x)=bold(beta)$ 有解.],[当 $k<m$ 时，$A bold(x)=bold(beta)$ 无解.])
]

#ezexam.question(label: n => [2025 数二 9])[
下列矩阵中，可以经过若干初等行变换得到矩阵 $mat(1,1,0,1;0,0,1,2;0,0,0,0)$ 的是（　）.
#choices([$mat(1,1,0,1;1,2,1,3;2,3,1,4)$],[$mat(1,1,0,1;1,1,2,5;1,1,1,3)$],[$mat(1,0,0,1;0,1,0,3;0,1,0,0)$],[$mat(1,1,2,3;1,1,2,3;2,3,4,6)$])
]

#ezexam.question(label: n => [2025 数二 10])[
设3阶矩阵 $A,B$ 满足 $r(A B)=r(B A)+1$，则（　）.
#choices([方程组 $(A+B)bold(x)=bold(0)$ 只有零解.],[方程组 $A bold(x)=bold(0)$ 与方程组 $B bold(x)=bold(0)$ 均只有零解.],[方程组 $A bold(x)=bold(0)$ 与方程组 $B bold(x)=bold(0)$ 没有公共非零解.],[方程组 $A B A bold(x)=bold(0)$ 与方程组 $B A B bold(x)=bold(0)$ 有公共非零解.])
]

#ezexam.question(label: n => [2026 数一 5、数二 8])[
单位矩阵经过若干次互换两行得到的矩阵称为置换矩阵. 设 $A$ 为 $n$ 阶置换矩阵，$A^*$ 为 $A$ 的伴随矩阵，则（　）.
#choices([$A^*$ 为置换矩阵.],[$A^(-1)$ 为置换矩阵.],[$A^(-1)=A^*$.],[$A^(-1)=-A^*$. ])
]

#ezexam.question(label: n => [2026 数二 9、数三 5])[
设矩阵 $A=mat(1,0,1;0,0,1;1,1,3;1,1,1)$，$C=mat(2,0;1,1;1,1;a,b)$. 若存在矩阵 $B$ 满足 $A B=C$，则（　）.
#choices([$a=-1,b=-1$.],[$a=2,b=2$.],[$a=-1,b=2$.],[$a=2,b=-1$.])
]

#ezexam.question(label: n => [2026 数三 6])[
设 $A$ 为3阶非零矩阵，$A^*$ 为 $A$ 的伴随矩阵. 若 $A^*=-2A$，则 $A^2=$（　）.
#choices([$mat(-4,0,0;0,-4,0;0,0,-4)$],[$mat(-4,0,0;0,-4,0;0,0,4)$],[$mat(-4,0,0;0,4,0;0,0,4)$],[$mat(4,0,0;0,4,0;0,0,4)$])
]
