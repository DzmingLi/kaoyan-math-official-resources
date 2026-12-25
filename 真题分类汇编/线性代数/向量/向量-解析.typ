#import "../../template.typ": collection
#show: collection.with(title: "向量分类汇编", subject: "向量")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：向量

#ezexam.question(label: n => [1987 数一 1（5）])[
已知三维向量空间的基底为 $alpha_1=(1,1,0), alpha_2=(1,0,1), alpha_3=(0,1,1)$，则向量 $beta=(2,0,0)$ 在此基底下的坐标是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
本题考查向量在给定基底下的坐标的概念. 令 $x_1 alpha_1+x_2 alpha_2+x_3 alpha_3=beta$. 按向量的分量写出即有
$ cases(x_1+x_2=2,x_1+x_3=0,x_2+x_3=0). $
解出 $x_1=1,x_2=1,x_3=-1$，向量 $beta$ 的坐标是 $(1,1,-1)$. 注：由于基底是线性无关的，因而表示法唯一，即向量的坐标是唯一的.
]
]

#ezexam.question(label: n => [1987 数三 2（4）、数四 2（4）])[
设 $n$ 阶方阵 $A$ 的秩 $r<n$，则在 $A$ 的 $n$ 个行向量中（　）.
#choices([必有 $r$ 个行向量线性无关.],[任意 $r$ 个行向量均可构成极大无关组.],[任意 $r$ 个行向量均线性无关.],[任一个行向量均可由其他 $r$ 个行向量线性表示.])
#ezexam.solution(show-number: false)[
由定义知，秩 $r(A)=r$，则 $A$ 的 $n$ 个行向量组的秩也为 $r$，即行向量组的极大无关组所含向量的个数为 $r$，从而必存在 $r$ 个线性无关的行向量，所以应选 A. 注　本题考查了矩阵秩和向量组秩的关系及向量组的相关性与向量组秩的关系. 矩阵的秩等于矩阵的行（列）向量组的秩.
]
]

#ezexam.question(label: n => [1988 数一 2（5）])[
$n$ 维向量 $alpha_1,alpha_2,dots,alpha_s (3<=s<=n)$ 线性无关的充要条件是：（　）.
#choices([存在一组不全为零的数 $k_1,k_2,dots,k_s$，使 $k_1 alpha_1+k_2 alpha_2+dots+k_s alpha_s!=0$.],[$alpha_1,alpha_2,dots,alpha_s$ 中任意两个向量均线性无关.],[$alpha_1,alpha_2,dots,alpha_s$ 中存在一个向量不能用其余向量线性表示.],[$alpha_1,alpha_2,dots,alpha_s$ 中任意一个向量都不能用其余向量线性表示.])
#ezexam.solution(show-number: false)[
向量组线性无关是要求任一组 $k_1,k_2,...,k_s$ 不全为 0，必有 $k_1 alpha_1+k_2 alpha_2+...+k_s alpha_s!=0$. 而 A 的题设是存在一组，因此 A 不正确. 任意 $s-1$ 个向量线性无关并不能说明 $s$ 个向量仍线性无关. 例如 $alpha_1=(1,0,0)^T,alpha_2=(0,0,1)^T,alpha_3=(1,0,1)^T$，易知任两个向量均线性无关，但 $alpha_3$ 可由 $alpha_1,alpha_2$ 线性表出，可见 B 不正确. 当某一个向量不能用其余向量线性表出时，并不能说明这个向量组线性无关，因为还可能有另一个向量可以由其余向量线性表出，而使向量组线性相关. 例如 $alpha_1=(1,0,0)^T,alpha_2=(0,0,1)^T,alpha_3=(0,0,2)^T$，虽然 $alpha_1$ 不能由 $alpha_2,alpha_3$ 线性表出，但是 $alpha_2$ 可以由 $alpha_1,alpha_3$ 线性表出，仍有 $alpha_1,alpha_2,alpha_3$ 线性相关，可见 C 也不正确. 故应选 D. 注：本题 A、B、C 选项均是 $alpha_1,alpha_2,...,alpha_s$ 线性无关的必要条件，而非充分条件.
]
]

#ezexam.question(label: n => [1988 数三 12、数四 11])[
设向量组 $alpha_1,alpha_2,dots,alpha_s (s>=2)$ 线性无关，且 $beta_1=alpha_1+alpha_2,beta_2=alpha_2+alpha_3,dots,beta_(s-1)=alpha_(s-1)+alpha_s,beta_s=alpha_s+alpha_1$，讨论向量组 $beta_1,beta_2,dots,beta_s$ 的线性相关性.
#ezexam.solution(show-number: false)[
设 $k_1 beta_1+k_2 beta_2+...+k_s beta_s=0$，即
$ k_1(alpha_1+alpha_2)+k_2(alpha_2+alpha_3)+...+k_s(alpha_s+alpha_1)=0, $
也即 $(k_1+k_s)alpha_1+(k_1+k_2)alpha_2+...+(k_(s-1)+k_s)alpha_s=0$. 由题设 $alpha_1,alpha_2,...,alpha_s$ 线性无关，可知必有
$ cases(k_1+k_s=0,k_1+k_2=0,dots,k_(s-1)+k_s=0). $
其系数行列式为
$ D=mat(delim:"|",1,0,0,dots,0,1;1,1,0,dots,0,0;0,1,1,dots,0,0;dots.v,dots.v,dots.v,dots,dots.v,dots.v;0,0,0,dots,1,1)=1+(-1)^(1+s). $
当 $s$ 为奇数时，$D=2!=0$，即 $k_1,k_2,...,k_s$ 必全为零，所以向量组 $beta_1,beta_2,...,beta_s$ 线性无关；当 $s$ 为偶数时，$D=0$，即存在不全为零的 $k_1,k_2,...,k_s$，所以向量组 $beta_1,beta_2,...,beta_s$ 线性相关. 注：对向量组相关性的证明，最基本的方法就是定义.
]
]

#ezexam.question(label: n => [1989 数三 8])[
设 $alpha_1=(1,1,1),alpha_2=(1,2,3),alpha_3=(1,3,t)$.

（1）问当 $t$ 为何值时，向量组 $alpha_1,alpha_2,alpha_3$ 线性无关？（3分）

（2）问当 $t$ 为何值时，向量组 $alpha_1,alpha_2,alpha_3$ 线性相关？（1分）

（3）当向量组 $alpha_1,alpha_2,alpha_3$ 线性相关时，将 $alpha_3$ 表示为 $alpha_1$ 和 $alpha_2$ 的线性组合.（2分）
#ezexam.solution(show-number: false)[
由 $lambda_1 alpha_1+lambda_2 alpha_2+lambda_3 alpha_3=0$，得
$ cases(lambda_1+lambda_2+lambda_3=0,lambda_1+2lambda_2+3lambda_3=0,lambda_1+3lambda_2+t lambda_3=0). $
系数行列式为 $D=mat(delim:"|",1,1,1;1,2,3;1,3,t)=t-5$.
（1）当 $t!=5$ 时，$D!=0$，方程组只有零解，三个向量线性无关.
（2）当 $t=5$ 时，$D=0$，方程组有非零解，三个向量线性相关.
（3）当 $t=5$ 时，对系数矩阵作初等行变换：
$ mat(1,1,1;1,2,3;1,3,5) arrow.r mat(1,1,1;0,1,2;0,2,4) arrow.r mat(1,0,-1;0,1,2;0,0,0). $
得 $lambda_1=lambda_3,lambda_2=-2lambda_3$. 取 $lambda_3=1$，则 $alpha_1-2alpha_2+alpha_3=0$，所以 $alpha_3=-alpha_1+2alpha_2$.
]
]

#ezexam.question(label: n => [1989 数四 7])[
讨论向量组 $alpha_1=(1,1,0),alpha_2=(1,3,-1),alpha_3=(5,3,t)$ 的线性相关性.
#ezexam.solution(show-number: false)[
设有实数 $k_1,k_2,k_3$，使 $k_1 alpha_1+k_2 alpha_2+k_3 alpha_3=0$，得到方程组
$ cases(k_1+k_2+5k_3=0,k_1+3k_2+3k_3=0,-k_2+t k_3=0). $
系数行列式为 $D=mat(delim:"|",1,1,5;1,3,3;0,-1,t)=2t-2$.
（1）当 $t!=1$ 时，$D!=0$，方程组只有零解 $k_1=k_2=k_3=0$，所以向量组线性无关.
（2）当 $t=1$ 时，$D=0$，方程组有非零解，即存在不全为零的常数使 $k_1 alpha_1+k_2 alpha_2+k_3 alpha_3=0$，所以向量组线性相关. 注：$|A|=0$ 与 $A$ 的行（列）向量组线性相关等价，$|A|!=0$ 与线性无关等价. 因此，向量组的线性相关性可转化为行列式是否为零的判别.
]
]

#ezexam.question(label: n => [1990 数一 1（5）])[
已知向量组 $alpha_1=(1,2,3,4),alpha_2=(2,3,4,5),alpha_3=(3,4,5,6),alpha_4=(4,5,6,7)$，则该向量组的秩是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
利用矩阵的秩与向量组的秩之间的关系判定. 以 $alpha_1,alpha_2,alpha_3,alpha_4$ 为列作矩阵 $A$，对其作初等行变换：
$ A=mat(1,2,3,4;2,3,4,5;3,4,5,6;4,5,6,7) \
arrow.r mat(1,2,3,4;0,-1,-2,-3;0,-2,-4,-6;0,-3,-6,-9) \
arrow.r mat(1,2,3,4;0,1,2,3;0,0,0,0;0,0,0,0). $
故 $r(alpha_1,alpha_2,alpha_3,alpha_4)=r(A)=2$.
]
]

#ezexam.question(label: n => [1990 数三 2（3）、数四 2（3）])[
向量组 $alpha_1,alpha_2,dots,alpha_s$ 线性无关的充分条件是（　）.
#choices([$alpha_1,alpha_2,dots,alpha_s$ 均不为零向量.],[$alpha_1,alpha_2,dots,alpha_s$ 中任意两个向量的分量不成比例.],[$alpha_1,alpha_2,dots,alpha_s$ 中任意一个向量均不能由其余 $s-1$ 个向量线性表示.],[$alpha_1,alpha_2,dots,alpha_s$ 中有一部分向量线性无关.])
#ezexam.solution(show-number: false)[
A、B、D 均可举反例，只有 C 正确. 用反证法：若向量组线性相关，则至少有一个向量可由其余向量线性表示，与 C 矛盾. 注：含有零向量的向量组线性相关；两个向量的分量成比例，则向量组线性相关；向量组中一部分向量线性相关，则整个向量组线性相关，这三命题的否命题均不成立. 但“线性相关当且仅当至少有一个向量可由其余向量线性表示”成立.
]
]

#ezexam.question(label: n => [1991 数一 7、数二 7])[
已知 $alpha_1=(1,0,2,3)$，$alpha_2=(1,1,3,5)$，$alpha_3=(1,-1,a+2,1)$，$alpha_4=(1,2,4,a+8)$ 及 $beta=(1,1,b+3,5)$.

（1）$a,b$ 为何值时，$beta$ 不能表示成 $alpha_1,alpha_2,alpha_3,alpha_4$ 的线性组合？

（2）$a,b$ 为何值时，$beta$ 有 $alpha_1,alpha_2,alpha_3,alpha_4$ 的唯一的线性表示式？并写出该表示式.
#ezexam.solution(show-number: false)[
设 $beta=x_1 alpha_1+x_2 alpha_2+x_3 alpha_3+x_4 alpha_4$. 增广矩阵经初等行变换为
$ mat(1,1,1,1,1;0,1,-1,2,1;2,3,a+2,4,b+3;3,5,1,a+8,5)
arrow mat(1,1,1,1,1;0,1,-1,2,1;0,0,a+1,0,b;0,0,0,a+1,0). $
（1）当 $a=-1,b!=0$ 时，无解，不能线性表示.

（2）当 $a!=-1$ 时，有唯一表示式
$ beta=-(2b)/(a+1)alpha_1+(a+b+1)/(a+1)alpha_2+b/(a+1)alpha_3+0alpha_4. $
]
]

#ezexam.question(label: n => [1991 数四 9、数五 11])[
设有三维列向量
$ alpha_1=vec(1+lambda,1,1), quad alpha_2=vec(1,1+lambda,1), quad alpha_3=vec(1,1,1+lambda), quad beta=vec(0,lambda,lambda^2). $
问 $lambda$ 取何值时，

（1）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，且表达式唯一？

（2）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，但表达式不唯一？

（3）$beta$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表示？
#ezexam.solution(show-number: false)[
设 $x_1 alpha_1+x_2 alpha_2+x_3 alpha_3=beta$. 系数矩阵为
$ A=mat(1+lambda,1,1;1,1+lambda,1;1,1,1+lambda), quad det A=lambda^2(lambda+3). $
（1）$lambda!=0$ 且 $lambda!=-3$ 时，系数阵可逆，表示唯一.

（2）$lambda=0$ 时，$beta=0$，方程组化为 $x_1+x_2+x_3=0$，有无穷多解，表示不唯一.

（3）$lambda=-3$ 时，三个方程左侧相加为0，右侧相加为 $0-3+9=6$，矛盾，故不能线性表示.
]
]

#ezexam.question(label: n => [1991 数四 11])[
试证明 $n$ 维列向量组 $alpha_1,alpha_2,dots,alpha_n$ 线性无关的充分必要条件是
$ D=mat(delim: "|",alpha_1^T alpha_1,alpha_1^T alpha_2,dots,alpha_1^T alpha_n;
alpha_2^T alpha_1,alpha_2^T alpha_2,dots,alpha_2^T alpha_n;
dots.v,dots.v,dots,dots.v;
alpha_n^T alpha_1,alpha_n^T alpha_2,dots,alpha_n^T alpha_n)!=0, $
其中 $alpha_i^T$ 表示列向量 $alpha_i$ 的转置，$i=1,2,dots,n$.
#ezexam.solution(show-number: false)[
记 $A=(alpha_1,alpha_2,dots,alpha_n)$，则该向量组线性无关当且仅当 $det A!=0$. 另一方面，题给矩阵正是 $A^T A$，所以
$ D=det(A^T A)=det(A^T)det A=(det A)^2. $
因此 $D!=0$ 与 $det A!=0$ 等价，命题得证.
]
]

#ezexam.question(label: n => [1992 数一 8])[
设向量组 $alpha_1,alpha_2,alpha_3$ 线性相关；向量组 $alpha_2,alpha_3,alpha_4$ 线性无关，问：

（1）$alpha_1$ 能否由 $alpha_2,alpha_3$ 线性表出？证明你的结论.

（2）$alpha_4$ 能否由 $alpha_1,alpha_2,alpha_3$ 线性表出？证明你的结论.
#ezexam.solution(show-number: false)[
（1）$alpha_1$ 能由 $alpha_2,alpha_3$ 线性表出. 方法一：由于 $alpha_1,alpha_2,alpha_3$ 线性相关，存在不全为零的 $k_1,k_2,k_3$，使 $k_1 alpha_1+k_2 alpha_2+k_3 alpha_3=0$. 若 $k_1=0$，则 $k_2,k_3$ 不全为零，故 $alpha_2,alpha_3$ 线性相关，与已知矛盾. 所以 $k_1!=0$，于是
$ alpha_1=-frac(k_2,k_1)alpha_2-frac(k_3,k_1)alpha_3=l_2 alpha_2+l_3 alpha_3. $
方法二：已知 $alpha_2,alpha_3,alpha_4$ 线性无关，所以部分组 $alpha_2,alpha_3$ 线性无关，结合 $alpha_1,alpha_2,alpha_3$ 线性相关，得 $alpha_1$ 可由其余向量线性表出.
（2）$alpha_4$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表出. 反证：若 $alpha_4=lambda_1 alpha_1+lambda_2 alpha_2+lambda_3 alpha_3$，代入（1），得
$ alpha_4=(lambda_2+lambda_1 l_2)alpha_2+(lambda_3+lambda_1 l_3)alpha_3, $
这使 $alpha_2,alpha_3,alpha_4$ 线性相关，与已知矛盾. 注：应掌握并会运用：若 $alpha_1,dots,alpha_m$ 线性无关，则每个向量不能由其余向量线性表出.
]
]

#ezexam.question(label: n => [1992 数四 2（4）])[
设 $alpha_1,alpha_2,dots,alpha_m$ 均为 $n$ 维向量，那么，下列结论正确的是（　）.
#choices([若 $k_1 alpha_1+k_2 alpha_2+dots+k_m alpha_m=0$，则 $alpha_1,alpha_2,dots,alpha_m$ 线性相关.],[若对任意一组不全为零的数 $k_1,k_2,dots,k_m$ 都有 $k_1 alpha_1+k_2 alpha_2+dots+k_m alpha_m!=0$，则 $alpha_1,alpha_2,dots,alpha_m$ 线性无关.],[若 $alpha_1,alpha_2,dots,alpha_m$ 线性相关，则对任意一组不全为零的数 $k_1,k_2,dots,k_m$ 都有 $k_1 alpha_1+k_2 alpha_2+dots+k_m alpha_m=0$.],[若 $0alpha_1+0alpha_2+dots+0alpha_m=0$，则 $alpha_1,alpha_2,dots,alpha_m$ 线性无关.])
#ezexam.solution(show-number: false)[
所给向量组线性相关，当且仅当存在一组不全为零的 $k_1,dots,k_m$，使 $k_1 alpha_1+dots+k_m alpha_m=0$，所以 B 正确.
A 项未说明 $k_i$ 不全为零. C 项要求对任意一组不全为零的数等式成立，并非线性相关的定义；例如即使 $alpha_1=alpha_2$，取 $k_1=k_2=1$，也未必有 $k_1 alpha_1+k_2 alpha_2=0$. D 项等式对任意向量组都成立，不能推出线性无关.
]
]

#ezexam.question(label: n => [1993 数一 8、数二 8])[
设 $A$ 是 $n times m$ 矩阵，$B$ 是 $m times n$ 矩阵，其中 $n<m$，$I$ 是 $n$ 阶单位矩阵. 若 $A B=I$，证明 $B$ 的列向量组线性无关.
#ezexam.solution(show-number: false)[
证一：设 $B X=0$，左乘 $A$ 得 $X=A B X=0$，故 $B$ 的列向量组线性无关. 证二：$n=op("rank")(A B)<=op("rank")B<=n$，故 $op("rank")B=n$，即满列秩.
]
]

#ezexam.question(label: n => [1993 数二 4（3）])[
已知 $bold(upright(R))^3$ 的两个基为
$ alpha_1=(1,1,1)^T, quad alpha_2=(1,0,-1)^T, quad alpha_3=(1,0,1)^T; $
$ beta_1=(1,2,1)^T, quad beta_2=(2,3,4)^T, quad beta_3=(3,4,3)^T, $
求由基 $alpha_1,alpha_2,alpha_3$ 到基 $beta_1,beta_2,beta_3$ 的过渡矩阵.
#ezexam.solution(show-number: false)[
设 $A=(alpha_1,alpha_2,alpha_3)$，$B=(beta_1,beta_2,beta_3)$，过渡矩阵 $C$ 满足 $B=A C$. 于是
$ C=A^(-1)B=mat(0,1,0;1/2,0,-1/2;1/2,-1,1/2)mat(1,2,3;2,3,4;1,4,3)=mat(2,3,4;0,-1,0;-1,0,-1). $
]
]

#ezexam.question(label: n => [1993 数五 9])[
设 $A$ 是 $m times n$ 矩阵，$B$ 是 $n times m$ 矩阵，$E$ 是 $n$ 阶单位矩阵（$m>n$）. 已知 $B A=E$，试判断 $A$ 的列向量组是否线性相关？为什么？
#ezexam.solution(show-number: false)[
线性无关. 设 $A K=0$，其中 $K=(k_1,dots,k_n)^T$，左乘 $B$ 得 $K=B A K=0$. 故列向量的线性组合等于零时，系数只能全部为零.
]
]

#ezexam.question(label: n => [1994 数一 2（5）、数二 2（5）])[
已知向量组 $alpha_1,alpha_2,alpha_3,alpha_4$ 线性无关，则（　）.
#choices[$alpha_1+alpha_2,alpha_2+alpha_3,alpha_3+alpha_4,alpha_4+alpha_1$ 线性无关][$alpha_1-alpha_2,alpha_2-alpha_3,alpha_3-alpha_4,alpha_4-alpha_1$ 线性无关][$alpha_1+alpha_2,alpha_2+alpha_3,alpha_3+alpha_4,alpha_4-alpha_1$ 线性无关][$alpha_1+alpha_2,alpha_2+alpha_3,alpha_3-alpha_4,alpha_4-alpha_1$ 线性无关]
#ezexam.solution(show-number: false)[
C. 将各组向量关于原向量组的系数列成矩阵，C 的行列式为 $2$，其余三组的行列式均为零.
]
]

#ezexam.question(label: n => [1994 数五 2（4）])[
设有向量组 $alpha_1=(1,-1,2,4)$、$alpha_2=(0,3,1,2)$、$alpha_3=(3,0,7,14)$、$alpha_4=(1,-2,2,0)$、$alpha_5=(2,1,5,10)$，则该向量组的极大线性无关组是（　）.
#choices[$alpha_1,alpha_2,alpha_3$][$alpha_1,alpha_2,alpha_4$][$alpha_1,alpha_2,alpha_5$][$alpha_1,alpha_2,alpha_4,alpha_5$]
#ezexam.solution(show-number: false)[
B.$alpha_3=3alpha_1+alpha_2$，$alpha_5=2alpha_1+alpha_2$，而 $alpha_1,alpha_2,alpha_4$ 线性无关，故为极大线性无关组.
]
]

#ezexam.question(label: n => [1995 数MBA 1（5）])[
设向量组 $alpha_1=(1,1,2,-2)$，$alpha_2=(1,3,-x,-2x)$，$alpha_3=(1,-1,6,0)$ 的秩为2，则 $x=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$alpha_1,alpha_3$ 线性无关. 由前两分量可知 $alpha_2=2alpha_1-alpha_3$，比较后两分量得 $x=2$.
]
]

#ezexam.question(label: n => [1995 数四 2（3）])[
设矩阵 $A_(m times n)$ 的秩为 $op("rank")A=m<n$，$I_m$ 为 $m$ 阶单位矩阵，下述结论中正确的是（　）.
#choices[$A$ 的任意 $m$ 个列向量必线性无关][$A$ 的任意一个 $m$ 阶子式不等于零][若矩阵 $B$ 满足 $B A=0$，则 $B=0$][$A$ 通过初等行变换，必可以化为 $(I_m,0)$ 的形式]
#ezexam.solution(show-number: false)[
C.$A$ 的行向量线性无关，$B A=0$ 表示这些行向量的线性组合为零，故每个组合系数均为零，即 $B=0$.
]
]

#ezexam.question(label: n => [1995 数四 9])[
已知向量组（Ⅰ）$alpha_1,alpha_2,alpha_3$；（Ⅱ）$alpha_1,alpha_2,alpha_3,alpha_4$；（Ⅲ）$alpha_1,alpha_2,alpha_3,alpha_5$，其秩分别为 $R("Ⅰ")=R("Ⅱ")=3$、$R("Ⅲ")=4$. 证明向量组 $alpha_1,alpha_2,alpha_3,alpha_5-alpha_4$ 的秩为4.
#ezexam.solution(show-number: false)[
由前两组的秩知 $alpha_4$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，而 $alpha_5$ 不能. 若 $alpha_5-alpha_4$ 可由前三个向量表示，则 $alpha_5$ 也可表示，矛盾. 故新向量组线性无关，秩为4.
]
]

#ezexam.question(label: n => [1996 数四 2（4）、数五 2（4）])[
设有任意两个 $n$ 维向量组 $alpha_1,dots,alpha_m$ 和 $beta_1,dots,beta_m$. 若存在两组不全为零的数 $lambda_1,dots,lambda_m$ 和 $k_1,dots,k_m$，使
$ sum_(i=1)^m (lambda_i+k_i)alpha_i+sum_(i=1)^m (lambda_i-k_i)beta_i=0, $
则（　）.
#choices[两原向量组都线性相关][两原向量组都线性无关][$alpha_1+beta_1,dots,alpha_m+beta_m,alpha_1-beta_1,dots,alpha_m-beta_m$ 线性无关][$alpha_1+beta_1,dots,alpha_m+beta_m,alpha_1-beta_1,dots,alpha_m-beta_m$ 线性相关]
#ezexam.solution(show-number: false)[
D. 原式可写为 $sum lambda_i(alpha_i+beta_i)+sum k_i(alpha_i-beta_i)=0$，系数不全为零，故所列向量组线性相关.
]
]

#ezexam.question(label: n => [1997 数一 2（4）])[
设 $alpha_1=(a_1,a_2,a_3)^T$、$alpha_2=(b_1,b_2,b_3)^T$、$alpha_3=(c_1,c_2,c_3)^T$，则三条直线
$ a_1 x+b_1 y+c_1=0, quad a_2 x+b_2 y+c_2=0, quad a_3 x+b_3 y+c_3=0 $
（其中 $a_i^2+b_i^2≠0$，$i=1,2,3$）交于一点的充要条件是（　）.
#choices[$alpha_1,alpha_2,alpha_3$ 线性相关][$alpha_1,alpha_2,alpha_3$ 线性无关][$op("r")(alpha_1,alpha_2,alpha_3)=op("r")(alpha_1,alpha_2)$][$alpha_1,alpha_2,alpha_3$ 线性相关，$alpha_1,alpha_2$ 线性无关]
#ezexam.solution(show-number: false)[
D. 交于唯一一点等价于关于 $x,y$ 的方程组有唯一解，即系数矩阵和增广矩阵的秩都等于2.
]
]

#ezexam.question(label: n => [1997 数三 2（3）、数四 2（3）])[
设向量组 $alpha_1,alpha_2,alpha_3$ 线性无关，则下列向量组中线性无关的是（　）.
#choices[$alpha_1+alpha_2,alpha_2+alpha_3,alpha_3-alpha_1$][$alpha_1+alpha_2,alpha_2+alpha_3,alpha_1+2alpha_2+alpha_3$][$alpha_1+2alpha_2,2alpha_2+3alpha_3,3alpha_3+alpha_1$][$alpha_1+alpha_2+alpha_3,2alpha_1-3alpha_2+22alpha_3,3alpha_1+5alpha_2-5alpha_3$]
#ezexam.solution(show-number: false)[
C.C项的系数矩阵行列式为 $det mat(1,0,1;2,2,0;0,3,3)=12≠0$.A项第三个向量为第二个减第一个，B项第三个为前两个之和，D项第三个为第一个的 $19/5$ 倍减第二个的 $2/5$ 倍，均相关.
]
]

#ezexam.question(label: n => [1997 数二 1（5）])[
已知向量组 $alpha_1=(1,2,-1,1)$、$alpha_2=(2,0,t,0)$、$alpha_3=(0,-4,5,-2)$ 的秩为2，则 $t=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$alpha_1,alpha_3$ 线性无关，故 $alpha_2$ 是它们的线性组合. 比较第一、二分量得 $alpha_2=2alpha_1+alpha_3$，从第三分量得 $t=3$.
]
]

#ezexam.question(label: n => [1998 数二 十三])[
已知 $bold(alpha)_1=[1,4,0,2]^"T"$，$bold(alpha)_2=[2,7,1,3]^"T"$，$bold(alpha)_3=[0,1,-1,a]^"T"$，$bold(beta)=[3,10,b,4]^"T"$，问

（1）$a,b$ 取何值时，$bold(beta)$ 不能由 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性表示？

（2）$a,b$ 取何值时，$bold(beta)$ 可由 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性表示？并写出此表示式.
#ezexam.solution(show-number: false)[
因为
$ mat(1,2,0,3;4,7,1,10;0,1,-1,b;2,3,a,4)&->mat(1,2,0,3;0,-1,1,-2;0,1,-1,b;0,-1,a,-2) \
&->mat(1,2,0,3;0,-1,1,-2;0,0,a-1,0;0,0,0,b-2), quad "（2分）" $
所以

（1）当 $b!=2$ 时，线性方程组 $(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3)bold(x)=bold(beta)$ 无解，此时 $bold(beta)$ 不能由 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性表示； （4分）

（2）当 $b=2,a!=1$ 时，线性方程组 $(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3)bold(x)=bold(beta)$ 有唯一解：
$ bold(x)=(x_1,x_2,x_3)^"T"=(-1,2,0)^"T", $
于是 $bold(beta)$ 可唯一表示为 $bold(beta)=-bold(alpha)_1+2bold(alpha)_2$； （6分）

当 $b=2,a=1$ 时，线性方程组 $(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3)bold(x)=bold(beta)$ 有无穷多个解：
$ bold(x)=(x_1,x_2,x_3)^"T"=k(-2,1,1)^"T"+(-1,2,0)^"T", $
其中 $k$ 为任意常数，这时 $bold(beta)$ 可由 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性表示为
$ bold(beta)=-(2k+1)bold(alpha)_1+(k+2)bold(alpha)_2+k bold(alpha)_3. quad "（8分）" $
]
]

#ezexam.question(label: n => [1998 数四 2（3）])[
若向量组 $bold(alpha),bold(beta),bold(gamma)$ 线性无关；$bold(alpha),bold(beta),bold(delta)$ 线性相关，则（　）.
#choices[$bold(alpha)$ 必可由 $bold(beta),bold(gamma),bold(delta)$ 线性表示.][$bold(beta)$ 必不可由 $bold(alpha),bold(gamma),bold(delta)$ 线性表示.][$bold(delta)$ 必可由 $bold(alpha),bold(beta),bold(gamma)$ 线性表示.][$bold(delta)$ 必不可由 $bold(alpha),bold(beta),bold(gamma)$ 线性表示.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [1999 数三 2（3）、数四 2（3）])[
设向量 $bold(beta)$ 可由向量组 $bold(alpha)_1,bold(alpha)_2,dots,bold(alpha)_m$ 线性表示，但不能由向量组（Ⅰ）：$bold(alpha)_1,bold(alpha)_2,dots,bold(alpha)_(m-1)$ 线性表示，记向量组（Ⅱ）：$bold(alpha)_1,bold(alpha)_2,dots,bold(alpha)_(m-1),bold(beta)$，则（　）.
#choices[$bold(alpha)_m$ 不能由（Ⅰ）线性表示，也不能由（Ⅱ）线性表示.][$bold(alpha)_m$ 不能由（Ⅰ）线性表示，但可由（Ⅱ）线性表示.][$bold(alpha)_m$ 可由（Ⅰ）线性表示，也可由（Ⅱ）线性表示.][$bold(alpha)_m$ 可由（Ⅰ）线性表示，但不可由（Ⅱ）线性表示.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [1999 数二 12])[
设向量组 $bold(alpha)_1=[1,1,1,3]^"T"$，$bold(alpha)_2=[-1,-3,5,1]^"T"$，$bold(alpha)_3=[3,2,-1,p+2]^"T"$，$bold(alpha)_4=[-2,-6,10,p]^"T"$，

（1）$p$ 为何值时，该向量组线性无关？并在此时将向量 $bold(alpha)=[4,1,6,10]^"T"$ 用 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4$ 线性表出；

（2）$p$ 为何值时，该向量组线性相关？并在此时求出它的秩和一个极大线性无关组.
#ezexam.solution(show-number: false)[
对矩阵 $[bold(alpha)_1 bold(alpha)_2 bold(alpha)_3 bold(alpha)_4 dots.v bold(alpha)]$ 作初等行变换：
$ mat(augment:#4,1,-1,3,-2,4;1,-3,2,-6,1;1,5,-1,10,6;3,1,p+2,p,10) \
->mat(augment:#4,1,-1,3,-2,4;0,-2,-1,-4,-3;0,6,-4,12,2;0,4,p-7,p+6,-2) \
->mat(augment:#4,1,-1,3,-2,4;0,-2,-1,-4,-3;0,0,-7,0,-7;0,0,p-9,p-2,-8) \
->mat(augment:#4,1,-1,3,-2,4;0,-2,-1,-4,-3;0,0,1,0,1;0,0,0,p-2,1-p). quad "（3分）" $
（1）当 $p!=2$ 时，向量组 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4$ 线性无关. 此时设 $bold(alpha)=x_1 bold(alpha)_1+x_2 bold(alpha)_2+x_3 bold(alpha)_3+x_4 bold(alpha)_4$，解得
$ x_1=2,x_2=frac(3p-4,p-2),x_3=1,x_4=frac(1-p,p-2). quad "（6分）" $
（2）当 $p=2$ 时，向量组 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4$ 线性相关，此时，向量组
的秩等于3.$bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$（或 $bold(alpha)_1,bold(alpha)_3,bold(alpha)_4$）为其一个极大线性无关组. （8分）
]
]

#ezexam.question(label: n => [2000 数一 2（4）])[
设 $n$ 维列向量组 $alpha_1,dots,alpha_m$（$m<n$）线性无关，则 $n$ 维列向量组 $beta_1,dots,beta_m$ 线性无关的充分必要条件为（　）.
#choices[向量组 $alpha_1,dots,alpha_m$ 可由向量组 $beta_1,dots,beta_m$ 线性表示.][向量组 $beta_1,dots,beta_m$ 可由向量组 $alpha_1,dots,alpha_m$ 线性表示.][向量组 $alpha_1,dots,alpha_m$ 与向量组 $beta_1,dots,beta_m$ 等价.][矩阵 $A=(alpha_1,dots,alpha_m)$ 与矩阵 $B=(beta_1,dots,beta_m)$ 等价.]
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2000 数三 9])[
设向量组 $alpha_1=(a,2,10)^T,alpha_2=(-2,1,5)^T,alpha_3=(-1,1,4)^T,beta=(1,b,c)^T$. 试问：当 $a,b,c$ 满足什么条件时，

（1）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表出，且表示唯一？

（2）$beta$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表出？

（3）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表出，但表示不唯一？并求出一般表达式.
#ezexam.solution(show-number: false)[
*解法1* 设有一组数 $k_1,k_2,k_3$，使得
$ k_1 alpha_1+k_2 alpha_2+k_3 alpha_3=beta. quad "（1分）" $
该方程组的系数行列式
$ |A|=mat(delim:"|",a,-2,-1;2,1,1;10,5,4)=-a-4. quad "（2分）" $
（1）当 $a!=-4$ 时，$|A|!=0$，方程组有唯一解，$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表出，且表示唯一. （3分）

（2）当 $a=-4$ 时，对增广矩阵作行的初等变换，有
$ overline(A)=mat(-4,-2,-1,1;2,1,1,b;10,5,4,c)->mat(2,1,0,-b-1;0,0,1,2b+1;0,0,0,3b-c-1). $
若 $3b-c!=1$，则秩$(A)!=$秩$(overline(A))$，方程组无解，$beta$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表出. （5分）

（3）当 $a=-4$，且 $3b-c=1$ 时，秩$(A)=$秩$(overline(A))=2<3$，方程组有无穷多组解，$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表出，但表示不唯一. （6分）

解得 $k_1=t,k_2=-2t-b-1,k_3=2b+1$（$t$ 为任意常数）. 因此，有
$ beta=t alpha_1-(2t+b+1)alpha_2+(2b+1)alpha_3. quad "（8分）" $
*解法2* 设有一组数 $k_1,k_2,k_3$，使得
$ k_1 alpha_1+k_2 alpha_2+k_3 alpha_3=beta. quad "（1分）" $
对方程组的增广矩阵 $overline(A)$ 作行的初等变换，有
$ overline(A)=mat(a,-2,-1,1;2,1,1,b;10,5,4,c)->mat(2,1,1,b;0,-2-frac(a,2),-1-frac(a,2),1-frac(a b,2);0,0,-1,c-5b). quad "（2分）" $
（1）当 $-2-frac(a,2)!=0$，即 $a!=-4$ 时，秩$(A)=$秩$(overline(A))=3$，方程组有唯一解，$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表出，且表示唯一.

（2）当 $-2-frac(a,2)=0$，即 $a=-4$ 时，对增广矩阵作行的初等变换，有
$ overline(A)->mat(2,1,0,-b-1;0,0,1,1+2b;0,0,0,1-3b+c). $
当 $3b-c!=1$ 时，秩$(A)!=$秩$(overline(A))$，方程组无解，$beta$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表出. （5分）

（3）同解法1.
]
]

#ezexam.question(label: n => [2000 数二 十三])[
已知向量组 $beta_1=mat(0;1;-1),beta_2=mat(a;2;1),beta_3=mat(b;1;0)$ 与向量组 $alpha_1=mat(1;2;-3),alpha_2=mat(3;0;1),alpha_3=mat(9;6;-7)$ 具有相同的秩，且 $beta_3$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，求 $a,b$ 的值.
#ezexam.solution(show-number: false)[
*解法1* $alpha_1$ 和 $alpha_2$ 线性无关，$alpha_3=3alpha_1+2alpha_2$，所以向量组 $alpha_1,alpha_2,alpha_3$ 线性相关，且秩为2，$alpha_1,alpha_2$ 是它的一个极大线性无关组. （2分）

由于向量组 $beta_1,beta_2,beta_3$ 与 $alpha_1,alpha_2,alpha_3$ 具有相同的秩，故 $beta_1,beta_2,beta_3$ 线性相关，从而
$ mat(delim:"|",0,a,b;1,2,1;-1,1,0)=0, $
由此解得 $a=3b$. （5分）

又 $beta_3$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，从而可由 $alpha_1,alpha_2$ 线性表示，所以 $alpha_1,alpha_2,beta_3$ 线性相关. 于是
$ mat(delim:"|",1,3,b;2,0,1;-3,1,0)=0, $
解之得 $2b-10=0$. 于是得 $a=15,b=5$. （7分）

*解法2* 因 $beta_3$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，故线性方程组
$ mat(1,3,9;2,0,6;-3,1,-7)mat(x_1;x_2;x_3)=mat(b;1;0) "有解". quad "（1分）" $
对增广矩阵的行施行初等变换：
$ mat(augment:#3,1,3,9,b;2,0,6,1;-3,1,-7,0)&->mat(augment:#3,1,3,9,b;0,-6,-12,1-2b;0,10,20,3b) \
&->mat(augment:#3,1,3,9,b;0,1,2,frac(2b-1,6);0,1,2,frac(3b,10)) \
&->mat(augment:#3,1,3,9,b;0,1,2,frac(2b-1,6);0,0,0,frac(3b,10)-frac(2b-1,6)). $
由非齐次线性方程组有解的条件知 $frac(3b,10)-frac(2b-1,6)=0$，得 $b=5$. （4分）

又 $alpha_1$ 和 $alpha_2$ 线性无关，$alpha_3=3alpha_1+2alpha_2$，所以向量组 $alpha_1,alpha_2,alpha_3$ 的秩为2. （5分）

由题设知向量组 $beta_1,beta_2,beta_3$ 的秩也是2，从而 $mat(delim:"|",0,a,5;1,2,1;-1,1,0)=0$，解之得 $a=15$. （7分）
]
]

#ezexam.question(label: n => [2001 数一 10])[
已知3阶矩阵 $A$ 与三维向量 $x$，使得向量组 $x,A x,A^2 x$ 线性无关，且满足
$ A^3 x=3A x-2A^2 x. $
（1）记 $P=(x,A x,A^2 x)$，求3阶矩阵 $B$，使 $A=P B P^(-1)$；

（2）计算行列式 $|A+E|$.
#ezexam.solution(show-number: false)[
*解* （1）设 $B=mat(a_1,a_2,a_3;b_1,b_2,b_3;c_1,c_2,c_3)$，则由 $A P=P B$ 得
$ (A x,A^2 x,A^3 x)=(x,A x,A^2 x)mat(a_1,a_2,a_3;b_1,b_2,b_3;c_1,c_2,c_3). $
上式可写为
$ A x=a_1 x+b_1 A x+c_1 A^2 x, quad #text[①] \
A^2 x=a_2 x+b_2 A x+c_2 A^2 x, quad #text[②] \
A^3 x=a_3 x+b_3 A x+c_3 A^2 x. quad #text[③] $
将 $A^3 x=3A x-2A^2 x$ 代入③式得
$ 3A x-2A^2 x=a_3 x+b_3 A x+c_3 A^2 x. quad #text[④] $
由于 $x,A x,A^2 x$ 线性无关，故

由①式可得 $a_1=c_1=0,b_1=1$；

由②式可得 $a_2=b_2=0,c_2=1$；

由④式可得 $a_3=0,b_3=3,c_3=-2$，

从而 $B=mat(0,0,0;1,0,3;0,1,-2)$.

（2）由①知 $A$ 与 $B$ 相似，故 $A+E$ 与 $B+E$ 相似，从而
$ |A+E|=|B+E|=mat(delim: "|",1,0,0;1,1,3;0,1,-1)=-4. $
]
]

#ezexam.question(label: n => [2002 数三 1（3）])[
设三阶矩阵 $A=mat(1,2,-2;2,1,2;3,0,4)$，三维列向量 $alpha=(a,1,1)^T$. 已知 $A alpha$ 与 $alpha$ 线性相关，则 $a=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-1$.
]
]

#ezexam.question(label: n => [2002 数二 2（5）])[
设向量组 $alpha_1,alpha_2,alpha_3$ 线性无关，$beta_1$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，$beta_2$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表示，则对任意常数 $k$，必有（　）.
#choices[$alpha_1,alpha_2,alpha_3,k beta_1+beta_2$ 线性无关.][$alpha_1,alpha_2,alpha_3,k beta_1+beta_2$ 线性相关.][$alpha_1,alpha_2,alpha_3,beta_1+k beta_2$ 线性无关.][$alpha_1,alpha_2,alpha_3,beta_1+k beta_2$ 线性相关.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2002 数四 1（4）])[
设向量组 $alpha_1=(a,0,c),alpha_2=(b,c,0),alpha_3=(0,a,b)$ 线性无关，则 $a,b,c$ 必满足关系式#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$a b c!=0$.
]
]

#ezexam.question(label: n => [2003 数一 1（4）])[
从 $bold(upright(R))^2$ 的基 $alpha_1=mat(1;0),alpha_2=mat(1;-1)$ 到基 $beta_1=mat(1;1),beta_2=mat(1;2)$ 的过渡矩阵为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$mat(2,3;-1,-2)$.
]
]

#ezexam.question(label: n => [2003 数一 2（4）、数二 2（6）])[
设向量组Ⅰ：$alpha_1,alpha_2,dots,alpha_r$ 可由向量组Ⅱ：$beta_1,beta_2,dots,beta_s$ 线性表示，则（　）.
#choices[当 $r<s$ 时，向量组Ⅱ必线性相关.][当 $r>s$ 时，向量组Ⅱ必线性相关.][当 $r<s$ 时，向量组Ⅰ必线性相关.][当 $r>s$ 时，向量组Ⅰ必线性相关.]
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2003 数三 2（5）])[
设 $alpha_1,alpha_2,dots,alpha_s$ 均为 $n$ 维向量，下列结论不正确的是（　）.
#choices[若对于任一组不全为零的数 $k_1,k_2,dots,k_s$，都有 $k_1 alpha_1+k_2 alpha_2+dots+k_s alpha_s != 0$，则 $alpha_1,alpha_2,dots,alpha_s$ 线性无关.][若 $alpha_1,alpha_2,dots,alpha_s$ 线性相关，则对于任意一组不全为零的数 $k_1,k_2,dots,k_s$，有 $k_1 alpha_1+k_2 alpha_2+dots+k_s alpha_s=0$.][$alpha_1,alpha_2,dots,alpha_s$ 线性无关的充分必要条件是此向量组的秩为 $s$.][$alpha_1,alpha_2,dots,alpha_s$ 线性无关的必要条件是其中任意两个向量线性无关.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2003 数四 9])[
设有向量组（Ⅰ）：$alpha_1=(1,0,2)^T,alpha_2=(1,1,3)^T,alpha_3=(1,-1,a+2)^T$ 和向量组（Ⅱ）：$beta_1=(1,2,a+3)^T,beta_2=(2,1,a+6)^T,beta_3=(2,1,a+4)^T$. 试问：当 $a$ 为何值时，向量组（Ⅰ）与（Ⅱ）等价？当 $a$ 为何值时，向量组（Ⅰ）与（Ⅱ）不等价？
#ezexam.solution(show-number: false)[
解 作初等行变换，有
$ (alpha_1,alpha_2,alpha_3 quad bar.v quad beta_1,beta_2,beta_3)&=mat(augment:#3,1,1,1,1,2,2;0,1,-1,2,1,1;2,3,a+2,a+3,a+6,a+4) \
&->mat(augment:#3,1,0,2,-1,1,1;0,1,-1,2,1,1;0,0,a+1,a-1,a+1,a-1). $
（1）当 $a != -1$ 时，有行列式 $|alpha_1 quad alpha_2 quad alpha_3|=a+1 != 0$，$op("秩")(alpha_1,alpha_2,alpha_3)=3$，故线性方程组 $x_1 alpha_1+x_2 alpha_2+x_3 alpha_3=beta_i (i=1,2,3)$ 均有唯一解. 所以 $beta_1,beta_2,beta_3$ 可由向量组（Ⅰ）线性表示. 同样，行列式 $|beta_1 quad beta_2 quad beta_3|=6 != 0$，$op("秩")(beta_1,beta_2,beta_3)=3$，故 $alpha_1,alpha_2,alpha_3$ 可由向量组（Ⅱ）线性表示. 因此，向量组（Ⅰ）与（Ⅱ）等价.

（2）当 $a=-1$ 时，有
$ (alpha_1,alpha_2,alpha_3 quad bar.v quad beta_1,beta_2,beta_3)->mat(augment:#3,1,0,2,-1,1,1;0,1,-1,2,1,1;0,0,0,-2,0,-2). $
由于 $op("秩")(alpha_1,alpha_2,alpha_3) != op("秩")(alpha_1,alpha_2,alpha_3 quad bar.v quad beta_1)$，线性方程组 $x_1 alpha_1+x_2 alpha_2+x_3 alpha_3=beta_1$ 无解，故向量 $beta_1$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表示. 因此，向量组（Ⅰ）与（Ⅱ）不等价.
]
]

#ezexam.question(label: n => [2004 数一 12、数二 14])[
设 $A,B$ 为满足 $A B=O$ 的任意两个非零矩阵，则必有
#choices([$A$ 的列向量组线性相关，$B$ 的行向量组线性相关.],[$A$ 的列向量组线性相关，$B$ 的列向量组线性相关.],[$A$ 的行向量组线性相关，$B$ 的行向量组线性相关.],[$A$ 的行向量组线性相关，$B$ 的列向量组线性相关.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2004 数三 20])[
设
$ alpha_1=(1,2,0)^"T",quad alpha_2=(1,a+2,-3a)^"T", \
alpha_3=(-1,-b-2,a+2b)^"T",quad beta=(1,3,-3)^"T", $
试讨论当 $a,b$ 为何值时，

（Ⅰ）$beta$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表示；

（Ⅱ）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 唯一地线性表示，并求出表示式；

（Ⅲ）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，但表示式不唯一，并求出表示式.
#ezexam.solution(show-number: false)[
解　设有数 $k_1,k_2,k_3$，使得
$ k_1 alpha_1+k_2 alpha_2+k_3 alpha_3=beta. quad (ast) $
记 $A=(alpha_1,alpha_2,alpha_3)$. 对矩阵 $(A quad beta)$ 施以初等行变换，有
$ (A quad beta)=mat(augment: #3,1,1,-1,1;2,a+2,-b-2,3;0,-3a,a+2b,-3) \
->mat(augment: #3,1,1,-1,1;0,a,-b,1;0,0,a-b,0). $
（Ⅰ）当 $a=0,b$ 为任意常数时，有
$ (A quad beta)->mat(augment: #3,1,1,-1,1;0,0,-b,1;0,0,0,-1), $
可知 $r(A)!=r(A quad beta)$，故方程组（$ast$）无解，$beta$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表示.

（Ⅱ）当 $a!=0$ 且 $a!=b$ 时，$r(A)=r(A quad beta)=3$，故方程组（$ast$）有唯一解
$ k_1=1-1/a,k_2=1/a,k_3=0, $
则 $beta$ 可由 $alpha_1,alpha_2,alpha_3$ 唯一地线性表示，其表示式为 $beta=(1-1/a)alpha_1+1/a alpha_2$.

（Ⅲ）当 $a=b!=0$ 时，对 $(A quad beta)$ 施以初等行变换，有
$ (A quad beta)->mat(augment: #3,1,0,0,1-1/a;0,1,-1,1/a;0,0,0,0), $
可知 $r(A)=r(A quad beta)=2$，故方程组（$ast$）有无穷多解，其全部解为
$ k_1=1-1/a,k_2=1/a+c,k_3=c, $
其中 $c$ 为任意常数. 此时 $beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表示，但表示式不唯一，其表示式为
$ beta=(1-1/a)alpha_1+(1/a+c)alpha_2+c alpha_3. $
]
]

#ezexam.question(label: n => [2005 数三 4、数四 4])[
设行向量组 $(2,1,1,1),(2,1,a,a),(3,2,1,a),(4,3,2,1)$ 线性相关，且 $a!=1$，则 $a=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/2$.
]
]

#ezexam.question(label: n => [2005 数二 22])[
确定常数 $a$，使向量组 $alpha_1=(1,1,a)^T,alpha_2=(1,a,1)^T,alpha_3=(a,1,1)^T$ 可由向量组 $beta_1=(1,1,a)^T,beta_2=(-2,a,4)^T,beta_3=(-2,a,a)^T$ 线性表示，但向量组 $beta_1,beta_2,beta_3$ 不能由向量组 $alpha_1,alpha_2,alpha_3$ 线性表示.
#ezexam.solution(show-number: false)[
解法1　记 $A=(alpha_1,alpha_2,alpha_3),B=(beta_1,beta_2,beta_3)$，由于 $beta_1,beta_2,beta_3$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表示，故 $r(A)<3$，从而 $|A|=-(a-1)^2(a+2)=0$，所以 $a=1$ 或 $a=-2$. 当 $a=1$ 时，$alpha_1=alpha_2=alpha_3=beta_1=(1,1,1)^T$，故 $alpha_1,alpha_2,alpha_3$ 可由 $beta_1,beta_2,beta_3$ 线性表示，但 $beta_2=(-2,1,4)^T$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表示，所以 $a=1$ 符合题意. 当 $a=-2$ 时，由于
$ (B dots.v A)=mat(augment:#3,1,-2,-2,1,1,-2;1,-2,-2,1,-2,1;-2,4,-2,-2,1,1) \
->mat(augment:#3,1,-2,-2,1,1,-2;0,0,-6,0,3,-3;0,0,0,0,-3,3), $
考虑线性方程组 $B x=alpha_2$，因为 $r(B)=2,r(B dots.v alpha_2)=3$，所以方程组 $B x=alpha_2$ 无解，即 $alpha_2$ 不能由 $beta_1,beta_2,beta_3$ 线性表示，与题设矛盾. 因此 $a=1$. 解法2　记 $A=(alpha_1,alpha_2,alpha_3),B=(beta_1,beta_2,beta_3)$，对矩阵 $(A dots.v B)$ 施行初等行变换：
$ (A dots.v B)=mat(augment:#3,1,1,a,1,-2,-2;1,a,1,1,a,a;a,1,1,a,4,a) \
->mat(augment:#3,1,1,a,1,-2,-2;0,a-1,1-a,0,a+2,a+2;0,1-a,1-a^2,0,4+2a,3a) \
->mat(augment:#3,1,1,a,1,-2,-2;0,a-1,1-a,0,a+2,a+2;0,0,-(a-1)(a+2),0,3a+6,4a+2). $
由于 $beta_1,beta_2,beta_3$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表示，故 $r(A)<3$，因此 $a=1$ 或 $a=-2$. 当 $a=1$ 时，
$ (A dots.v B)=mat(augment:#3,1,1,1,1,-2,-2;1,1,1,1,1,1;1,1,1,1,4,1) \
->mat(augment:#3,1,1,1,1,-2,-2;0,0,0,0,3,3;0,0,0,0,0,-3). $
考虑线性方程组 $A x=beta_2$，由于 $r(A)=1,r(A dots.v beta_2)=2$，故方程组 $A x=beta_2$ 无解，所以 $beta_2$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表示. 另一方面，由于 $|B|=-9!=0$，故 $B x=alpha_i (i=1,2,3)$ 有唯一解，即 $alpha_1,alpha_2,alpha_3$ 可由 $beta_1,beta_2,beta_3$ 线性表示，所以 $a=1$ 符合题意. 当 $a=-2$ 时，
$ (A dots.v B)=mat(augment:#3,1,1,-2,1,-2,-2;1,-2,1,1,-2,-2;-2,1,1,-2,4,-2) \
->mat(augment:#3,1,1,-2,1,-2,-2;0,-3,3,0,0,0;0,0,0,0,0,-6). $
考虑线性方程组 $B x=alpha_2$，由于
$ (B dots.v alpha_2)=mat(augment:#3,1,-2,-2,1;1,-2,-2,-2;-2,4,-2,1) \
->mat(augment:#3,1,-2,-2,1;0,0,0,-3;0,0,-6,0), $
$r(B)=2,r(B dots.v alpha_2)=3$，故方程组 $B x=alpha_2$ 无解，即 $alpha_2$ 不能由 $beta_1,beta_2,beta_3$ 线性表示，与题设矛盾. 因此 $a=1$.
]
]

#ezexam.question(label: n => [2006 数一 11、数二 13、数三 12])[
设 $alpha_1,alpha_2,dots,alpha_s$ 均为 $n$ 维列向量，$A$ 是 $m times n$ 矩阵，下列选项正确的是
#choices([若 $alpha_1,alpha_2,dots,alpha_s$ 线性相关，则 $A alpha_1,A alpha_2,dots,A alpha_s$ 线性相关.],[若 $alpha_1,alpha_2,dots,alpha_s$ 线性相关，则 $A alpha_1,A alpha_2,dots,A alpha_s$ 线性无关.],[若 $alpha_1,alpha_2,dots,alpha_s$ 线性无关，则 $A alpha_1,A alpha_2,dots,A alpha_s$ 线性相关.],[若 $alpha_1,alpha_2,dots,alpha_s$ 线性无关，则 $A alpha_1,A alpha_2,dots,A alpha_s$ 线性无关.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2006 数三 20、数四 20])[
设四维向量组 $alpha_1=(1+a,1,1,1)^T,alpha_2=(2,2+a,2,2)^T,alpha_3=(3,3,3+a,3)^T,alpha_4=(4,4,4,4+a)^T$，问 $a$ 为何值时，$alpha_1,alpha_2,alpha_3,alpha_4$ 线性相关？当 $alpha_1,alpha_2,alpha_3,alpha_4$ 线性相关时，求其一个极大线性无关组，并将其余向量用该极大线性无关组线性表出.
#ezexam.solution(show-number: false)[
解法1　记 $A=(alpha_1,alpha_2,alpha_3,alpha_4)$，则
$ |A|=mat(delim:"|",1+a,2,3,4;1,2+a,3,4;1,2,3+a,4;1,2,3,4+a)=(a+10)a^3, $
于是当 $a=0$ 或 $a=-10$ 时，$alpha_1,alpha_2,alpha_3,alpha_4$ 线性相关. 当 $a=0$ 时，$alpha_1$ 为 $alpha_1,alpha_2,alpha_3,alpha_4$ 的一个极大线性无关组，且 $alpha_2=2alpha_1,alpha_3=3alpha_1,alpha_4=4alpha_1$. 当 $a=-10$ 时，对 $A$ 施以初等行变换，有
$ A=mat(-9,2,3,4;1,-8,3,4;1,2,-7,4;1,2,3,-6) \
->mat(-9,2,3,4;10,-10,0,0;10,0,-10,0;10,0,0,-10) \
->mat(-9,2,3,4;1,-1,0,0;1,0,-1,0;1,0,0,-1) \
->mat(0,0,0,0;1,-1,0,0;1,0,-1,0;1,0,0,-1)=(beta_1,beta_2,beta_3,beta_4). $
由于 $beta_2,beta_3,beta_4$ 为 $beta_1,beta_2,beta_3,beta_4$ 的一个极大线性无关组，且 $beta_1=-beta_2-beta_3-beta_4$，故 $alpha_2,alpha_3,alpha_4$ 为 $alpha_1,alpha_2,alpha_3,alpha_4$ 的一个极大线性无关组，且 $alpha_1=-alpha_2-alpha_3-alpha_4$. 解法2　记 $A=(alpha_1,alpha_2,alpha_3,alpha_4)$，对 $A$ 施以初等行变换，有
$ A=mat(1+a,2,3,4;1,2+a,3,4;1,2,3+a,4;1,2,3,4+a) \
->mat(1+a,2,3,4;-a,a,0,0;-a,0,a,0;-a,0,0,a)=B. $
当 $a=0$ 时，$A$ 的秩为1，因而 $alpha_1,alpha_2,alpha_3,alpha_4$ 线性相关. 此时 $alpha_1$ 为 $alpha_1,alpha_2,alpha_3,alpha_4$ 的一个极大线性无关组，且 $alpha_2=2alpha_1,alpha_3=3alpha_1,alpha_4=4alpha_1$. 当 $a!=0$ 时，再对 $B$ 施以初等行变换，有
$ B->mat(1+a,2,3,4;-1,1,0,0;-1,0,1,0;-1,0,0,1) \
->mat(a+10,0,0,0;-1,1,0,0;-1,0,1,0;-1,0,0,1)=C=(gamma_1,gamma_2,gamma_3,gamma_4). $
如果 $a!=-10$，$C$ 的秩为4，从而 $A$ 的秩为4，故 $alpha_1,alpha_2,alpha_3,alpha_4$ 线性无关. 如果 $a=-10$，$C$ 的秩为3，从而 $A$ 的秩为3，故 $alpha_1,alpha_2,alpha_3,alpha_4$ 线性相关. 由于 $gamma_2,gamma_3,gamma_4$ 为 $gamma_1,gamma_2,gamma_3,gamma_4$ 的一个极大线性无关组，且 $gamma_1=-gamma_2-gamma_3-gamma_4$，于是 $alpha_2,alpha_3,alpha_4$ 为 $alpha_1,alpha_2,alpha_3,alpha_4$ 的一个极大线性无关组，且 $alpha_1=-alpha_2-alpha_3-alpha_4$.
]
]

#ezexam.question(label: n => [2007 数一 7、数二 9、数三 7、数四 7])[
设向量组 $alpha_1,alpha_2,alpha_3$ 线性无关，则下列向量组线性相关的是
#choices([$alpha_1-alpha_2,alpha_2-alpha_3,alpha_3-alpha_1$.],[$alpha_1+alpha_2,alpha_2+alpha_3,alpha_3+alpha_1$.],[$alpha_1-2alpha_2,alpha_2-2alpha_3,alpha_3-2alpha_1$.],[$alpha_1+2alpha_2,alpha_2+2alpha_3,alpha_3+2alpha_1$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2008 数一 20])[
设 $alpha,beta$ 为3维列向量，矩阵 $A=alpha alpha^T+beta beta^T$，其中 $alpha^T,beta^T$ 分别是 $alpha,beta$ 的转置. 证明：

（Ⅰ）秩 $r(A)<=2$；

（Ⅱ）若 $alpha,beta$ 线性相关，则秩 $r(A)<2$.
#ezexam.solution(show-number: false)[
证　（Ⅰ）$ r(A)=r(alpha alpha^T+beta beta^T) \
<=r(alpha alpha^T)+r(beta beta^T) \
<=r(alpha)+r(beta)<=2. $
（Ⅱ）由于 $alpha,beta$ 线性相关，不妨设 $alpha=k beta$，于是
$ r(A)=r(alpha alpha^T+beta beta^T)=r((1+k^2)beta beta^T)<=r(beta)<=1<2. $
]
]

#ezexam.question(label: n => [2009 数一 5])[
设 $alpha_1,alpha_2,alpha_3$ 是3维向量空间 $bold(upright(R))^3$ 的一组基，则由基 $alpha_1,1/2 alpha_2,1/3 alpha_3$ 到基 $alpha_1+alpha_2,alpha_2+alpha_3,alpha_3+alpha_1$ 的过渡矩阵为
#choices([$mat(1,0,1;2,2,0;0,3,3)$.],[$mat(1,2,0;0,2,3;1,0,3)$.],[$mat(1/2,1/4,-1/6;-1/2,1/4,1/6;1/2,-1/4,1/6)$.],[$mat(1/2,-1/2,1/2;1/4,1/4,-1/4;-1/6,1/6,1/6)$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2009 数一 20、数二 22、数三 20])[
设 $A=mat(1,-1,-1;-1,1,1;0,-4,-2),xi_1=mat(-1;1;-2)$.

（Ⅰ）求满足 $A xi_2=xi_1,A^2 xi_3=xi_1$ 的所有向量 $xi_2,xi_3$；

（Ⅱ）对（Ⅰ）中的任意向量 $xi_2,xi_3$，证明 $xi_1,xi_2,xi_3$ 线性无关.
#ezexam.solution(show-number: false)[
（Ⅰ）解　对矩阵 $(A:xi_1)$ 施以初等行变换，得
$ (A:xi_1)=mat(1,-1,-1,-1;-1,1,1,1;0,-4,-2,-2,augment: #3) \
->mat(1,0,-1/2,-1/2;0,1,1/2,1/2;0,0,0,0,augment: #3), $
可求得 $xi_2=mat(-1/2+k/2;1/2-k/2;k)$，其中 $k$ 为任意常数. 又 $A^2=mat(2,2,0;-2,-2,0;4,4,0)$，对矩阵 $(A^2:xi_1)$ 施以初等行变换，得
$ (A^2:xi_1)=mat(2,2,0,-1;-2,-2,0,1;4,4,0,-2,augment: #3) \
->mat(1,1,0,-1/2;0,0,0,0;0,0,0,0,augment: #3), $
可求得 $xi_3=mat(-1/2-a;a;b)$，其中 $a,b$ 为任意常数.

（Ⅱ）证法1　由（Ⅰ）知
$ |xi_1,xi_2,xi_3|=det(-1,-1/2+k/2,-1/2-a;1,1/2-k/2,a;-2,k,b)=-1/2!=0, $
所以 $xi_1,xi_2,xi_3$ 线性无关. 证法2　由题设可得 $A xi_1=0$. 设存在数 $k_1,k_2,k_3$，使得
$ k_1 xi_1+k_2 xi_2+k_3 xi_3=0. quad "①" $
等式两端左乘 $A$，得 $k_2 A xi_2+k_3 A xi_3=0$，即
$ k_2 xi_1+k_3 A xi_3=0. quad "②" $
等式两端再左乘 $A$，得 $k_3 A^2 xi_3=0$，即 $k_3 xi_1=0$. 于是 $k_3=0$. 代入②式，得 $k_2 xi_1=0$，故 $k_2=0$. 将 $k_2=k_3=0$ 代入①式，可得 $k_1=0$，从而 $xi_1,xi_2,xi_3$ 线性无关.
]
]

#ezexam.question(label: n => [2010 数一 13])[
设 $alpha_1=(1,2,-1,0)^T,alpha_2=(1,1,0,2)^T,alpha_3=(2,1,1,a)^T$. 若由 $alpha_1,alpha_2,alpha_3$ 生成的向量空间的维数为2，则 $a=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
6.
]
]

#ezexam.question(label: n => [2010 数二 7、数三 5])[
设向量组Ⅰ：$alpha_1,alpha_2,dots,alpha_r$ 可由向量组Ⅱ：$beta_1,beta_2,dots,beta_s$ 线性表示. 下列命题正确的是
#choices([若向量组Ⅰ线性无关，则 $r<=s$.],[若向量组Ⅰ线性相关，则 $r>s$.],[若向量组Ⅱ线性无关，则 $r<=s$.],[若向量组Ⅱ线性相关，则 $r>s$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2011 数一 20、数二 22、数三 20])[
设向量组 $alpha_1=(1,0,1)^T,alpha_2=(0,1,1)^T,alpha_3=(1,3,5)^T$ 不能由向量组 $beta_1=(1,1,1)^T,beta_2=(1,2,3)^T,beta_3=(3,4,a)^T$ 线性表示.
（Ⅰ）求 $a$ 的值；
（Ⅱ）将 $beta_1,beta_2,beta_3$ 用 $alpha_1,alpha_2,alpha_3$ 线性表示.
#ezexam.solution(show-number: false)[
解　（Ⅰ）4个3维向量 $beta_1,beta_2,beta_3,alpha_i$ 线性相关 $(i=1,2,3)$，若 $beta_1,beta_2,beta_3$ 线性无关，则 $alpha_i$ 可由 $beta_1,beta_2,beta_3$ 线性表示 $(i=1,2,3)$，与题设矛盾，于是 $beta_1,beta_2,beta_3$ 线性相关. 从而
$ |beta_1,beta_2,beta_3|=det(1,1,3;1,2,4;1,3,a)=a-5=0, $
于是 $a=5$. 此时，$alpha_1$ 不能由向量组 $beta_1,beta_2,beta_3$ 线性表示.
（Ⅱ）令 $A=(alpha_1,alpha_2,alpha_3;beta_1,beta_2,beta_3)$，对 $A$ 施以初等行变换：
$ A=mat(1,0,1,1,1,3;0,1,3,1,2,4;1,1,5,1,3,5,augment:#3)->mat(1,0,0,2,1,5;0,1,0,4,2,10;0,0,1,-1,0,-2,augment:#3), $
从而
$ beta_1=2alpha_1+4alpha_2-alpha_3,quad beta_2=alpha_1+2alpha_2,quad beta_3=5alpha_1+10alpha_2-2alpha_3. $
]
]

#ezexam.question(label: n => [2012 数一 5、数二 7、数三 5])[
设 $alpha_1=mat(0;0;c_1),alpha_2=mat(0;1;c_2),alpha_3=mat(1;-1;c_3),alpha_4=mat(-1;1;c_4)$，其中 $c_1,c_2,c_3,c_4$ 为任意常数，则下列向量组线性相关的为
#choices([$alpha_1,alpha_2,alpha_3$.],[$alpha_1,alpha_2,alpha_4$.],[$alpha_1,alpha_3,alpha_4$.],[$alpha_2,alpha_3,alpha_4$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2013 数一 5、数二 7、数三 5])[
设 $A,B,C$ 均为 $n$ 阶矩阵，且 $A B=C$. 若 $B$ 可逆，则
#choices([$C$ 的行向量组与 $A$ 的行向量组等价.],[$C$ 的列向量组与 $A$ 的列向量组等价.],[$C$ 的行向量组与 $B$ 的行向量组等价.],[$C$ 的列向量组与 $B$ 的列向量组等价.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2014 数一 6、数二 8、数三 6])[
设 $alpha_1,alpha_2,alpha_3$ 均为3维向量，则对任意常数 $k,l$，向量组 $alpha_1+k alpha_3,alpha_2+l alpha_3$ 线性无关是向量组 $alpha_1,alpha_2,alpha_3$ 线性无关的
#choices([必要非充分条件.],[充分非必要条件.],[充分必要条件.],[既非充分也非必要条件.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2015 数一 20])[
设向量组 $alpha_1,alpha_2,alpha_3$ 为 $bold(upright(R))^3$ 的一个基，$beta_1=2alpha_1+2k alpha_3,beta_2=2alpha_2,beta_3=alpha_1+(k+1)alpha_3$.

（Ⅰ）证明向量组 $beta_1,beta_2,beta_3$ 为 $bold(upright(R))^3$ 的一个基；

（Ⅱ）当 $k$ 为何值时，存在非零向量 $xi$ 在基 $alpha_1,alpha_2,alpha_3$ 与基 $beta_1,beta_2,beta_3$ 下的坐标相同，并求所有的 $xi$.
#ezexam.solution(show-number: false)[
（Ⅰ）由于
$ (beta_1,beta_2,beta_3)&=(2alpha_1+2k alpha_3,2alpha_2,alpha_1+(k+1)alpha_3) \
&=(alpha_1,alpha_2,alpha_3)P, $
其中 $P=mat(2,0,1;0,2,0;2k,0,k+1)$，且 $abs(P)=4!=0$，所以 $beta_1,beta_2,beta_3$ 为 $bold(upright(R))^3$ 的一个基.
（Ⅱ）设 $xi$ 在基 $alpha_1,alpha_2,alpha_3$ 与基 $beta_1,beta_2,beta_3$ 下的坐标向量为 $x$，则
$ xi=(alpha_1,alpha_2,alpha_3)x=(beta_1,beta_2,beta_3)x=(alpha_1,alpha_2,alpha_3)P x, $
所以 $(P-E)x=0$. 对 $P-E$ 施以初等行变换
$ P-E=mat(1,0,1;0,1,0;2k,0,k) arrow.r mat(1,0,1;0,1,0;0,0,-k), $
所以当 $k=0$ 时，方程组 $(P-E)x=0$ 有非零解，且所有非零解为 $x=c mat(1;0;-1)$，$c$ 为任意非零常数. 故在两个基下坐标相同的所有非零向量为
$ xi=(alpha_1,alpha_2,alpha_3)mat(c;0;-c)=c(alpha_1-alpha_3), $
$c$ 为任意非零常数.
]
]

#ezexam.question(label: n => [2017 数一 13、数三 13])[
设矩阵 $A=mat(1,0,1;1,1,2;0,1,1)$，$alpha_1,alpha_2,alpha_3$ 为线性无关的3维列向量组，则向量组 $A alpha_1,A alpha_2,A alpha_3$ 的秩为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2018 数三 13])[
设 $A$ 为 3 阶矩阵，$alpha_1,alpha_2,alpha_3$ 是线性无关的向量组. 若 $A alpha_1=alpha_1+alpha_2$，$A alpha_2=alpha_2+alpha_3$，$A alpha_3=alpha_1+alpha_3$，则 $|A|=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2019 数一 20])[
设向量 $bold(alpha)_1=(1,2,1)^T$，$bold(alpha)_2=(1,3,2)^T$，$bold(alpha)_3=(1,a,3)^T$ 为 $bold(R)^3$ 的一个基，$bold(beta)=(1,1,1)^T$ 在这个基下的坐标为 $(b,c,1)^T$.

（1）求 $a,b,c$；

（2）证明 $bold(alpha)_2,bold(alpha)_3,bold(beta)$ 为 $bold(R)^3$ 的一个基，并求 $bold(alpha)_2,bold(alpha)_3,bold(beta)$ 到 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 的过渡矩阵.
#ezexam.solution(show-number: false)[
（1）由 $b bold(alpha)_1+c bold(alpha)_2+bold(alpha)_3=bold(beta)$，得
$ cases(b+c+1=1,2b+3c+a=1,b+2c+3=1). $
解得 $a=3,b=2,c=-2$.

（2）$det(bold(alpha)_2,bold(alpha)_3,bold(beta))=abs(mat(1,1,1;3,3,1;2,3,1))=2!=0$，故三向量为一个基. 又 $bold(beta)=2bold(alpha)_1-2bold(alpha)_2+bold(alpha)_3$，故 $bold(alpha)_1=bold(alpha)_2-bold(alpha)_3/2+bold(beta)/2$. 于是
$ (bold(alpha)_1,bold(alpha)_2,bold(alpha)_3)
=(bold(alpha)_2,bold(alpha)_3,bold(beta))mat(1,1,0;-1/2,0,1;1/2,0,0). $
所求过渡矩阵为 $mat(1,1,0;-1/2,0,1;1/2,0,0)$.
]
]

#ezexam.question(label: n => [2019 数二 22、数三 20])[
已知向量组Ⅰ：$bold(alpha)_1=(1,1,4)^T$，$bold(alpha)_2=(1,0,4)^T$，$bold(alpha)_3=(1,2,a^2+3)^T$；向量组Ⅱ：$bold(beta)_1=(1,1,a+3)^T$，$bold(beta)_2=(0,2,1-a)^T$，$bold(beta)_3=(1,3,a^2+3)^T$. 若向量组Ⅰ与向量组Ⅱ等价，求 $a$ 的取值，并将 $bold(beta)_3$ 用 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性表示.
#ezexam.solution(show-number: false)[
对矩阵 $(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(beta)_1,bold(beta)_2,bold(beta)_3)$ 作初等行变换，得
$ mat(augment:#3,1,0,2,1,2,3;0,1,-1,0,-2,-2;0,0,a^2-1,a-1,1-a,a^2-1). $
当 $a=-1$ 时，$bold(beta)_1$ 不能由向量组Ⅰ线性表示，两组不等价. 当 $a=1$ 时，Ⅰ的极大无关组为 $bold(alpha)_1,bold(alpha)_2$，Ⅱ的极大无关组为 $bold(beta)_1,bold(beta)_2$，且
$ (bold(beta)_1,bold(beta)_2)=(bold(alpha)_1,bold(alpha)_2)mat(1,2;0,-2). $
右侧系数矩阵可逆，故两组等价，且 $bold(beta)_3=3bold(alpha)_1-2bold(alpha)_2$. 当 $a!=plus.minus 1$ 时，两组的行列式分别为 $1-a^2$、$2(a^2-1)$，均非零，故两组等价. 行变换可得 $bold(beta)_3=bold(alpha)_1-bold(alpha)_2+bold(alpha)_3$. 因此 $a!=-1$；表示式按 $a=1$ 与 $a!=plus.minus 1$ 分别如上.
]
]

#ezexam.question(label: n => [2020 数一 6])[
已知直线 $l_1:(x-a_2)/a_1=(y-b_2)/b_1=(z-c_2)/c_1$ 与直线 $l_2:(x-a_3)/a_2=(y-b_3)/b_2=(z-c_3)/c_2$ 相交于一点. 记向量 $bold(alpha)_i=(a_i,b_i,c_i)^T$，$i=1,2,3$，则（　）.
#choices([$bold(alpha)_1$ 可由 $bold(alpha)_2,bold(alpha)_3$ 线性表示.],[$bold(alpha)_2$ 可由 $bold(alpha)_1,bold(alpha)_3$ 线性表示.],[$bold(alpha)_3$ 可由 $bold(alpha)_1,bold(alpha)_2$ 线性表示.],[$bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性无关.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2020 数二 7、数三 5])[
设4阶矩阵 $A=(a_(i j))$ 不可逆，$a_(1 2)$ 的代数余子式 $A_(1 2)!=0$，$bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4$ 为矩阵 $A$ 的列向量组，$A^*$ 为 $A$ 的伴随矩阵，则方程组 $A^* bold(x)=bold(0)$ 的通解为（　）.
#choices([$bold(x)=k_1 bold(alpha)_1+k_2 bold(alpha)_2+k_3 bold(alpha)_3$，其中 $k_1,k_2,k_3$ 为任意常数.],[$bold(x)=k_1 bold(alpha)_1+k_2 bold(alpha)_2+k_3 bold(alpha)_4$，其中 $k_1,k_2,k_3$ 为任意常数.],[$bold(x)=k_1 bold(alpha)_1+k_2 bold(alpha)_3+k_3 bold(alpha)_4$，其中 $k_1,k_2,k_3$ 为任意常数.],[$bold(x)=k_1 bold(alpha)_2+k_2 bold(alpha)_3+k_3 bold(alpha)_4$，其中 $k_1,k_2,k_3$ 为任意常数.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2021 数二 9])[
设3阶矩阵 $A=(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3)$，$B=(bold(beta)_1,bold(beta)_2,bold(beta)_3)$. 若向量组 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 可以由向量组 $bold(beta)_1,bold(beta)_2,bold(beta)_3$ 线性表示出，则（　）.
#choices([$A bold(x)=bold(0)$ 的解均为 $B bold(x)=bold(0)$ 的解.],[$A^T bold(x)=bold(0)$ 的解均为 $B^T bold(x)=bold(0)$ 的解.],[$B bold(x)=bold(0)$ 的解均为 $A bold(x)=bold(0)$ 的解.],[$B^T bold(x)=bold(0)$ 的解均为 $A^T bold(x)=bold(0)$ 的解.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2022 数一 7、数二 10、数三 7])[
设 $bold(alpha)_1=(lambda,1,1)^T$，$bold(alpha)_2=(1,lambda,1)^T$，$bold(alpha)_3=(1,1,lambda)^T$，$bold(alpha)_4=(1,lambda,lambda^2)^T$. 若向量组 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 与 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_4$ 等价，则 $lambda$ 的取值范围是（　）.
#choices([${0,1}$.],[${lambda | lambda in bold(R),lambda!=-2}$.],[${lambda | lambda in bold(R),lambda!=-1,lambda!=-2}$.],[${lambda | lambda in bold(R),lambda!=-1}$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2023 数一 7、数二 10、数三 7])[
已知向量 $bold(alpha)_1=(1,2,3)^T$，$bold(alpha)_2=(2,1,1)^T$，$bold(beta)_1=(2,5,9)^T$，$bold(beta)_2=(1,0,1)^T$. 若 $bold(gamma)$ 既可由 $bold(alpha)_1,bold(alpha)_2$ 线性表示，也可由 $bold(beta)_1,bold(beta)_2$ 线性表示，则 $bold(gamma)=$（　）.
#choices([$k(3,3,4)^T$，$k in bold(R)$.],[$k(3,5,10)^T$，$k in bold(R)$.],[$k(-1,1,2)^T$，$k in bold(R)$.],[$k(1,5,8)^T$，$k in bold(R)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2024 数一 6])[
设向量 $bold(alpha)_1=mat(a;1;-1;1)$，$bold(alpha)_2=mat(1;1;b;a)$，$bold(alpha)_3=mat(1;a;-1;1)$. 若 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性相关，且其中任意两个向量均线性无关，则（　）.
#choices([$a=1,b!=-1$],[$a=1,b=-1$],[$a!=-2,b=2$],[$a=-2,b=2$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2024 数二 16])[
设向量 $bold(alpha)_1=mat(a;1;-1;1)$，$bold(alpha)_2=mat(1;1;b;a)$，$bold(alpha)_3=mat(1;a;-1;1)$. 若 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性相关，且其中任意两个向量均线性无关，则 $a b=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-4$.
]
]

#ezexam.question(label: n => [2025 数一 6])[
设 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4$ 是 $n$ 维列向量，$bold(alpha)_1,bold(alpha)_2$ 线性无关，$bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性相关，且 $bold(alpha)_1+bold(alpha)_2+bold(alpha)_4=bold(0)$. 在空间直角坐标系 $O-x y z$ 中，关于 $x,y,z$ 的方程组 $x bold(alpha)_1+y bold(alpha)_2+z bold(alpha)_3=bold(alpha)_4$ 的几何图形是（　）.
#choices([过原点的一个平面.],[过原点的一条直线.],[不过原点的一个平面.],[不过原点的一条直线.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2025 数三 21])[
设矩阵 $A=mat(1,-1,3,0,-1;-1,0,-2,-a,-1;1,1,a,2,3)$ 的秩为2.

（1）求 $a$ 的值；

（2）求 $A$ 的列向量组的一个极大线性无关组 $bold(alpha),bold(beta)$，并求矩阵 $H$，使得 $A=G H$，其中 $G=(bold(alpha),bold(beta))$.
#ezexam.solution(show-number: false)[
解　（1）对 $A$ 施以初等行变换，得
$ A->mat(1,-1,3,0,-1;0,-1,1,-a,-2;0,0,a-1,2(1-a),0). $
由 $r(A)=2$，得 $a=1$.

（2）记 $A=(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4,bold(alpha)_5)$，由（1），对 $A$ 施以初等行变换，得
$ A->mat(1,0,2,1,1;0,1,-1,1,2;0,0,0,0,0). $
取 $bold(alpha)=bold(alpha)_1$，$bold(beta)=bold(alpha)_2$，则它们为列向量组的一个极大线性无关组. 因为 $bold(alpha)_3=2bold(alpha)_1-bold(alpha)_2$，$bold(alpha)_4=bold(alpha)_1+bold(alpha)_2$，$bold(alpha)_5=bold(alpha)_1+2bold(alpha)_2$，所以
$ A=(bold(alpha),bold(beta))mat(1,0,2,1,1;0,1,-1,1,2). $
取 $H=mat(1,0,2,1,1;0,1,-1,1,2)$，则 $A=G H$.
]
]

#ezexam.question(label: n => [2025 数二 16])[
设矩阵 $A=(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4)$. 若 $bold(alpha)_1,bold(alpha)_2,bold(alpha)_3$ 线性无关，且 $bold(alpha)_1+bold(alpha)_2=bold(alpha)_3+bold(alpha)_4$，则方程组 $A bold(x)=bold(alpha)_1+4bold(alpha)_4$ 的通解为 $bold(x)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(1,0,0,4)^"T"+k(1,1,-1,-1)^"T"，k in bold(upright(R))$.
]
]

#ezexam.question(label: n => [2026 数一 6])[
设 $A,B$ 为 $n$ 阶矩阵，$bold(beta)$ 是 $n$ 维列向量. 若 $A$ 的列向量组可由 $B$ 的列向量组线性表示，则（　）.
#choices([当 $A bold(x)=bold(beta)$ 有解时，$B bold(x)=bold(beta)$ 有解.],[当 $A^"T" bold(x)=bold(beta)$ 有解时，$B^"T" bold(x)=bold(beta)$ 有解.],[当 $B bold(x)=bold(beta)$ 有解时，$A bold(x)=bold(beta)$ 有解.],[当 $B^"T" bold(x)=bold(beta)$ 有解时，$A^"T" bold(x)=bold(beta)$ 有解.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2026 数一 21、数二 22、数三 21])[
已知向量组 $bold(alpha)_1=(1,0,-1,-1)^"T"$，$bold(alpha)_2=(1,-1,0,-2)^"T"$，$bold(alpha)_3=(0,-1,1,-1)^"T"$，$bold(alpha)_4=(0,1,-1,1)^"T"$. 记 $A=(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4)$，$G=(bold(alpha)_1,bold(alpha)_2)$.

（1）证明：$bold(alpha)_1,bold(alpha)_2$ 是向量组的极大线性无关组；

（2）求矩阵 $H$ 使得 $A=G H$，并求 $A^10$.
#ezexam.solution(show-number: false)[
（1）证　对矩阵 $A$ 施以初等行变换得
$ A->mat(1,0,-1,1;0,1,1,-1;0,0,0,0;0,0,0,0). $
可知向量组的秩为2，且 $bold(alpha)_1,bold(alpha)_2$ 线性无关，故它们为极大线性无关组.

（2）解　由（1）知 $bold(alpha)_3=-bold(alpha)_1+bold(alpha)_2$，$bold(alpha)_4=bold(alpha)_1-bold(alpha)_2$，于是
$ A=G mat(1,0,-1,1;0,1,1,-1)， $
所以 $H=mat(1,0,-1,1;0,1,1,-1)$. 从而 $A^10=G(H G)^9 H=G mat(1,-1;0,1)^9 H=mat(1,-8,-9,9;0,-1,-1,1;-1,9,10,-10;-1,7,8,-8)$.
]
]
