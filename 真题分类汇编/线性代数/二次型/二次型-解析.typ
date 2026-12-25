#import "../../template.typ": collection
#show: collection.with(title: "二次型分类汇编", subject: "二次型")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：二次型

#ezexam.question(label: n => [1990 数一 8])[
求一个正交变换化二次型 $f=x_1^2+4x_2^2+4x_3^2-4x_1 x_2+4x_1 x_3-8x_2 x_3$ 成标准形.
#ezexam.solution(show-number: false)[
二次型的矩阵为 $A=mat(1,-2,2;-2,4,-4;2,-4,4)$，特征多项式为
$ |lambda E-A|=mat(delim:"|",lambda-1,2,-2;2,lambda-4,4;-2,4,lambda-4)=lambda^2(lambda-9). $
因此特征值为 $lambda_1=lambda_2=0,lambda_3=9$. 对于 $lambda=0$，由 $(lambda E-A)bold(x)=bold(0)$，得到基础解系
$ bold(xi)_1=(2,1,0)^T, quad bold(xi)_2=(-2,0,1)^T. $
类似地，得属于 $lambda_3$ 的特征向量 $bold(xi)_3=(1,-2,2)^T$. 不同特征值的特征向量相互正交，只须对 $bold(xi)_1,bold(xi)_2$ 正交化：
$ bold(beta)_1=bold(xi)_1, quad bold(beta)_2=bold(xi)_2-frac((bold(xi)_2,bold(beta)_1),(bold(beta)_1,bold(beta)_1))bold(beta)_1=frac(1,5)(-2,4,5)^T. $
单位化后为
$ bold(eta)_1=frac(1,sqrt(5))mat(2;1;0), quad bold(eta)_2=frac(1,3sqrt(5))mat(-2;4;5), quad bold(eta)_3=frac(1,3)mat(1;-2;2). $
所以正交变换
$ mat(x_1;x_2;x_3)=mat(2/sqrt(5),-2/(3sqrt(5)),1/3;1/sqrt(5),4/(3sqrt(5)),-2/3;0,5/(3sqrt(5)),2/3)mat(y_1;y_2;y_3) $
将二次型化为标准形 $f=9y_3^2$. 注：正交变换不唯一，但不考虑对角元的次序时，得到的标准形是一定的.
]
]

#ezexam.question(label: n => [1991 数一 8、数二 8])[
设 $A$ 是 $n$ 阶正定阵，$E$ 是 $n$ 阶单位阵，证明 $A+E$ 的行列式大于1.
#ezexam.solution(show-number: false)[
存在正交阵 $Q$，使 $Q^T A Q=op("diag")(lambda_1,dots,lambda_n)$，其中每个特征值 $lambda_i>0$. 于是
$ Q^T(A+E)Q=op("diag")(lambda_1+1,dots,lambda_n+1), $
从而 $det(A+E)=product_(i=1)^n(lambda_i+1)>1$.
]
]

#ezexam.question(label: n => [1991 数四 10])[
考虑二次型 $f=x_1^2+4x_2^2+4x_3^2+2lambda x_1 x_2-2x_1 x_3+4x_2 x_3$. 问 $lambda$ 取何值时，$f$ 为正定二次型？
#ezexam.solution(show-number: false)[
对应矩阵为 $A=mat(1,lambda,-1;lambda,4,2;-1,2,4)$. 正定的充要条件为顺序主子式均为正：
$ D_1=1, quad D_2=4-lambda^2, quad D_3=-4lambda^2-4lambda+8=-4(lambda-1)(lambda+2). $
由 $D_2>0,D_3>0$ 得 $-2<lambda<1$，这就是所求范围.
]
]

#ezexam.question(label: n => [1992 数三 11])[
设 $A,B$ 分别为 $m,n$ 阶正定矩阵，试判定分块矩阵 $C=mat(A,O;O,B)$ 是否正定矩阵.
#ezexam.solution(show-number: false)[
解法一：$A,B$ 正定，故对称，从而 $C^T=C$. 设 $Z^T=(X^T,Y^T)$ 为 $m+n$ 维行向量，$X,Y$ 分别为 $m,n$ 维列向量. 若 $Z!=0$，则 $X,Y$ 不同时为零，不妨设 $X!=0$，于是 $X^T A X>0$，$Y^T B Y>=0$. 所以
$ Z^T C Z=X^T A X+Y^T B Y>0, $
故 $C$ 正定. 解法二：设 $A,B$ 的特征值分别为 $lambda_1,dots,lambda_m$ 与 $mu_1,dots,mu_n$，均大于零. 显然 $C$ 实对称，且
$ |lambda E-C|=|lambda E_m-A||lambda E_n-B|. $
故 $C$ 的全部特征值为上述两组正数，所以 $C$ 正定. 解法三：因 $A,B$ 正定，存在可逆矩阵 $C_1,C_2$，使 $C_1^T A C_1=E_m,C_2^T B C_2=E_n$. 令 $T=mat(C_1,O;O,C_2)$，则
$ T^T C T=mat(C_1^T A C_1,O;O,C_2^T B C_2)=mat(E_m,O;O,E_n)=E. $
又 $|T|=|C_1||C_2|!=0$，所以 $C$ 与单位阵合同，故正定. 注：抽象矩阵的正定性常用定义或特征值判定，也可用与单位矩阵合同判定；证明前应先说明实对称.
]
]

#ezexam.question(label: n => [1993 数一 7、数二 7])[
已知二次型 $f(x_1,x_2,x_3)=2x_1^2+3x_2^2+3x_3^2+2a x_2 x_3$（$a>0$）通过正交变换化成标准形 $f=y_1^2+2y_2^2+5y_3^2$，求参数 $a$ 及所用的正交变换矩阵.
#ezexam.solution(show-number: false)[
二次型矩阵 $A=mat(2,0,0;0,3,a;0,a,3)$ 的特征值为 $2,3-a,3+a$，又由标准形知特征值为 $1,2,5$. 结合 $a>0$，得 $a=2$. 分别对应 $1,2,5$ 的单位特征向量为 $1/sqrt(2)(0,1,-1)^T$、$(1,0,0)^T$、$1/sqrt(2)(0,1,1)^T$. 故可取
$ T=mat(0,1,0;1/sqrt(2),0,1/sqrt(2);-1/sqrt(2),0,1/sqrt(2)), quad X=T Y. $
此时 $T^T A T=op("diag")(1,2,5)$.
]
]

#ezexam.question(label: n => [1993 数四 9])[
设二次型 $f=x_1^2+x_2^2+x_3^2+2alpha x_1 x_2+2beta x_2 x_3+2x_1 x_3$ 经正交变换 $X=P Y$ 化成 $f=y_2^2+2y_3^2$，其中 $X=(x_1,x_2,x_3)^T$ 和 $Y=(y_1,y_2,y_3)^T$ 是三维列向量，$P$ 是3阶正交矩阵. 试求常数 $alpha,beta$.
#ezexam.solution(show-number: false)[
变换前矩阵为 $A=mat(1,alpha,1;alpha,1,beta;1,beta,1)$，变换后为 $B=op("diag")(0,1,2)$. 由正交相似，特征多项式相等：
$ lambda^3-3lambda^2+(2-alpha^2-beta^2)lambda+(alpha-beta)^2=lambda^3-3lambda^2+2lambda. $
比较系数得 $alpha^2+beta^2=0$，故 $alpha=beta=0$.
]
]

#ezexam.question(label: n => [1995 数四 10])[
已知二次型 $f(x_1,x_2,x_3)=4x_2^2-3x_3^2+4x_1 x_2-4x_1 x_3+8x_2 x_3$.

（1）写出二次型 $f$ 的矩阵表达式；

（2）用正交变换把二次型 $f$ 化为标准型，并写出相应的正交矩阵.
#ezexam.solution(show-number: false)[
（1）$f=X^T A X$，其中 $X=(x_1,x_2,x_3)^T$，$A=mat(0,2,-2;2,4,4;-2,4,-3)$.

（2）特征多项式为 $(lambda-1)(lambda^2-36)$，对应特征向量可取 $(2,0,-1)^T$、$(1,5,2)^T$、$(1,-1,2)^T$. 单位化得到正交矩阵
$ P=mat(2/sqrt(5),1/sqrt(30),1/sqrt(6);0,5/sqrt(30),-1/sqrt(6);-1/sqrt(5),2/sqrt(30),2/sqrt(6)). $
作 $X=P Y$，则 $f=y_1^2+6y_2^2-6y_3^2$.
]
]

#ezexam.question(label: n => [1996 数一 9])[
已知二次型 $f(x_1,x_2,x_3)=5x_1^2+5x_2^2+c x_3^2-2x_1 x_2+6x_1 x_3-6x_2 x_3$ 的秩为2.

（1）求参数 $c$ 及此二次型对应矩阵的特征值；

（2）指出方程 $f(x_1,x_2,x_3)=1$ 表示何种二次曲面.
#ezexam.solution(show-number: false)[
（1）矩阵为 $A=mat(5,-1,3;-1,5,-3;3,-3,c)$. 由 $det A=24(c-3)=0$，得 $c=3$，此时秩确为2. 特征多项式为 $lambda(lambda-4)(lambda-9)$，所以特征值为0、4、9.

（2）经正交变换，方程成为 $4y_2^2+9y_3^2=1$，表示椭圆柱面. 由贝叶斯公式，所求概率为 $(0.6 times 0.01)/(0.6 times 0.01+0.4 times 0.02)=3/7$.
]
]

#ezexam.question(label: n => [1997 数三 1（4）])[
若二次型 $f(x_1,x_2,x_3)=2x_1^2+x_2^2+x_3^2+2x_1 x_2+t x_2 x_3$ 是正定的，则 $t$ 的取值范围是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
矩阵为 $mat(2,1,0;1,1,t/2;0,t/2,1)$，顺序主子式分别为2、1、$1-t^2/2$，故 $-sqrt(2)<t<sqrt(2)$.
]
]

#ezexam.question(label: n => [1998 数一 10])[
已知二次曲面方程
$ x^2+a y^2+z^2+2b x y+2x z+2y z=4 $
可以经过正交变换 $vec(x,y,z)=P vec(xi,eta,zeta)$ 化为椭圆柱面方程 $eta^2+4zeta^2=4$，求 $a,b$ 的值和正交矩阵 $P$.
#ezexam.solution(show-number: false)[
由 $mat(1,b,1;b,a,1;1,1,1)$ 与 $mat(0,0,0;0,1,0;0,0,4)$ 相似得
$ mat(delim: "|",lambda-1,-b,-1;-b,lambda-a,-1;-1,-1,lambda-1)=mat(delim: "|",lambda,0,0;0,lambda-1,0;0,0,lambda-4), quad "（1分）" $
解之得到 $a=3$，$b=1$. （2分）

对应于特征值 $lambda_1=0$ 的单位特征向量为
$ bold(x)_1=(frac(1,sqrt(2)),0,-frac(1,sqrt(2)))^"T"; $
对应于特征值 $lambda_2=1$ 的单位特征向量为
$ bold(x)_2=(frac(1,sqrt(3)),-frac(1,sqrt(3)),frac(1,sqrt(3)))^"T"; $
对应于特征值 $lambda_3=4$ 的单位特征向量为
$ bold(x)_3=(frac(1,sqrt(6)),frac(2,sqrt(6)),frac(1,sqrt(6)))^"T". quad "（5分）" $
因此
$ P=mat(frac(1,sqrt(2)),frac(1,sqrt(3)),frac(1,sqrt(6));0,-frac(1,sqrt(3)),frac(2,sqrt(6));-frac(1,sqrt(2)),frac(1,sqrt(3)),frac(1,sqrt(6))). quad "（6分）" $
]
]

#ezexam.question(label: n => [1998 数三 10])[
设矩阵 $A=mat(1,0,1;0,2,0;1,0,1)$，矩阵 $B=(k E+A)^2$，其中 $k$ 为实数，$E$ 为单位矩阵. 求对角矩阵 $Lambda$，使 $B$ 与 $Lambda$ 相似，并求 $k$ 为何值时，$B$ 为正定矩阵.
#ezexam.solution(show-number: false)[
由
$ |lambda E-A|=mat(delim: "|",lambda-1,0,-1;0,lambda-2,0;-1,0,lambda-1)=lambda(lambda-2)^2, $
可得 $A$ 的特征值为 $lambda_1=lambda_2=2,lambda_3=0$. （2分）

记对角矩阵 $D=mat(2,0,0;0,2,0;0,0,0)$. 因为 $A$ 是实对称矩阵，故存在正交矩阵 $P$，使得 $P^"T" A P=D$. （4分）

所以 $A=(P^"T")^(-1) D P^(-1)=P D P^"T"$.
$ B&=(k E+A)^2=(k P P^"T"+P D P^"T")^2 \
&=[P(k E+D)P^"T"][P(k E+D)P^"T"] \
&=P(k E+D)^2 P^"T"=P mat((k+2)^2,0,0;0,(k+2)^2,0;0,0,k^2)P^"T". quad "（5分）" $
由此可得
$ Lambda=mat((k+2)^2,0,0;0,(k+2)^2,0;0,0,k^2). quad "（6分）" $
由上面的结果立刻得到：当 $k!=-2$，且 $k!=0$ 时，$B$ 的全部特征值均为正数，这时 $B$ 为正定矩阵. （7分）

注：考生亦可直接由 $A$ 的特征值得到矩阵 $(k E+A)$ 的特征值为 $(k+2)$（二重）和 $k$（4分），进而得到 $B$ 的特征值为 $(k+2)^2$（二重）和 $k^2$（5分），并得到实对称矩阵 $B tilde Lambda$（6分）.
]
]

#ezexam.question(label: n => [1999 数一 11])[
设 $A$ 为 $m$ 阶实对称矩阵且正定，$B$ 为 $m times n$ 实矩阵，$B^"T"$ 为 $B$ 的转置矩阵，试证：$B^"T" A B$ 为正定矩阵的充分必要条件是 $B$ 的秩 $r(B)=n$.
#ezexam.solution(show-number: false)[
必要性. 设 $B^"T" A B$ 为正定矩阵，则对任意的实 $n$ 维列向量 $bold(x)!=0$，有 $bold(x)^"T"(B^"T" A B)bold(x)>0$，即 $(B bold(x))^"T" A(B bold(x))>0$，于是，$B bold(x)!=0$. （2分）

因此，$B bold(x)=0$ 只有零解. 从而 $r(B)=n$. （3分）

充分性. 因 $(B^"T" A B)^"T"=B^"T" A^"T" B=B^"T" A B$，故 $B^"T" A B$ 为实对称矩阵. 若 $r(B)=n$，则线性方程组 $B bold(x)=0$ 只有零解. 从而对任意实 $n$ 维列向量 $bold(x)!=0$ 有 $B bold(x)!=0$. （4分）

又 $A$ 为正定矩阵，所以对于 $B bold(x)!=0$ 有 $(B bold(x))^"T" A(B bold(x))>0$. 于是当 $bold(x)!=0$ 时，$bold(x)^"T"(B^"T" A B)bold(x)>0$，故 $B^"T" A B$ 为正定矩阵. （6分）
]
]

#ezexam.question(label: n => [1999 数三 10])[
设 $A$ 为 $m times n$ 实矩阵，$E$ 为 $n$ 阶单位矩阵. 已知矩阵 $B=lambda E+A^T A$，试证：当 $lambda>0$ 时，矩阵 $B$ 为正定矩阵.
#ezexam.solution(show-number: false)[
因为
$ B^T=(lambda E+A^T A)^T=lambda E+A^T A=B, quad "（2分）" $
所以 $B$ 为 $n$ 阶对称矩阵. 对于任意的实 $n$ 维向量 $x$，有
$ x^T B x&=x^T (lambda E+A^T A)x \
&=lambda x^T x+x^T A^T A x \
&=lambda x^T x+(A x)^T (A x). quad "（4分）" $
当 $x!=0$ 时，有 $x^T x>0$，$(A x)^T (A x)>=0$. 因此，当 $lambda>0$ 时，对任意的 $x!=0$，有
$ x^T B x=lambda x^T x+(A x)^T A x>0, $
即 $B$ 为正定矩阵. （7分）
]
]

#ezexam.question(label: n => [2000 数三 10])[
设有 $n$ 元实二次型
$ f(x_1,x_2,dots,x_n)=(x_1+a_1 x_2)^2+(x_2+a_2 x_3)^2+dots+(x_(n-1)+a_(n-1)x_n)^2+(x_n+a_n x_1)^2, $
其中 $a_i$（$i=1,2,dots,n$）为实数. 试问：当 $a_1,a_2,dots,a_n$ 满足何种条件时，二次型 $f(x_1,x_2,dots,x_n)$ 为正定二次型.
#ezexam.solution(show-number: false)[
由题设条件知，对于任意的 $x_1,x_2,dots,x_n$，有
$ f(x_1,x_2,dots,x_n)>=0, $
其中等号成立当且仅当
$ cases(x_1+a_1 x_2=0,x_2+a_2 x_3=0,dots,x_(n-1)+a_(n-1)x_n=0,x_n+a_n x_1=0). quad "（1）" quad "（2分）" $
方程组（1）仅有零解的充分必要条件是其系数行列式
$ mat(delim:"|",1,a_1,0,dots,0,0;0,1,a_2,dots,0,0;dots.v,dots.v,dots.v,,dots.v,dots.v;0,0,0,dots,1,a_(n-1);a_n,0,0,dots,0,1)=1+(-1)^(n+1)a_1 a_2 dots a_n!=0. quad "（6分）" $
所以，当 $1+(-1)^(n+1)a_1 a_2 dots a_n!=0$ 时，对于任意的不全为零的 $x_1,x_2,dots,x_n$，有
$ f(x_1,x_2,dots,x_n)>0, quad "（8分）" $
即当 $a_1 a_2 dots a_n!=(-1)^n$ 时，二次型 $f(x_1,x_2,dots,x_n)$ 为正定二次型. （9分）
]
]

#ezexam.question(label: n => [2001 数一 2（4）])[
设 $A=mat(1,1,1,1;1,1,1,1;1,1,1,1;1,1,1,1)$，$B=mat(4,0,0,0;0,0,0,0;0,0,0,0;0,0,0,0)$，则 $A$ 与 $B$（　）.
#choices[合同且相似.][合同但不相似.][不合同但相似.][不合同且不相似.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2001 数三 10])[
设 $A$ 为 $n$ 阶实对称矩阵，秩 $(A)=n$，$A_(i j)$ 是 $A=(a_(i j))_(n times n)$ 中元素 $a_(i j)$ 的代数余子式（$i,j=1,2,dots,n$），二次型
$ f(x_1,x_2,dots,x_n)=sum_(i=1)^n sum_(j=1)^n A_(i j)/|A| x_i x_j. $
（1）记 $X=(x_1,x_2,dots,x_n)^T$，把 $f(x_1,x_2,dots,x_n)$ 写成矩阵形式，并证明二次型 $f(X)$ 的矩阵为 $A^(-1)$；

（2）二次型 $g(X)=X^T A X$ 与 $f(X)$ 的规范形是否相同？说明理由.
#ezexam.solution(show-number: false)[
*解法1* （1）二次型 $f(x_1,x_2,dots,x_n)$ 的矩阵形式为
$ f(X)=(x_1,x_2,dots,x_n)1/|A| mat(A_11,A_21,dots,A_(n 1);A_12,A_22,dots,A_(n 2);dots.v,dots.v,,dots.v;A_(1n),A_(2n),dots,A_(n n))mat(x_1;x_2;dots.v;x_n). $
因秩 $(A)=n$，故 $A$ 可逆，且 $A^(-1)=1/|A| A^*$. 从而 $(A^(-1))^T=(A^T)^(-1)=A^(-1)$. 故 $A^(-1)$ 也是实对称矩阵，因此二次型 $f(X)$ 的矩阵为 $A^(-1)$.

（2）因为
$ (A^(-1))^T A A^(-1)=(A^T)^(-1)E=A^(-1), $
所以 $A$ 与 $A^(-1)$ 合同，于是 $g(X)=X^T A X$ 与 $f(X)$ 有相同的规范形.

*解法2* （1）同解法1.

（2）对二次型 $g(X)=X^T A X$ 作可逆线性变换 $X=A^(-1)Y$，其中 $Y=(y_1,y_2,dots,y_n)^T$，
$ g(X)=X^T A X &=(A^(-1)Y)^T A(A^(-1)Y) \
&=Y^T (A^(-1))^T A A^(-1)Y \
&=Y^T (A^T)^(-1)A A^(-1)Y \
&=Y^T A^(-1)Y. $
由此得知 $A$ 与 $A^(-1)$ 合同. 于是 $f(X)$ 与 $g(X)$ 必有相同的规范形.
]
]

#ezexam.question(label: n => [2002 数一 1（4）])[
已知实二次型 $f(x_1,x_2,x_3)=a(x_1^2+x_2^2+x_3^2)+4x_1 x_2+4x_1 x_3+4x_2 x_3$ 经正交变换 $x=P y$ 可化成标准形 $f=6y_1^2$，则 $a=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2002 数三 10])[
设 $A$ 为三阶实对称矩阵，且满足条件 $A^2+2A=O$，已知 $A$ 的秩 $r(A)=2$.

（1）求 $A$ 的全部特征值；

（2）当 $k$ 为何值时，矩阵 $A+k E$ 为正定矩阵，其中 $E$ 为三阶单位矩阵.
#ezexam.solution(show-number: false)[
*解法1* （1）设 $lambda$ 为 $A$ 的一个特征值，对应的特征向量为 $alpha$，则
$ A alpha=lambda alpha, (alpha!=0), quad A^2 alpha=lambda^2 alpha. $
于是 $(A^2+2A)alpha=(lambda^2+2lambda)alpha$. 由条件 $A^2+2A=O$ 推知 $(lambda^2+2lambda)alpha=0$. 又由于 $alpha!=0$，故有 $lambda^2+2lambda=0$，解得 $lambda=-2,lambda=0$. 因为实对称矩阵 $A$ 必可对角化，且 $r(A)=2$，所以
$ A~mat(-2,,;,-2,;,,0)=Lambda. $
因此，矩阵 $A$ 的全部特征值为 $lambda_1=lambda_2=-2,lambda_3=0$.

（2）矩阵 $A+k E$ 仍为实对称矩阵，由（1）知，$A+k E$ 的全部特征值为 $-2+k,-2+k,k$. 于是，当 $k>2$ 时，矩阵 $A+k E$ 的全部特征值大于零. 因此，矩阵 $A+k E$ 为正定矩阵.

*解法2* （1）同解法1.

（2）实对称矩阵必可对角化，故存在可逆矩阵 $P$，使得 $P^(-1)A P=Lambda,A=P Lambda P^(-1)$. 于是
$ A+k E=P Lambda P^(-1)+k P P^(-1)=P(Lambda+k E)P^(-1), $
所以 $A+k E~Lambda+k E$. 而 $Lambda+k E=mat(k-2,,;,k-2,;,,k)$.

$A+k E$ 为正定矩阵，只需其顺序主子式均大于0，即 $k$ 需满足 $k-2>0,(k-2)^2>0,(k-2)^2 k>0$. 因此，当 $k>2$ 时，矩阵 $A+k E$ 为正定矩阵.
]
]

#ezexam.question(label: n => [2003 数三 10])[
设二次型 $f(x_1,x_2,x_3)=X^T A X=a x_1^2+2x_2^2-2x_3^2+2b x_1 x_3 (b>0)$，其中二次型的矩阵 $A$ 的特征值之和为1，特征值之积为 $-12$.

（1）求 $a,b$ 的值；

（2）利用正交变换将二次型 $f$ 化为标准形，并写出所用的正交变换和对应的正交矩阵.
#ezexam.solution(show-number: false)[
解法1 （1）二次型 $f$ 的矩阵为
$ A=mat(a,0,b;0,2,0;b,0,-2). $
设 $A$ 的特征值为 $lambda_i (i=1,2,3)$. 由题设，有
$ lambda_1+lambda_2+lambda_3=a+2+(-2)=1, $
$ lambda_1 lambda_2 lambda_3=mat(delim:"|",a,0,b;0,2,0;b,0,-2)=-4a-2b^2=-12. $
解得 $a=1,b=2$.

（2）由矩阵 $A$ 的特征多项式
$ |lambda E-A|=mat(delim:"|",lambda-1,0,-2;0,lambda-2,0;-2,0,lambda+2)=(lambda-2)^2 (lambda+3), $
得 $A$ 的特征值 $lambda_1=lambda_2=2,lambda_3=-3$. 对于 $lambda_1=lambda_2=2$，解齐次线性方程组 $(2E-A)X=0$，得其基础解系
$ xi_1=(2,0,1)^T,xi_2=(0,1,0)^T. $
对于 $lambda_3=-3$，解齐次线性方程组 $(-3E-A)X=0$，得其基础解系
$ xi_3=(1,0,-2)^T. $
由于 $xi_1,xi_2,xi_3$ 已是正交向量组，为得到规范正交向量组，只需将 $xi_1,xi_2,xi_3$ 单位化，由此得
$ eta_1=(2/sqrt(5),0,1/sqrt(5))^T,eta_2=(0,1,0)^T,eta_3=(1/sqrt(5),0,-2/sqrt(5))^T. $
令矩阵
$ Q=(eta_1,eta_2,eta_3)=mat(2/sqrt(5),0,1/sqrt(5);0,1,0;1/sqrt(5),0,-2/sqrt(5)), $
则 $Q$ 为正交矩阵. 在正交变换 $X=Q Y$ 下，有
$ Q^T A Q=mat(2,0,0;0,2,0;0,0,-3), $
且二次型的标准形为
$ f=2y_1^2+2y_2^2-3y_3^2. $
解法2 （1）二次型 $f$ 的矩阵为
$ A=mat(a,0,b;0,2,0;b,0,-2), $
$A$ 的特征多项式为
$ |lambda E-A|&=mat(delim:"|",lambda-a,0,-b;0,lambda-2,0;-b,0,lambda+2) \
&=(lambda-2)[lambda^2-(a-2)lambda-(2a+b^2)]. $
设 $A$ 的特征值为 $lambda_1,lambda_2,lambda_3$，则 $lambda_1=2,lambda_2+lambda_3=a-2,lambda_2 lambda_3=-(2a+b^2)$. 由题设得
$ lambda_1+lambda_2+lambda_3=2+(a-2)=1, \
 lambda_1 lambda_2 lambda_3=-2(2a+b^2)=-12. $
解得 $a=1,b=2$.

（2）由（1），可得 $A$ 的特征值为
$ lambda_1=lambda_2=2,lambda_3=-3. $
以下可参见解法1.
]
]

#ezexam.question(label: n => [2004 数三 4])[
二次型 $f(x_1,x_2,x_3)=(x_1+x_2)^2+(x_2-x_3)^2+(x_3+x_1)^2$ 的秩为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2005 数一 20])[
已知二次型 $f(x_1,x_2,x_3)=(1-a)x_1^2+(1-a)x_2^2+2x_3^2+2(1+a)x_1 x_2$ 的秩为2.

（Ⅰ）求 $a$ 的值；

（Ⅱ）求正交变换 $bold(x)=Q bold(y)$，把 $f(x_1,x_2,x_3)$ 化成标准形；

（Ⅲ）求方程 $f(x_1,x_2,x_3)=0$ 的解.
#ezexam.solution(show-number: false)[
解　（Ⅰ）由于二次型 $f$ 的秩为2，对应的矩阵 $A=mat(1-a,1+a,0;1+a,1-a,0;0,0,2)$ 的秩为2，所以有
$ mat(delim:"|",1-a,1+a;1+a,1-a)=-4a=0, $
得 $a=0$.
（Ⅱ）当 $a=0$ 时，$A=mat(1,1,0;1,1,0;0,0,2)$，
$ |lambda E-A|=mat(delim:"|",lambda-1,-1,0;-1,lambda-1,0;0,0,lambda-2)=(lambda-2)^2 lambda, $
可知 $A$ 的特征值为 $lambda_1=lambda_2=2,lambda_3=0$.
$A$ 的属于 $lambda_1=2$ 的线性无关的特征向量为 $eta_1=(1,1,0)^"T",eta_2=(0,0,1)^"T"$；$A$ 的属于 $lambda_3=0$ 的特征向量为 $eta_3=(-1,1,0)^"T"$. 易见 $eta_1,eta_2,eta_3$ 两两正交. 将 $eta_1,eta_2,eta_3$ 单位化得
$ bold(e)_1=1/sqrt(2)(1,1,0)^"T",quad bold(e)_2=(0,0,1)^"T",quad bold(e)_3=1/sqrt(2)(-1,1,0)^"T", $
取 $Q=(bold(e)_1,bold(e)_2,bold(e)_3)$，则 $Q$ 为正交矩阵. 令 $bold(x)=Q bold(y)$，得
$ f(x_1,x_2,x_3)=lambda_1 y_1^2+lambda_2 y_2^2+lambda_3 y_3^2=2y_1^2+2y_2^2. $
（Ⅲ）解法1　在正交变换 $bold(x)=Q bold(y)$ 下，$f(x_1,x_2,x_3)=0$ 化成 $2y_1^2+2y_2^2=0$，解之得 $y_1=y_2=0$，从而
$ bold(x)=Q mat(0;0;y_3)=(bold(e)_1,bold(e)_2,bold(e)_3)mat(0;0;y_3)=y_3 bold(e)_3=k(-1,1,0)^"T", $
其中 $k$ 为任意常数. 解法2　由于 $f(x_1,x_2,x_3)=x_1^2+x_2^2+2x_3^2+2x_1 x_2=(x_1+x_2)^2+2x_3^2=0$，所以 $cases(x_1+x_2=0,x_3=0)$，其通解为 $bold(x)=k(-1,1,0)^"T"$，其中 $k$ 为任意常数.
]
]

#ezexam.question(label: n => [2005 数三 21])[
设 $D=mat(A,C;C^T,B)$ 为正定矩阵，其中 $A,B$ 分别为 $m$ 阶、$n$ 阶对称矩阵，$C$ 为 $m times n$ 阶矩阵.

（Ⅰ）计算 $P^T D P$，其中 $P=mat(E_m,-A^(-1)C;O,E_n)$；

（Ⅱ）利用（Ⅰ）的结果判断矩阵 $B-C^T A^(-1)C$ 是否为正定矩阵，并证明你的结论.
#ezexam.solution(show-number: false)[
（Ⅰ）因 $P^T=mat(E_m,O;-C^T A^(-1),E_n)$，有
$ P^T D P=mat(E_m,O;-C^T A^(-1),E_n)mat(A,C;C^T,B)mat(E_m,-A^(-1)C;O,E_n) \
=mat(A,C;O,B-C^T A^(-1)C)mat(E_m,-A^(-1)C;O,E_n) \
=mat(A,O;O,B-C^T A^(-1)C). $
（Ⅱ）矩阵 $B-C^T A^(-1)C$ 是正定矩阵. 由（Ⅰ）的结果可知，矩阵 $D$ 合同于矩阵 $M=mat(A,O;O,B-C^T A^(-1)C)$. 又 $D$ 为正定矩阵，可知矩阵 $M$ 为正定矩阵. 因矩阵 $M$ 为对称矩阵，故 $B-C^T A^(-1)C$ 为对称矩阵. 对 $X=underbrace((0,0,dots,0),m)^T$ 及任意的 $Y=(y_1,y_2,dots,y_n)^T!=bold(0)$，有
$ (X^T,Y^T)mat(A,O;O,B-C^T A^(-1)C)mat(X;Y)>0, $
即 $Y^T(B-C^T A^(-1)C)Y>0$. 故 $B-C^T A^(-1)C$ 为正定矩阵.
]
]

#ezexam.question(label: n => [2007 数一 8、数二 10、数三 8、数四 8])[
设矩阵 $A=mat(2,-1,-1;-1,2,-1;-1,-1,2),B=mat(1,0,0;0,1,0;0,0,0)$，则 $A$ 与 $B$
#choices[合同，且相似.][合同，但不相似.][不合同，但相似.][既不合同，也不相似.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2008 数一 6])[
设 $A$ 为3阶实对称矩阵，如果二次曲面方程
$ (x,y,z)A mat(x;y;z)=1 $
在正交变换下的标准方程的图形如下图所示，则 $A$ 的正特征值的个数为（　）.
#import "@preview/cetz:0.5.2": canvas, draw
#canvas({
 import draw: *
 line((-3.1,0),(3.1,0),mark:(end:"stealth"))
 line((0,-1.7),(0,1.9),mark:(end:"stealth"))
 line((-1.8,-1.4),(1.5,1.3),mark:(end:"stealth"))
 for s in (-1,1) {
  bezier((s*2.3,1.25),(s*0.85,0),(s*1.5,1.15),(s*0.85,0.4))
  bezier((s*0.85,0),(s*2.3,-1.25),(s*0.85,-0.4),(s*1.5,-1.15))
  bezier((s*2.3,-1.25),(s*2.3,1.25),(s*2.85,-0.95),(s*2.85,0.95))
  bezier((s*2.3,1.25),(s*2.3,-1.25),(s*1.8,0.95),(s*1.8,-0.95),stroke:(dash:"dashed"))
  line((s*2.3,-1.25),(s*2.3,1.25),stroke:(dash:"dashed"))
 }
 content((3.1,0.15),$x'$);content((0.2,1.9),$z'$);content((1.5,1.5),$y'$);content((0.2,-0.2),$O$)
})
#choices([0], [1], [2], [3])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2008 数二 8、数三 6、数四 6])[
设 $A=mat(1,2;2,1)$，则在实数域上与 $A$ 合同的矩阵为（　）.
#choices([$mat(-2,1;1,-2)$], [$mat(2,-1;-1,2)$], [$mat(2,1;1,2)$], [$mat(1,-2;-2,1)$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2009 数一 21、数二 23、数三 21])[
设二次型 $f(x_1,x_2,x_3)=a x_1^2+a x_2^2+(a-1)x_3^2+2x_1 x_3-2x_2 x_3$.

（Ⅰ）求二次型 $f$ 的矩阵的所有特征值；

（Ⅱ）若二次型 $f$ 的规范形为 $y_1^2+y_2^2$，求 $a$ 的值.
#ezexam.solution(show-number: false)[
（Ⅰ）解　二次型 $f$ 的矩阵 $A=mat(a,0,1;0,a,-1;1,-1,a-1)$. 由于
$ |lambda E-A|=det(lambda-a,0,-1;0,lambda-a,1;-1,1,lambda-a+1) \
=(lambda-a)(lambda-(a+1))(lambda-(a-2)), $
所以 $A$ 的特征值为 $lambda_1=a,lambda_2=a+1,lambda_3=a-2$.

（Ⅱ）解法1　由于 $f$ 的规范形为 $y_1^2+y_2^2$，所以 $A$ 合同于 $mat(1,0,0;0,1,0;0,0,0)$，其秩为2，故 $|A|=lambda_1 lambda_2 lambda_3=0$，于是 $a=0$ 或 $a=-1$ 或 $a=2$. 当 $a=0$ 时，$lambda_1=0,lambda_2=1,lambda_3=-2$，此时 $f$ 的规范形为 $y_1^2-y_2^2$，不合题意. 当 $a=-1$ 时，$lambda_1=-1,lambda_2=0,lambda_3=-3$，此时 $f$ 的规范形为 $-y_1^2-y_2^2$，不合题意. 当 $a=2$ 时，$lambda_1=2,lambda_2=3,lambda_3=0$，此时 $f$ 的规范形为 $y_1^2+y_2^2$. 综上可知，$a=2$. 解法2　由于 $f$ 的规范形为 $y_1^2+y_2^2$，所以 $A$ 的特征值有2个为正数，1个为零. 又 $a-2<a<a+1$，所以 $a=2$.
]
]

#ezexam.question(label: n => [2010 数一 21])[
已知二次型 $f(x_1,x_2,x_3)=bold(x)^T A bold(x)$ 在正交变换 $bold(x)=Q bold(y)$ 下的标准形为 $y_1^2+y_2^2$，且 $Q$ 的第3列为 $(sqrt(2)/2,0,sqrt(2)/2)^T$.

（Ⅰ）求矩阵 $A$；

（Ⅱ）证明 $A+E$ 为正定矩阵，其中 $E$ 为3阶单位矩阵.
#ezexam.solution(show-number: false)[
解　（Ⅰ）由题设，$A$ 的特征值为1，1，0，且 $(1,0,1)^T$ 为 $A$ 的属于特征值0的一个特征向量. 设 $(x_1,x_2,x_3)^T$ 为 $A$ 的属于特征值1的特征向量，因为 $A$ 的属于不同特征值的特征向量正交，所以 $(x_1,x_2,x_3)mat(1;0;1)=0$，即 $x_1+x_3=0$. 取 $(sqrt(2)/2,0,-sqrt(2)/2)^T,(0,1,0)^T$ 为 $A$ 的属于特征值1的两个正交的单位特征向量. 令 $Q=mat(sqrt(2)/2,0,sqrt(2)/2;0,1,0;-sqrt(2)/2,0,sqrt(2)/2)$，则有 $Q^T A Q=mat(1,0,0;0,1,0;0,0,0)$，故
$ A=Q mat(1,0,0;0,1,0;0,0,0)Q^T=1/2 mat(1,0,-1;0,2,0;-1,0,1). $
（Ⅱ）由（Ⅰ）知 $A$ 的特征值为1，1，0，于是 $A+E$ 的特征值为2，2，1，又 $A+E$ 为实对称矩阵，故 $A+E$ 为正定矩阵.
]
]

#ezexam.question(label: n => [2011 数一 13])[
若二次曲面的方程 $x^2+3y^2+z^2+2a x y+2x z+2y z=4$ 经正交变换化为 $y_1^2+4z_1^2=4$，则 $a=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
1.
]
]

#ezexam.question(label: n => [2011 数三 13])[
设二次型 $f(x_1,x_2,x_3)=x^T A x$ 的秩为1，$A$ 的各行元素之和为3，则 $f$ 在正交变换 $x=Q y$ 下的标准形为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$3y_1^2$.
]
]

#ezexam.question(label: n => [2011 数二 14])[
二次型 $f(x_1,x_2,x_3)=x_1^2+3x_2^2+x_3^2+2x_1 x_2+2x_1 x_3+2x_2 x_3$，则 $f$ 的正惯性指数为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2012 数一 21、数二 23、数三 21])[
已知 $A=mat(1,0,1;0,1,1;-1,0,a;0,a,-1)$，二次型 $f(x_1,x_2,x_3)=x^T(A^T A)x$ 的秩为2.

（Ⅰ）求实数 $a$ 的值；

（Ⅱ）求正交变换 $x=Q y$ 将 $f$ 化为标准形.
#ezexam.solution(show-number: false)[
解　（Ⅰ）因为 $r(A^T A)=r(A)$，对 $A$ 施以初等行变换
$ A=mat(1,0,1;0,1,1;-1,0,a;0,a,-1) arrow.r mat(1,0,1;0,1,1;0,0,a+1;0,0,0), $
所以当 $a=-1$ 时，$r(A)=2$.

（Ⅱ）由于 $a=-1$，所以 $A^T A=mat(2,0,2;0,2,2;2,2,4)$. 矩阵 $A^T A$ 的特征多项式为
$ |lambda E-A^T A|=lr(|mat(lambda-2,0,-2;0,lambda-2,-2;-2,-2,lambda-4)|)=lambda(lambda-2)(lambda-6), $
于是 $A^T A$ 的特征值为 $lambda_1=2,lambda_2=6,lambda_3=0$. 当 $lambda_1=2$ 时，由方程组 $(2E-A^T A)x=0$，可得属于2的一个单位特征向量 $1/sqrt(2)mat(1;-1;0)$；
当 $lambda_2=6$ 时，由方程组 $(6E-A^T A)x=0$，可得属于6的一个单位特征向量 $1/sqrt(6)mat(1;1;2)$；
当 $lambda_3=0$ 时，由方程组 $A^T A x=0$，可得属于0的一个单位特征向量 $1/sqrt(3)mat(1;1;-1)$. 令 $Q=mat(1/sqrt(2),1/sqrt(6),1/sqrt(3);-1/sqrt(2),1/sqrt(6),1/sqrt(3);0,2/sqrt(6),-1/sqrt(3))$，则 $f$ 在正交变换 $x=Q y$ 下的标准形为 $f=2y_1^2+6y_2^2$.
]
]

#ezexam.question(label: n => [2013 数一 21])[
设二次型 $f(x_1,x_2,x_3)=2(a_1 x_1+a_2 x_2+a_3 x_3)^2+(b_1 x_1+b_2 x_2+b_3 x_3)^2$，记 $alpha=(a_1,a_2,a_3)^T,beta=(b_1,b_2,b_3)^T$.

（Ⅰ）证明二次型 $f$ 的矩阵为 $A=2alpha alpha^T+beta beta^T$；

（Ⅱ）若 $alpha,beta$ 为正交单位向量，求二次型 $f$ 的标准形.
#ezexam.solution(show-number: false)[
（Ⅰ）记 $x=(x_1,x_2,x_3)^T$，则
$ f&=2(x^T alpha)(alpha^T x)+(x^T beta)(beta^T x) \
&=2x^T alpha alpha^T x+x^T beta beta^T x \
&=x^T(2alpha alpha^T+beta beta^T)x. $
由于 $2alpha alpha^T+beta beta^T$ 为对称矩阵，故二次型 $f$ 的矩阵为 $A=2alpha alpha^T+beta beta^T$.

（Ⅱ）由 $alpha^T alpha=beta^T beta=1,alpha^T beta=0$ 得
$ A alpha=2alpha,quad A beta=beta. $
所以 $A$ 的两个特征值为2和1. 又
$ "r"(A)<="r"(2alpha alpha^T)+"r"(beta beta^T)<=2, $
故 $A$ 的另一个特征值为0. 因此二次型 $f$ 的标准形为
$ 2y_1^2+y_2^2. $
]
]

#ezexam.question(label: n => [2013 数二 23、数三 21])[
设二次型 $f(x_1,x_2,x_3)=2(a_1 x_1+a_2 x_2+a_3 x_3)^2+(b_1 x_1+b_2 x_2+b_3 x_3)^2$，记 $alpha=(a_1,a_2,a_3)^T,beta=(b_1,b_2,b_3)^T$.

（Ⅰ）证明二次型 $f$ 的矩阵为 $A=2alpha alpha^T+beta beta^T$；

（Ⅱ）若 $alpha,beta$ 为正交单位向量，证明 $f$ 在正交变换下的标准形为 $2y_1^2+y_2^2$.
#ezexam.solution(show-number: false)[
（Ⅰ）记 $x=(x_1,x_2,x_3)^T$，则
$ f&=2(x^T alpha)(alpha^T x)+(x^T beta)(beta^T x) \
&=2x^T alpha alpha^T x+x^T beta beta^T x \
&=x^T(2alpha alpha^T+beta beta^T)x. $
由于 $2alpha alpha^T+beta beta^T$ 为对称矩阵，故二次型 $f$ 的矩阵为 $A=2alpha alpha^T+beta beta^T$.

（Ⅱ）由 $alpha^T alpha=beta^T beta=1,alpha^T beta=0$ 得
$ A alpha=2alpha,quad A beta=beta. $
所以 $A$ 的两个特征值为2和1. 又
$ "r"(A)<="r"(2alpha alpha^T)+"r"(beta beta^T)<=2, $
故 $A$ 的另一个特征值为0. 因此二次型 $f$ 的标准形为
$ 2y_1^2+y_2^2. $
]
]

#ezexam.question(label: n => [2014 数一 13、数二 14、数三 13])[
设二次型 $f(x_1,x_2,x_3)=x_1^2-x_2^2+2a x_1 x_3+4x_2 x_3$ 的负惯性指数为1，则 $a$ 的取值范围是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$[-2,2]$.
]
]

#ezexam.question(label: n => [2015 数一 6、数二 8、数三 6])[
设二次型 $f(x_1,x_2,x_3)$ 在正交变换 $x=P y$ 下的标准形为 $2y_1^2+y_2^2-y_3^2$，其中 $P=(e_1,e_2,e_3)$. 若 $Q=(e_1,-e_3,e_2)$，则 $f(x_1,x_2,x_3)$ 在正交变换 $x=Q y$ 下的标准形为
#choices([$2y_1^2-y_2^2+y_3^2$.], [$2y_1^2+y_2^2-y_3^2$.], [$2y_1^2-y_2^2-y_3^2$.], [$2y_1^2+y_2^2+y_3^2$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2016 数一 6])[
设二次型 $f(x_1,x_2,x_3)=x_1^2+x_2^2+x_3^2+4x_1 x_2+4x_1 x_3+4x_2 x_3$，则 $f(x_1,x_2,x_3)=2$ 在空间直角坐标下表示的二次曲面为
#choices([单叶双曲面.], [双叶双曲面.], [椭球面.], [柱面.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2016 数二 8、数三 6])[
设二次型 $f(x_1,x_2,x_3)=a(x_1^2+x_2^2+x_3^2)+2x_1 x_2+2x_2 x_3+2x_1 x_3$ 的正、负惯性指数分别为1、2，则（　）.
#choices([$a>1$],[$a<-2$],[$-2<a<1$],[$a=1$ 或 $a=-2$])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2017 数一 21、数二 23、数三 21])[
设二次型 $f(x_1,x_2,x_3)=2x_1^2-x_2^2+a x_3^2+2x_1 x_2-8x_1 x_3+2x_2 x_3$ 在正交变换 $x=Q y$ 下的标准形为 $lambda_1 y_1^2+lambda_2 y_2^2$，求 $a$ 的值及一个正交矩阵 $Q$.
#ezexam.solution(show-number: false)[
解　二次型 $f$ 的矩阵为 $A=mat(2,1,-4;1,-1,1;-4,1,a)$. 由题设知 $abs(A)=0$. 又 $abs(A)=6-3a$，于是 $a=2$. 矩阵 $A$ 的特征多项式为 $abs(lambda E-A)=lambda(lambda+3)(lambda-6)$，所以特征值为 $-3,6,0$. 不妨设 $lambda_1=-3$，$lambda_2=6$，$lambda_3=0$. 矩阵 $A$ 属于特征值 $lambda_1=-3$ 的单位特征向量为 $beta_1=1/sqrt(3)(1,-1,1)^T$；
属于特征值 $lambda_2=6$ 的单位特征向量为 $beta_2=1/sqrt(2)(-1,0,1)^T$；
属于特征值 $lambda_3=0$ 的单位特征向量为 $beta_3=1/sqrt(6)(1,2,1)^T$. 故所求的一个正交矩阵为
$ Q=(beta_1,beta_2,beta_3)=mat(1/sqrt(3),-1/sqrt(2),1/sqrt(6);-1/sqrt(3),0,2/sqrt(6);1/sqrt(3),1/sqrt(2),1/sqrt(6)). $
]
]

#ezexam.question(label: n => [2018 数一 20、数二 22、数三 20])[
设实二次型 $f(x_1,x_2,x_3)=(x_1-x_2+x_3)^2+(x_2+x_3)^2+(x_1+a x_3)^2$，其中 $a$ 是参数.

（Ⅰ）求 $f(x_1,x_2,x_3)=0$ 的解；

（Ⅱ）求 $f(x_1,x_2,x_3)$ 的规范形.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$f(x_1,x_2,x_3)=0$ 当且仅当
$ cases(x_1-x_2+x_3=0,x_2+x_3=0,x_1+a x_3=0). $
对方程组的系数矩阵施以初等行变换得
$ mat(1,-1,1;0,1,1;1,0,a) arrow mat(1,0,2;0,1,1;0,0,a-2). $
当 $a!=2$ 时，方程组只有零解，故 $f(x_1,x_2,x_3)=0$ 的解为 $bold(x)=0$. 当 $a=2$ 时，方程组有无穷多解，通解为 $bold(x)=k mat(-2;-1;1)$，$k$ 为任意常数，故 $f(x_1,x_2,x_3)=0$ 的解是 $bold(x)=k mat(-2;-1;1)$，$k$ 为任意常数.

（Ⅱ）由（Ⅰ）知当 $a!=2$ 时，$f(x_1,x_2,x_3)$ 正定，$f(x_1,x_2,x_3)$ 的规范形为 $y_1^2+y_2^2+y_3^2$. 当 $a=2$ 时，
$ f(x_1,x_2,x_3)=2x_1^2+2x_2^2+6x_3^2-2x_1 x_2+6x_1 x_3 \
 =2(x_1-1/2 x_2+3/2 x_3)^2+3/2 (x_2+x_3)^2, $
所以 $f(x_1,x_2,x_3)$ 的规范形为 $y_1^2+y_2^2$.
]
]

#ezexam.question(label: n => [2019 数一 5、数二 8、数三 6])[
设 $A$ 是3阶实对称矩阵，$E$ 是3阶单位矩阵. 若 $A^2+A=2E$，且 $abs(A)=4$，则二次型 $bold(x)^T A bold(x)$ 的规范形为（　）.
#choices([$y_1^2+y_2^2+y_3^2$.],[$y_1^2+y_2^2-y_3^2$.],[$y_1^2-y_2^2-y_3^2$.],[$-y_1^2-y_2^2-y_3^2$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2020 数一 20、数三 20])[
设二次型 $f(x_1,x_2)=x_1^2-4x_1 x_2+4x_2^2$ 经正交变换 $mat(x_1;x_2)=Q mat(y_1;y_2)$ 化为二次型 $g(y_1,y_2)=a y_1^2+4y_1 y_2+b y_2^2$，其中 $a>=b$.

（1）求 $a,b$ 的值；

（2）求正交矩阵 $Q$.
#ezexam.solution(show-number: false)[
（1）两二次型矩阵为 $A=mat(1,-2;-2,4)$、$B=mat(a,2;2,b)$. 由 $Q^T A Q=B$，得 $a+b=5,a b-4=0$. 再由 $a>=b$，解得 $a=4,b=1$.

（2）两矩阵的特征值均为0、5. 分别取单位特征向量组成正交矩阵
$ Q_1=1/sqrt(5)mat(2,1;1,-2), quad Q_2=1/sqrt(5)mat(1,2;-2,1). $
有 $Q_1^T A Q_1=Q_2^T B Q_2=op("diag")(0,5)$. 因此所求矩阵可取
$ Q=Q_1 Q_2^T=1/5 mat(4,-3;-3,-4). $
]
]

#ezexam.question(label: n => [2020 数二 22])[
设二次型 $f(x_1,x_2,x_3)=x_1^2+x_2^2+x_3^2+2a x_1 x_2+2a x_1 x_3+2a x_2 x_3$ 经可逆线性变换 $mat(x_1;x_2;x_3)=P mat(y_1;y_2;y_3)$ 化为二次型 $g(y_1,y_2,y_3)=y_1^2+y_2^2+4y_3^2+2y_1 y_2$.

（1）求 $a$ 的值；

（2）求可逆矩阵 $P$.
#ezexam.solution(show-number: false)[
（1）两二次型的矩阵为 $A=mat(1,a,a;a,1,a;a,a,1)$、$B=mat(1,1,0;1,1,0;0,0,4)$. 由合同关系，$r(A)=r(B)=2$，故 $det A=(2a+1)(a-1)^2=0$. $a=1$ 时秩为1，应舍去；故 $a=-1/2$.

（2）配方得
$ f=(x_1-x_2/2-x_3/2)^2+3/4(x_2-x_3)^2. $
记 $bold(z)=C bold(x)$，其中 $C=mat(1,-1/2,-1/2;0,sqrt(3)/2,-sqrt(3)/2;0,0,1)$；又令 $bold(z)=D bold(y)$，其中 $D=mat(1,1,0;0,0,2;0,1,0)$，有 $g=z_1^2+z_2^2$. 因而可取
$ P=C^(-1)D=mat(1,2,2/sqrt(3);0,1,4/sqrt(3);0,1,0), $
从而 $bold(x)=P bold(y)$ 时 $f=g$.
]
]

#ezexam.question(label: n => [2021 数一 5、数二 8、数三 5])[
二次型 $f(x_1,x_2,x_3)=(x_1+x_2)^2+(x_2+x_3)^2-(x_3-x_1)^2$ 的正惯性指数与负惯性指数依次为（　）.
#choices([$2,0$.],[$1,1$.],[$2,1$.],[$1,2$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2021 数一 21])[
设矩阵 $A=mat(a,1,-1;1,a,-1;-1,-1,a)$.

（1）求正交矩阵 $P$，使 $P^T A P$ 为对角矩阵；

（2）求正定矩阵 $C$，使 $C^2=(a+3)E-A$，其中 $E$ 为3阶单位矩阵.
#ezexam.solution(show-number: false)[
（1）特征多项式为 $(lambda-a+1)^2(lambda-a-2)$，特征值为 $a-1,a-1,a+2$. 对应单位正交特征向量可取
$ bold(eta)_1=(-sqrt(2)/2,sqrt(2)/2,0)^T, $
$ bold(eta)_2=(sqrt(6)/6,sqrt(6)/6,sqrt(6)/3)^T, $
$ bold(eta)_3=(-sqrt(3)/3,-sqrt(3)/3,sqrt(3)/3)^T. $
令 $P=(bold(eta)_1,bold(eta)_2,bold(eta)_3)$，则 $P$ 正交，且 $P^T A P=op("diag")(a-1,a-1,a+2)$.

（2）由（1），$(a+3)E-A=P op("diag")(4,4,1)P^T$. 取
$ C=P op("diag")(2,2,1)P^T=mat(5/3,-1/3,1/3;-1/3,5/3,1/3;1/3,1/3,5/3), $
即有 $C^2=(a+3)E-A$，且 $C$ 正定.
]
]

#ezexam.question(label: n => [2022 数一 21])[
已知二次型 $f(x_1,x_2,x_3)=sum_(i=1)^3 sum_(j=1)^3 i j x_i x_j$.

（1）写出对应矩阵；

（2）求正交变换 $bold(x)=Q bold(y)$ 将二次型化为标准形；

（3）求 $f(x_1,x_2,x_3)=0$ 的解.
#ezexam.solution(show-number: false)[
分析　本题考查二次型、特征值与特征向量、正交变换及施密特正交化. 解　（1）对应矩阵 $A=mat(1,2,3;2,4,6;3,6,9)$.

（2）$abs(lambda E-A)=lambda^2(lambda-14)$，所以特征值为14、0、0. 对应14的单位特征向量为 $bold(eta)_1=(1,2,3)^"T"/sqrt(14)$. 对应0的两个线性无关特征向量可取 $(-2,1,0)^"T"$、$(-3,0,1)^"T"$，正交规范化后为
$ bold(eta)_2=(-2,1,0)^"T"/sqrt(5)，quad bold(eta)_3=(-3,-6,5)^"T"/sqrt(70). $
令
$ Q=mat(1/sqrt(14),-2/sqrt(5),-3/sqrt(70);2/sqrt(14),1/sqrt(5),-6/sqrt(70);3/sqrt(14),0,5/sqrt(70))， $
则 $Q^"T" A Q=op("diag")(14,0,0)$，标准形为 $14y_1^2$.

（3）由标准形知 $y_1=0$，即 $x_1+2x_2+3x_3=0$. 解为 $bold(x)=k_1(-2,1,0)^"T"+k_2(-3,0,1)^"T"$，其中 $k_1,k_2$ 为任意常数. 典型错误　从求和表达式写矩阵时弄错交叉项；特征值或特征向量计算错误；没有正交规范化；列向量与对角特征值次序不对应. 一般不能由 $bold(x)^"T" A bold(x)=0$ 推出 $A bold(x)=0$，本题成立是因为 $A=(1,2,3)^"T"(1,2,3)$ 的特殊结构.
]
]

#ezexam.question(label: n => [2022 数二 22、数三 21])[
已知二次型 $f(x_1,x_2,x_3)=3x_1^2+4x_2^2+3x_3^2+2x_1 x_3$.

（1）求正交变换 $bold(x)=Q bold(y)$ 将二次型化为标准形；

（2）证明：$min_(bold(x)!=bold(0))f(bold(x))/(bold(x)^T bold(x))=2$.
#ezexam.solution(show-number: false)[
分析　本题考查二次型、正交变换、相似、特征值与特征向量.

（1）对应矩阵为 $A=mat(3,0,1;0,4,0;1,0,3)$，特征多项式为 $(lambda-2)(lambda-4)^2$. 单位正交特征向量可取
$ bold(epsilon)_1=(-1,0,1)^T/sqrt(2), quad bold(epsilon)_2=(0,1,0)^T, quad bold(epsilon)_3=(1,0,1)^T/sqrt(2). $
令 $Q=(bold(epsilon)_1,bold(epsilon)_2,bold(epsilon)_3)$，则 $Q^T A Q=op("diag")(2,4,4)$，标准形为 $2y_1^2+4y_2^2+4y_3^2$.

（2）由正交性，$f(bold(x))>=2(y_1^2+y_2^2+y_3^2)=2bold(x)^T bold(x)$. 当 $bold(x)_0=Q(1,0,0)^T$ 时等号成立，故所求最小值为2.
]
]

#ezexam.question(label: n => [2023 数一 21])[
已知二次型 $f(x_1,x_2,x_3)=x_1^2+2x_2^2+2x_3^2+2x_1 x_2-2x_1 x_3$，$g(y_1,y_2,y_3)=y_1^2+y_2^2+y_3^2+2y_2 y_3$.

（1）求可逆变换 $bold(x)=P bold(y)$ 将 $f$ 化成 $g$；

（2）是否存在正交变换 $bold(x)=Q bold(y)$ 将 $f$ 化成 $g$？
#ezexam.solution(show-number: false)[
分析　本题考查二次型及其矩阵、合同与相似、可逆变换与正交变换之间的关系，以及两个二次型相互转化的条件.

（1）配方得 $f=(x_1+x_2-x_3)^2+(x_2+x_3)^2$，$g=y_1^2+(y_2+y_3)^2$. 分别令 $bold(z)=C bold(x)$、$bold(z)=D bold(y)$，其中
$ C=mat(1,1,-1;0,1,1;0,0,1), quad D=mat(1,0,0;0,1,1;0,0,1). $
则二者均为 $z_1^2+z_2^2$，所以可取
$ P=C^(-1)D=mat(1,-1,1;0,1,0;0,0,1). $
（2）对应矩阵分别为 $A=mat(1,1,-1;1,2,0;-1,0,2)$、$B=mat(1,0,0;0,1,1;0,1,1)$，二者迹不同，不相似，故不存在这样的正交变换. 典型错误　混淆合同与相似；求可逆变换时没有用共同标准形 $z_1^2+z_2^2$ 作为过渡，而直接比较系数；用特征值和特征向量错误地求一般合同变换；初等变换没有行列同步；配方错误. 第二问只需判断，不必求出正交矩阵，可用迹不同立即排除.
]
]

#ezexam.question(label: n => [2023 数二 9、数三 6])[
二次型 $f(x_1,x_2,x_3)=(x_1+x_2)^2+(x_1+x_3)^2-4(x_2-x_3)^2$ 的规范形为（　）.
#choices([$y_1^2+y_2^2$.],[$y_1^2-y_2^2$.],[$y_1^2+y_2^2-4y_3^2$.],[$y_1^2+y_2^2-y_3^2$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2024 数三 5])[
设二次型 $f(x_1,x_2,x_3)=bold(x)^"T" A bold(x)$ 在正交变换下可化成 $y_1^2-2y_2^2+3y_3^2$，则二次型 $f$ 的矩阵 $A$ 的行列式与迹分别为（　）.
#choices([$-6,-2$.],[$6,-2$.],[$-6,2$.],[$6,2$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2024 数二 22])[
设矩阵 $A=mat(0,1,a;1,0,1)$，$B=mat(1,1;1,1;b,2)$，二次型 $f(x_1,x_2,x_3)=bold(x)^"T" B A bold(x)$. 已知方程组 $A bold(x)=bold(0)$ 的解均是 $B^"T" bold(x)=bold(0)$ 的解，但这两个方程组不同解.

（1）求 $a,b$ 的值；

（2）求正交变换 $bold(x)=Q bold(y)$ 将 $f(x_1,x_2,x_3)$ 化为标准形.
#ezexam.solution(show-number: false)[
解　（1）由已知可得 $r(mat(A;B^"T"))=r(A)=2$，$r(B)=1$，对 $mat(A;B^"T")$ 施以初等行变换可得 $mat(1,0,1;0,1,1;0,0,a-1;0,0,b-2)$，故 $a=1,b=2$.

（2）由（1）可得二次型 $f(x_1,x_2,x_3)$ 的矩阵为 $C=mat(1,1,2;1,1,2;2,2,4)$. 因为
$ abs(lambda E-C)=abs(mat(lambda-1,-1,-2;-1,lambda-1,-2;-2,-2,lambda-4))=lambda^2(lambda-6)， $
所以 $C$ 的特征值为 $lambda_1=lambda_2=0$，$lambda_3=6$. 当 $lambda_1=lambda_2=0$ 时，解方程组 $(0E-C)bold(x)=bold(0)$，得两个线性无关特征向量 $bold(alpha)_1=mat(-1;1;0)$，$bold(alpha)_2=mat(-2;0;1)$；
经施密特正交化得，$bold(beta)_1=bold(alpha)_1=mat(-1;1;0)$，
$bold(beta)_2=bold(alpha)_2-((bold(alpha)_1,bold(alpha)_2))/((bold(alpha)_1,bold(alpha)_1))bold(alpha)_1=mat(-1;-1;1)$. 单位化得
$ bold(gamma)_1=bold(beta)_1/abs(bold(beta)_1)=mat(-1/sqrt(2);1/sqrt(2);0)，quad bold(gamma)_2=bold(beta)_2/abs(bold(beta)_2)=mat(-1/sqrt(3);-1/sqrt(3);1/sqrt(3)). $
当 $lambda_3=6$ 时，解方程组 $(6E-C)bold(x)=bold(0)$，得一个线性无关特征向量 $bold(beta)_3=mat(1;1;2)$. 单位化得
$ bold(gamma)_3=bold(beta)_3/abs(bold(beta)_3)=mat(1/sqrt(6);1/sqrt(6);2/sqrt(6)). $
令 $Q=(bold(gamma)_1,bold(gamma)_2,bold(gamma)_3)=mat(-1/sqrt(2),-1/sqrt(3),1/sqrt(6);1/sqrt(2),-1/sqrt(3),1/sqrt(6);0,1/sqrt(3),2/sqrt(6))$，则 $Q^"T" C Q=mat(0,0,0;0,0,0;0,0,6)$，即在正交变换 $bold(x)=Q bold(y)$ 下，$f(x_1,x_2,x_3)=6y_3^2$.
]
]

#ezexam.question(label: n => [2025 数一 5])[
二次型 $f(x_1,x_2,x_3)=x_1^2+2x_1 x_2+2x_1 x_3$ 的正惯性指数为（　）.
#choices([0.],[1.],[2.],[3.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2025 数三 7])[
设矩阵 $A=mat(1,2;-2,-a)$，$B=mat(1,0;1,a)$. 若 $f(x,y)=abs(x A+y B)$ 是正定二次型，则 $a$ 的取值范围是（　）.
#choices([$(0,2-sqrt(3))$],[$(2-sqrt(3),2+sqrt(3))$],[$(2+sqrt(3),4)$],[$(0,4)$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2025 数二 22])[
已知矩阵 $A=mat(delim:"[",4,1,-2;1,1,1;-2,1,a)$ 与 $B=mat(k,0,0;0,6,0;0,0,0)$ 合同.

（1）求 $a$ 的值及 $k$ 的取值范围；

（2）若存在正交矩阵 $Q$ 使得 $Q^"T" A Q=B$，求 $k$ 及 $Q$.
#ezexam.solution(show-number: false)[
解　（1）由已知，存在可逆矩阵 $P$ 使 $P^"T" B P=A$. 又 $abs(B)=0$，故 $abs(A)=3a-12=0$，解得 $a=4$.
$A$ 对应的二次型为
$ f(x_1,x_2,x_3)=4x_1^2+x_2^2+4x_3^2+2x_1 x_2-4x_1 x_3+2x_2 x_3 $
$ =(2x_1+1/2 x_2-x_3)^2+3/4(x_2+2x_3)^2=y_1^2+3/4 y_2^2. $
故经可逆线性变换 $cases(y_1=2x_1+1/2 x_2-x_3,y_2=x_2+2x_3,y_3=x_3)$，得 $f=y_1^2+3/4 y_2^2$. 故 $f$ 的正惯性指数为2. 因 $A$ 与 $B$ 合同，所以 $B$ 对应二次型的正惯性指数为2. 因此，$k$ 的取值范围是 $(0,+infinity)$.

（2）因为
$ abs(lambda E-A)=abs(mat(lambda-4,-1,2;-1,lambda-1,-1;2,-1,lambda-4))=lambda(lambda-3)(lambda-6)， $
所以 $A$ 的特征值为 $lambda_1=3,lambda_2=6,lambda_3=0$. 因为存在正交矩阵 $Q$ 使得 $Q^"T" A Q=B$，所以 $A$ 与 $B$ 相似，它们有相同的特征值. 于是 $k=3$. 当 $lambda_1=3$ 时，解方程组 $(3E-A)bold(x)=bold(0)$，得单位特征向量 $bold(eta)_1=1/sqrt(3)(1,1,1)^"T"$；
当 $lambda_2=6$ 时，解方程组 $(6E-A)bold(x)=bold(0)$，得单位特征向量 $bold(eta)_2=1/sqrt(2)(-1,0,1)^"T"$；
当 $lambda_3=0$ 时，解方程组 $(0E-A)bold(x)=bold(0)$，得单位特征向量 $bold(eta)_3=1/sqrt(6)(1,-2,1)^"T"$. 令
$ Q=(bold(eta)_1,bold(eta)_2,bold(eta)_3)=mat(1/sqrt(3),-1/sqrt(2),1/sqrt(6);1/sqrt(3),0,-2/sqrt(6);1/sqrt(3),1/sqrt(2),1/sqrt(6))， $
则 $Q$ 是正交矩阵，且 $Q^"T" A Q=mat(3,0,0;0,6,0;0,0,0)=B$.
]
]

#ezexam.question(label: n => [2026 数一 7])[
设二次型 $f(x_1,x_2,x_3)=a(x_1^2+x_2^2+x_3^2)+4x_1 x_2+4x_1 x_3+4x_2 x_3$. 若方程 $f(x_1,x_2,x_3)=-1$ 表示的曲面为圆柱面，则（　）.
#choices([$a=-4$，且 $f$ 的规范形为 $-y_1^2-y_2^2-y_3^2$.],[$a=-4$，且 $f$ 在正交变换下的标准形为 $-6y_1^2-6y_2^2$.],[$a=2$，且 $f$ 的规范形为 $-y_1^2-y_2^2-y_3^2$.],[$a=2$，且 $f$ 在正交变换下的标准形为 $-6y_1^2-6y_2^2$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2026 数二 16、数三 15])[
设矩阵 $A=mat(1,b,-1;a+2,3,-3a)$. 若二次型 $bold(x)^"T"(A A^"T")bold(x)$ 的规范形为 $y_1^2$，则 $a+b=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2$.
]
]
