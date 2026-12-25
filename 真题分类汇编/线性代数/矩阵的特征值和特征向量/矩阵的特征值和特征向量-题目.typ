#import "../../template.typ": collection
#show: collection.with(title: "矩阵的特征值和特征向量分类汇编", subject: "矩阵的特征值和特征向量")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：矩阵的特征值和特征向量

#ezexam.question(label: n => [1987 数三 十三])[
求方阵 $mat(-3,-1,2;0,-1,4;-1,0,1)$ 的实特征值与对应的特征向量.
]

#ezexam.question(label: n => [1987 数四 十三])[
求矩阵 $A=mat(-3,-1,2;0,-1,4;-1,0,4)$ 的实特征值与对应的特征向量.
]

#ezexam.question(label: n => [1989 数一 8])[
假设 $lambda$ 为 $n$ 阶可逆矩阵 $A$ 的一个特征值，证明：

（1）$1/lambda$ 为 $A^(-1)$ 的特征值；

（2）$abs(A)/lambda$ 为 $A$ 的伴随矩阵 $A^*$ 的特征值.
]

#ezexam.question(label: n => [1989 数三 9、数四 8])[
设 $A=mat(-1,2,2;2,-1,-2;2,-2,-1)$.

（1）试求矩阵 $A$ 的特征值；（2分）

（2）利用（1）小题的结果，求矩阵 $E+A^(-1)$ 的特征值，其中 $E$ 是三阶单位矩阵.（3分）
]

#ezexam.question(label: n => [1990 数三 8])[
设 $A$ 为 $n$ 阶矩阵，$lambda_1$ 和 $lambda_2$ 是 $A$ 的两个不同的特征值，$x_1,x_2$ 是分别属于 $lambda_1$ 和 $lambda_2$ 的特征向量. 试证明 $x_1+x_2$ 不是 $A$ 的特征向量.
]

#ezexam.question(label: n => [1990 数四 7])[
设方阵 $A$ 满足条件 $A^T A=E$，其中 $A^T$ 是 $A$ 的转置矩阵，$E$ 为单位阵. 试证明 $A$ 的实特征向量所对应的特征值的绝对值等于1.
]

#ezexam.question(label: n => [1991 数五 12])[
已知向量 $alpha=(1,k,1)^T$ 是矩阵 $A=mat(2,1,1;1,2,1;1,1,2)$ 的逆矩阵 $A^(-1)$ 的特征向量，试求常数 $k$ 的值.
]

#ezexam.question(label: n => [1992 数一 9])[
设3阶矩阵 $A$ 的特征值为 $lambda_1=1,lambda_2=2,lambda_3=3$，对应的特征向量依次为 $xi_1=mat(1;1;1),xi_2=mat(1;2;4),xi_3=mat(1;3;9)$，又向量 $beta=mat(1;2;3)$.

（1）将 $beta$ 用 $xi_1,xi_2,xi_3$ 线性表出.

（2）求 $A^n beta$（$n$ 为自然数）.
]

#ezexam.question(label: n => [1992 数四 1（4）])[
矩阵 $A=mat(1,1,1,1;1,1,1,1;1,1,1,1;1,1,1,1)$ 的非零特征值是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1993 数五 2（4）])[
设 $lambda=2$ 是非奇异矩阵 $A$ 的一个特征值，则矩阵 $(1/3 A^2)^(-1)$ 有一特征值等于（　）.
#choices[$4/3$][$3/4$][$1/2$][$1/4$]
]

#ezexam.question(label: n => [1993 数四 2（3）])[
$n$ 阶方阵 $A$ 具有 $n$ 个不同的特征值是 $A$ 与对角阵相似的（　）.
#choices[充分必要条件][充分而非必要条件][必要而非充分条件][既非充分也非必要条件]
]

#ezexam.question(label: n => [1994 数二 8（1）])[
设 $A$ 是 $n$ 阶方阵，$2,4,dots,2n$ 是 $A$ 的 $n$ 个特征值，$I$ 是 $n$ 阶单位阵，计算行列式 $det(A-3I)$ 的值.
]

#ezexam.question(label: n => [1994 数四 10、数五 10])[
设 $A=mat(0,0,1;x,1,y;1,0,0)$ 有三个线性无关的特征向量，求 $x$ 和 $y$ 应满足的条件.
]

#ezexam.question(label: n => [1995 数一 8、数二 8（2）])[
设三阶实对称矩阵 $A$ 的特征值为 $lambda_1=-1$、$lambda_2=lambda_3=1$，对应于 $lambda_1$ 的特征向量为 $xi_1=(0,1,1)^T$，求 $A$.
]

#ezexam.question(label: n => [1996 数五 10])[
设有4阶矩阵 $A$ 满足条件 $det(sqrt(2)I+A)=0$、$A A^T=2I$、$det A<0$，其中 $I$ 是4阶单位阵. 求方阵 $A$ 的伴随矩阵 $A^*$ 的一个特征值.
]

#ezexam.question(label: n => [1996 数四 9])[
设矩阵 $A=mat(0,1,0,0;1,0,0,0;0,0,y,1;0,0,1,2)$.

（1）已知 $A$ 的一个特征值为3，求 $y$；

（2）求矩阵 $P$，使 $(A P)^T(A P)$ 为对角矩阵.
]

#ezexam.question(label: n => [1997 数一 7（2）])[
已知 $xi=(1,1,-1)^T$ 是矩阵 $A=mat(2,-1,2;5,a,3;-1,b,-2)$ 的一个特征向量.

（i）试确定参数 $a,b$ 及特征向量 $xi$ 所对应的特征值；

（ii）问 $A$ 能否相似于对角阵？说明理由.
]

#ezexam.question(label: n => [1997 数三 10])[
设三阶实对称矩阵 $A$ 的特征值是1、2、3；矩阵 $A$ 属于特征值1、2的特征向量分别是 $alpha_1=(-1,-1,1)^T$、$alpha_2=(1,-2,-1)^T$.

（1）求 $A$ 属于特征值3的特征向量；

（2）求矩阵 $A$.
]

#ezexam.question(label: n => [1998 数一 1（4）])[
设 $A$ 为 $n$ 阶矩阵，$|A|!=0$，$A^*$ 为 $A$ 的伴随矩阵，$E$ 为 $n$ 阶单位矩阵. 若 $A$ 有特征值 $lambda$，则 $(A^*)^2+E$ 必有特征值#fillin(len: 4em)[].
]

#ezexam.question(label: n => [1998 数三 9、数四 9])[
设向量 $bold(alpha)=(a_1,a_2,dots,a_n)^"T"$，$bold(beta)=(b_1,b_2,dots,b_n)^"T"$ 都是非零向量，且满足条件 $bold(alpha)^"T" bold(beta)=0$. 记 $n$ 阶矩阵 $A=bold(alpha)bold(beta)^"T"$. 求：

（1）$A^2$；

（2）矩阵 $A$ 的特征值和特征向量.
]

#ezexam.question(label: n => [1999 数一 1（4）])[
设 $n$ 阶矩阵 $A$ 的元素全为1，则 $A$ 的 $n$ 个特征值是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1999 数一 10])[
设矩阵 $A=mat(a,-1,c;5,b,3;1-c,0,-a)$，其行列式 $|A|=-1$，又 $A$ 的伴随矩阵 $A^*$ 有一个特征值 $lambda_0$，属于 $lambda_0$ 的一个特征向量为 $bold(alpha)=(-1,-1,1)^"T"$，求 $a,b,c$ 和 $lambda_0$ 的值.
]

#ezexam.question(label: n => [1999 数三 2（4）、数四 2（4）])[
设 $A,B$ 为 $n$ 阶矩阵，且 $A$ 与 $B$ 相似，$E$ 为 $n$ 阶单位矩阵，则（　）.
#choices[$lambda E-A=lambda E-B$.][$A$ 与 $B$ 有相同的特征值和特征向量.][$A$ 与 $B$ 都相似于一个对角矩阵.][对任意常数 $t$，$t E-A$ 与 $t E-B$ 相似.]
]

#ezexam.question(label: n => [1999 数三 9])[
设矩阵 $A=mat(a,-1,c;5,b,3;1-c,0,-a)$，且 $|A|=-1$. 又设 $A$ 的伴随矩阵 $A^*$ 有特征值 $lambda_0$，属于 $lambda_0$ 的特征向量为 $alpha=(-1,-1,1)^T$，求 $a,b,c$ 及 $lambda_0$ 的值.
]

#ezexam.question(label: n => [2000 数一 11])[
某试验性生产线每年一月份进行熟练工与非熟练工的人数统计，然后将 $frac(1,6)$ 熟练工支援其他生产部门，其缺额由招收新的非熟练工补齐. 新、老非熟练工经过培训及实践至年终考核有 $frac(2,5)$ 成为熟练工. 设第 $n$ 年一月份统计时熟练工和非熟练工所占百分比分别为 $x_n$ 和 $y_n$，记成向量 $mat(x_n;y_n)$.

（1）求 $mat(x_(n+1);y_(n+1))$ 与 $mat(x_n;y_n)$ 的关系式并写成矩阵形式：$mat(x_(n+1);y_(n+1))=A mat(x_n;y_n)$；

（2）验证 $eta_1=mat(4;1),eta_2=mat(-1;1)$ 是 $A$ 的两个线性无关的特征向量，并求出相应的特征值；

（3）当 $mat(x_1;y_1)=mat(frac(1,2);frac(1,2))$ 时，求 $mat(x_(n+1);y_(n+1))$.
]

#ezexam.question(label: n => [2000 数三 1（3）])[
若四阶矩阵 $A$ 与 $B$ 相似，矩阵 $A$ 的特征值为 $frac(1,2),frac(1,3),frac(1,4),frac(1,5)$，则行列式 $|B^(-1)-E|=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2002 数一 10])[
设 $A,B$ 为同阶方阵，

（1）如果 $A,B$ 相似，试证 $A,B$ 的特征多项式相等.

（2）举一个二阶方阵的例子说明（1）的逆命题不成立.

（3）当 $A,B$ 均为实对称矩阵时，试证（1）的逆命题成立.
]

#ezexam.question(label: n => [2002 数三 2（4）])[
设 $A$ 是 $n$ 阶实对称矩阵，$P$ 是 $n$ 阶可逆矩阵. 已知 $n$ 维列向量 $alpha$ 是 $A$ 的属于特征值 $lambda$ 的特征向量，则矩阵 $(P^(-1)A P)^T$ 属于特征值 $lambda$ 的特征向量是（　）.
#choices[$P^(-1)alpha$.][$P^T alpha$.][$P alpha$.][$(P^(-1))^T alpha$.]
]

#ezexam.question(label: n => [2002 数二 1（5）])[
矩阵 $mat(0,-2,-2;2,2,-2;-2,-2,2)$ 的非零特征值为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2003 数一 9])[
设矩阵 $A=mat(3,2,2;2,3,2;2,2,3),P=mat(0,1,0;1,0,1;0,0,1),B=P^(-1)A^* P$，求 $B+2E$ 的特征值与特征向量，其中 $A^*$ 为 $A$ 的伴随矩阵，$E$ 为3阶单位矩阵.
]

#ezexam.question(label: n => [2003 数二 11])[
若矩阵 $A=mat(2,2,0;8,2,a;0,0,6)$ 相似于对角矩阵 $Lambda$，试确定常数 $a$ 的值；并求可逆矩阵 $P$ 使 $P^(-1) A P=Lambda$.
]

#ezexam.question(label: n => [2003 数四 2（4）])[
设矩阵 $B=mat(0,0,1;0,1,0;1,0,0)$，已知矩阵 $A$ 相似于 $B$，则 $op("秩")(A-2E)$ 与 $op("秩")(A-E)$ 之和等于（　）.
#choices[2.][3.][4.][5.]
]

#ezexam.question(label: n => [2003 数四 10])[
设矩阵 $A=mat(2,1,1;1,2,1;1,1,a)$ 可逆，向量 $alpha=mat(1;b;1)$ 是矩阵 $A^*$ 的一个特征向量，$lambda$ 是 $alpha$ 对应的特征值，其中 $A^*$ 是矩阵 $A$ 的伴随矩阵. 试求 $a,b$ 和 $lambda$ 的值.
]

#ezexam.question(label: n => [2004 数一 21、数二 23])[
设矩阵 $A=mat(1,2,-3;-1,4,-3;1,a,5)$ 的特征方程有一个二重根，求 $a$ 的值，并讨论 $A$ 是否可相似对角化.
]

#ezexam.question(label: n => [2004 数三 21])[
设 $n$ 阶矩阵
$ A=mat(1,b,dots,b;b,1,dots,b;dots.v,dots.v,,dots.v;b,b,dots,1). $
（Ⅰ）求 $A$ 的特征值和特征向量；

（Ⅱ）求可逆矩阵 $P$，使得 $P^(-1)A P$ 为对角矩阵.
]

#ezexam.question(label: n => [2004 数四 21])[
设三阶实对称矩阵 $A$ 的秩为2，$lambda_1=lambda_2=6$ 是 $A$ 的二重特征值. 若 $alpha_1=(1,1,0)^"T",alpha_2=(2,1,1)^"T",alpha_3=(-1,2,-3)^"T"$ 都是 $A$ 的属于特征值6的特征向量.

（Ⅰ）求 $A$ 的另一特征值和对应的特征向量；

（Ⅱ）求矩阵 $A$.
]

#ezexam.question(label: n => [2005 数一 11、数二 13])[
设 $lambda_1,lambda_2$ 是矩阵 $A$ 的两个不同的特征值，对应的特征向量分别为 $alpha_1,alpha_2$，则 $alpha_1,A(alpha_1+alpha_2)$ 线性无关的充分必要条件是
#choices([$lambda_1!=0$.],[$lambda_2!=0$.],[$lambda_1=0$.],[$lambda_2=0$.])
]

#ezexam.question(label: n => [2005 数三 13])[
设 $lambda_1,lambda_2$ 是矩阵 $A$ 的两个不同的特征值，对应的特征向量分别为 $alpha_1,alpha_2$，则 $alpha_1,A(alpha_1+alpha_2)$ 线性无关的充分必要条件是
#choices([$lambda_1=0$.],[$lambda_2=0$.],[$lambda_1!=0$.],[$lambda_2!=0$.])
]

#ezexam.question(label: n => [2005 数四 21])[
设 $A$ 为三阶矩阵，$alpha_1,alpha_2,alpha_3$ 是线性无关的三维列向量，且满足
$ A alpha_1=alpha_1+alpha_2+alpha_3,A alpha_2=2alpha_2+alpha_3,A alpha_3=2alpha_2+3alpha_3. $
（Ⅰ）求矩阵 $B$，使得 $A(alpha_1,alpha_2,alpha_3)=(alpha_1,alpha_2,alpha_3)B$；

（Ⅱ）求矩阵 $A$ 的特征值；

（Ⅲ）求可逆矩阵 $P$，使得 $P^(-1)A P$ 为对角矩阵.
]

#ezexam.question(label: n => [2006 数一 21、数二 23])[
设三阶实对称矩阵 $A$ 的各行元素之和均为3，向量 $alpha_1=(-1,2,-1)^T,alpha_2=(0,-1,1)^T$ 是线性方程组 $A x=bold(0)$ 的两个解.

（Ⅰ）求 $A$ 的特征值与特征向量；

（Ⅱ）求正交矩阵 $Q$ 和对角矩阵 $Lambda$，使得 $Q^T A Q=Lambda$.
]

#ezexam.question(label: n => [2006 数三 21、数四 21])[
设三阶实对称矩阵 $A$ 的各行元素之和均为3，向量 $alpha_1=(-1,2,-1)^T,alpha_2=(0,-1,1)^T$ 是线性方程组 $A x=bold(0)$ 的两个解.

（Ⅰ）求 $A$ 的特征值与特征向量；

（Ⅱ）求正交矩阵 $Q$ 和对角矩阵 $Lambda$，使得 $Q^T A Q=Lambda$；

（Ⅲ）求 $A$ 及 $(A-3/2 E)^6$，其中 $E$ 为三阶单位矩阵.
]

#ezexam.question(label: n => [2007 数一 22、数二 24、数三 22、数四 22])[
设3阶实对称矩阵 $A$ 的特征值 $lambda_1=1,lambda_2=2,lambda_3=-2$，且 $alpha_1=(1,-1,1)^T$ 是 $A$ 的属于 $lambda_1$ 的一个特征向量. 记 $B=A^5-4A^3+E$，其中 $E$ 为3阶单位矩阵.

（Ⅰ）验证 $alpha_1$ 是矩阵 $B$ 的特征向量，并求 $B$ 的全部特征值与特征向量；

（Ⅱ）求矩阵 $B$.
]

#ezexam.question(label: n => [2008 数一 13])[
设 $A$ 为2阶矩阵，$alpha_1,alpha_2$ 为线性无关的2维列向量，$A alpha_1=0$，$A alpha_2=2alpha_1+alpha_2$，则 $A$ 的非零特征值为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2008 数三 13])[
设3阶矩阵 $A$ 的特征值为 $1,2,2$，$E$ 为3阶单位矩阵，则 $abs(4A^(-1)-E)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2008 数二 23、数三 21、数四 21])[
设 $A$ 为3阶矩阵，$alpha_1,alpha_2$ 为 $A$ 的分别属于特征值 $-1,1$ 的特征向量，向量 $alpha_3$ 满足 $A alpha_3=alpha_2+alpha_3$.

（Ⅰ）证明 $alpha_1,alpha_2,alpha_3$ 线性无关；

（Ⅱ）令 $P=(alpha_1,alpha_2,alpha_3)$，求 $P^(-1)A P$.
]

#ezexam.question(label: n => [2008 数二 14])[
设3阶矩阵 $A$ 的特征值为 $2,3,lambda$. 若行列式 $abs(2A)=-48$，则 $lambda=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2008 数四 13])[
设3阶矩阵 $A$ 的特征值互不相同. 若行列式 $abs(A)=0$，则 $A$ 的秩为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2009 数一 13])[
若3维列向量 $alpha,beta$ 满足 $alpha^T beta=2$，其中 $alpha^T$ 为 $alpha$ 的转置，则矩阵 $beta alpha^T$ 的非零特征值为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2009 数三 13])[
设 $alpha=(1,1,1)^T,beta=(1,0,k)^T$. 若矩阵 $alpha beta^T$ 相似于 $mat(3,0,0;0,0,0;0,0,0)$，则 $k=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2009 数二 14])[
设 $alpha,beta$ 为3维列向量，$beta^T$ 为 $beta$ 的转置. 若矩阵 $alpha beta^T$ 相似于 $mat(2,0,0;0,0,0;0,0,0)$，则 $beta^T alpha=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2010 数一 6、数二 8、数三 6])[
设 $A$ 为4阶实对称矩阵，且 $A^2+A=O$. 若 $A$ 的秩为3，则 $A$ 相似于
#choices([$mat(1,0,0,0;0,1,0,0;0,0,1,0;0,0,0,0)$.],[$mat(1,0,0,0;0,1,0,0;0,0,-1,0;0,0,0,0)$.],[$mat(1,0,0,0;0,-1,0,0;0,0,-1,0;0,0,0,0)$.],[$mat(-1,0,0,0;0,-1,0,0;0,0,-1,0;0,0,0,0)$.])
]

#ezexam.question(label: n => [2011 数一 21、数二 23、数三 21])[
设 $A$ 为3阶实对称矩阵，$A$ 的秩为2，且
$ A mat(1,1;0,0;-1,1)=mat(-1,1;0,0;1,1). $
（Ⅰ）求 $A$ 的所有特征值与特征向量；
（Ⅱ）求矩阵 $A$.
]

#ezexam.question(label: n => [2015 数一 21、数二 23、数三 21])[
设矩阵 $A=mat(0,2,-3;-1,3,-3;1,-2,a)$ 相似于矩阵 $B=mat(1,-2,0;0,b,0;0,3,1)$.

（Ⅰ）求 $a,b$ 的值；

（Ⅱ）求可逆矩阵 $P$，使 $P^(-1)A P$ 为对角矩阵.
]

#ezexam.question(label: n => [2015 数二 14、数三 13])[
设 3 阶矩阵 $A$ 的特征值为 $2,-2,1$，$B=A^2-A+E$，其中 $E$ 为 3 阶单位矩阵，则行列式 $abs(B)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2017 数一 20、数二 22、数三 20])[
设3阶矩阵 $A=(alpha_1,alpha_2,alpha_3)$ 有3个不同的特征值，且 $alpha_3=alpha_1+2alpha_2$.

（Ⅰ）证明 $r(A)=2$；

（Ⅱ）若 $beta=alpha_1+alpha_2+alpha_3$，求方程组 $A x=beta$ 的通解.
]

#ezexam.question(label: n => [2017 数二 14])[
设矩阵 $A=mat(4,1,-2;1,2,a;3,1,-1)$ 的一个特征向量为 $mat(1;1;2)$，则 $a=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2018 数一 13])[
设 2 阶矩阵 $A$ 有两个不同特征值，$alpha_1,alpha_2$ 是 $A$ 的线性无关的特征向量，且满足 $A^2(alpha_1+alpha_2)=alpha_1+alpha_2$，则 $|A|=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2018 数二 14])[
设 $A$ 为 3 阶矩阵，$alpha_1,alpha_2,alpha_3$ 为线性无关的向量组. 若 $A alpha_1=2alpha_1+alpha_2+alpha_3$，$A alpha_2=alpha_2+2alpha_3$，$A alpha_3=-alpha_2+alpha_3$，则 $A$ 的实特征值为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2020 数一 21、数二 23、数三 21])[
设 $A$ 为2阶矩阵，$P=(bold(alpha),A bold(alpha))$，其中 $bold(alpha)$ 是非零向量且不是 $A$ 的特征向量.

（1）证明 $P$ 为可逆矩阵；

（2）若 $A^2 bold(alpha)+A bold(alpha)-6bold(alpha)=bold(0)$，求 $P^(-1)A P$，并判断 $A$ 是否相似于对角矩阵.
]

#ezexam.question(label: n => [2020 数二 8、数三 6])[
设 $A$ 为3阶矩阵，$bold(alpha)_1,bold(alpha)_2$ 为 $A$ 的属于特征值1的线性无关的特征向量，$bold(alpha)_3$ 为 $A$ 的属于特征值−1的特征向量，则满足 $P^(-1)A P=op("diag")(1,-1,1)$ 的可逆矩阵 $P$ 可为（　）.
#choices([$(bold(alpha)_1+bold(alpha)_3,bold(alpha)_2,-bold(alpha)_3)$.],[$(bold(alpha)_1+bold(alpha)_2,bold(alpha)_2,-bold(alpha)_3)$.],[$(bold(alpha)_1+bold(alpha)_3,-bold(alpha)_3,bold(alpha)_2)$.],[$(bold(alpha)_1+bold(alpha)_2,-bold(alpha)_3,bold(alpha)_2)$.])
]

#ezexam.question(label: n => [2021 数二 22、数三 21])[
设矩阵 $A=mat(2,1,0;1,2,0;1,a,b)$ 仅有两个不同的特征值. 若 $A$ 相似于对角矩阵，求 $a,b$ 的值，并求可逆矩阵 $P$，使 $P^(-1)A P$ 为对角矩阵.
]

#ezexam.question(label: n => [2022 数一 5])[
下述四个条件中，3阶矩阵 $A$ 可对角化的一个充分但不必要条件是（　）.
#choices([$A$ 有3个互不相等的特征值.],[$A$ 有3个线性无关的特征向量.],[$A$ 有3个两两线性无关的特征向量.],[$A$ 的属于不同特征值的特征向量正交.])
]

#ezexam.question(label: n => [2022 数二 8、数三 5])[
设 $A$ 为3阶矩阵，$Lambda=op("diag")(1,-1,0)$，则 $A$ 的特征值为1、−1、0的充分必要条件是（　）.
#choices([存在可逆矩阵 $P,Q$，使得 $A=P Lambda Q$.],[存在可逆矩阵 $P$，使得 $A=P Lambda P^(-1)$.],[存在正交矩阵 $Q$，使得 $A=Q Lambda Q^(-1)$.],[存在可逆矩阵 $P$，使得 $A=P Lambda P^T$.])
]

#ezexam.question(label: n => [2023 数一 6])[
下列矩阵中不能相似于对角矩阵的是（　）.
#choices([$mat(1,1,a;0,2,2;0,0,3)$.],[$mat(1,1,a;1,2,0;a,0,3)$.],[$mat(1,1,a;0,2,0;0,0,2)$.],[$mat(1,1,a;0,2,2;0,0,2)$.])
]

#ezexam.question(label: n => [2024 数二 10])[
设 $A,B$ 为2阶矩阵，且 $A B=B A$，则“$A$ 有两个不相等的特征值”是“$B$ 可对角化”的（　）.
#choices([充分必要条件.],[充分不必要条件.],[必要不充分条件.],[既不充分也不必要条件.])
]

#ezexam.question(label: n => [2025 数一 21])[
设矩阵 $A=mat(delim:"[",0,-1,-2;-1,0,2;-1,-1,a)$. 已知1是 $A$ 的特征多项式的重根.

（1）求 $a$ 的值；

（2）求所有满足 $A bold(alpha)=bold(alpha)+bold(beta)$，$A^2 bold(alpha)=bold(alpha)+2bold(beta)$ 的非零列向量 $bold(alpha),bold(beta)$.
]

#ezexam.question(label: n => [2025 数三 6])[
设 $A$ 为3阶矩阵，则“$A^3-A^2$ 可对角化”是“$A$ 可对角化”的（　）.
#choices([充分但不必要条件.],[必要但不充分条件.],[充分必要条件.],[既不充分也不必要条件.])
]

#ezexam.question(label: n => [2025 数二 8])[
设矩阵 $mat(1,2,0;2,a,0;0,0,b)$ 有一个正特征值和两个负特征值，则（　）.
#choices([$a>4,b>0$],[$a<4,b>0$],[$a>4,b<0$],[$a<4,b<0$])
]

#ezexam.question(label: n => [2026 数一 15])[
设矩阵 $A=mat(1,0,0;2,a,2;0,2,a)$，$B=mat(a,-1,-1;-1,2,1;-1,-1,a)$，记 $m(X)$ 为3阶矩阵 $X$ 的实特征值中的最大值. 若 $m(A)<m(B)$，则 $a$ 的取值范围是#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2026 数二 10、数三 7])[
设3阶矩阵 $A,B$ 满足 $A B+B A=A^2+B^2$，且 $A!=B$，则下列结论错误的是（　）.
#choices([$(A-B)^3=O$.],[$A-B$ 只有零特征值.],[$A,B$ 不能都是对角矩阵.],[$A-B$ 只有一个线性无关的特征向量.])
]
