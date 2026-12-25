#import "../../template.typ": collection
#show: collection.with(title: "行列式分类汇编", subject: "行列式")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：行列式

#ezexam.question(label: n => [1987 数一 2（4）])[
设 $A$ 为 $n$ 阶方阵，且 $A$ 的行列式 $abs(A)=a!=0$，$A^*$ 是 $A$ 的伴随矩阵，则 $abs(A^*)$ 等于（　）.
#choices([$a$],[$1/a$],[$a^(n-1)$],[$a^n$])
#ezexam.solution(show-number: false)[
题设中若是与 $A^*$ 有关的行列式计算问题，一般要从伴随矩阵的基本关系式 $A A^*=A^* A=|A|E$ 来着手分析. 对 $A A^*=A^* A=|A|E$ 两端取行列式，并利用 $|A B|=|A||B|$ 以及 $|k A|=k^n|A|$，可得
$ |A||A^*|=|A|^n. $
所以 $|A^*|=|A|^(n-1)=a^(n-1)$（$|A|=a!=0$），故应选 C. 注：不论 $A$ 是否可逆，均有 $|A^*|=|A|^(n-1)$ 成立. $|A|!=0$ 时如上解；若 $|A|=0$，根据秩的关系式 $r(A^*)<n$，即有 $|A^*|=0$，也可以用 $|A|^(n-1)$ 表示. 这是一个比较重要的关系式，在考研数学中也出现多次，应尽量熟悉和重视，以便于拓解题思路，节省解题时间.
]
]

#ezexam.question(label: n => [1988 数一 1（4）])[
设4阶矩阵 $A=(alpha,gamma_2,gamma_3,gamma_4),B=(beta,gamma_2,gamma_3,gamma_4)$，其中 $alpha,beta,gamma_2,gamma_3,gamma_4$ 均为4维列向量，且已知行列式 $abs(A)=4,abs(B)=1$，则行列式 $abs(A+B)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
因为 $A+B=(alpha+beta,2gamma_2,2gamma_3,2gamma_4)$，所以
$ |A+B|&=8|alpha+beta,gamma_2,gamma_3,gamma_4| \
&=8(|alpha,gamma_2,gamma_3,gamma_4|+|beta,gamma_2,gamma_3,gamma_4|) \
&=8(|A|+|B|)=40. $
注：考生在解此类型题时，要注意以下两个误区：
（1）行列式的线性性质 1 即行列式的一行（或列）有公因数时，可把公因数提取到行列式记号之外，这一性质不要与 $|k A|=k^n|A|$ 相混淆.
（2）行列式的线性性质 2 即行列式的一行（或列）是两个数之和时，可把行列式按该行（或列）拆开成两个行列式之和，其他各行（或列）保持不变. $|A+B|$ 型行列式没有现成的计算公式，$|A+B|=|A|+|B|$ 是不正确的，因为如果拆开 $n$ 阶行列式 $|A+B|$，则应该是 $2^n$ 个 $n$ 阶行列式的和.
]
]

#ezexam.question(label: n => [1988 数三 2（2）、数四 2（2）])[
$abs(mat(1,1,1,0;1,1,0,1;1,0,1,1;0,1,1,1))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
*解法一* 先利用行列式的性质，再展开：
$ "原式"&=mat(delim:"|",1,1,1,0;0,0,-1,1;0,-1,0,1;0,1,1,1) \
&=mat(delim:"|",0,-1,1;-1,0,1;1,1,1)=mat(delim:"|",0,-1,1;0,1,2;1,1,1)=-3. $
*解法二* 注意到每一行元素之和均为 3，可先把第二、三、四列元素加到第一列，得
$ "原式"&=mat(delim:"|",3,1,1,0;3,1,0,1;3,0,1,1;3,1,1,1) \
&=3mat(delim:"|",1,1,1,0;1,1,0,1;1,0,1,1;1,1,1,1) \
&=3mat(delim:"|",1,0,0,-1;1,0,-1,0;1,-1,0,0;1,0,0,0) \
&=3(-1)^(4+1)mat(delim:"|",0,0,-1;0,-1,0;-1,0,0) \
&=3mat(delim:"|",-1,0,0;0,-1,0;0,0,-1)=-3. $
注：解法二中计算副对角线行列式时，可用公式
$ mat(delim:"|",0,0,dots,0,a_n;0,0,dots,a_(n-1),ast;dots.v,dots.v,dots.up,dots.v,dots.v;0,a_2,dots,ast,ast;a_1,ast,dots,ast,ast)=(-1)^(n(n-1)/2)a_n a_(n-1) dots a_2 a_1. $
]
]

#ezexam.question(label: n => [1989 数一 2（5）])[
设 $A$ 是 $n$ 阶矩阵，且 $A$ 的行列式 $abs(A)=0$，则 $A$ 中（　）.
#choices([必有一列元素全为0.],[必有两列元素对应成比例.],[必有一列向量是其余列向量的线性组合.],[任一列向量是其余列向量的线性组合.])
#ezexam.solution(show-number: false)[
解法一：由 $|A|=0$，知 $A$ 的列向量线性相关，故必有一列向量可由其余列向量线性表示，选 C. 解法二：A、B、D 都只是充分条件，不是必要条件. 例如
$ A=mat(1,2,3;2,3,5;3,4,7), $
其行列式为零，但没有零列，也没有两列对应成比例，排除 A、B. 又如
$ A=mat(1,2,3;2,4,5;3,6,7), $
其行列式为零，但第三列不能由其余两列线性表示，排除 D. 因此选 C. 注：这类概念选择题，对错误选项举反例，对正确选项作简短证明，有助于加深对概念的理解；考试时用排除法较为简便.
]
]

#ezexam.question(label: n => [1989 数四 1（3）])[
行列式 $abs(mat(1,-1,1,x-1;1,-1,x+1,-1;1,x-1,1,-1;x+1,-1,1,-1))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
将第二、三、四列均加到第一列，得
$ "原式"&=mat(delim:"|",x,-1,1,x-1;x,-1,x+1,-1;x,x-1,1,-1;x,-1,1,-1) \
&=x mat(delim:"|",1,-1,1,x-1;1,-1,x+1,-1;1,x-1,1,-1;1,-1,1,-1) \
&=x mat(delim:"|",1,0,0,x;1,0,x,0;1,x,0,0;1,0,0,0) \
&=x (-1)^(4+1) mat(delim:"|",0,0,x;0,x,0;x,0,0)=x^4. $
]
]

#ezexam.question(label: n => [1990 数四 6])[
设 $A$ 为 $10 times 10$ 矩阵
$ A=mat(0,1,0,dots,0,0;0,0,1,dots,0,0;dots.v,dots.v,dots.v,,dots.v,dots.v;0,0,0,dots,0,1;10^10,0,0,dots,0,0). $
计算行列式 $abs(A-lambda E)$，其中 $E$ 为10阶单位矩阵，$lambda$ 为常数.
#ezexam.solution(show-number: false)[
$ |A-lambda E|=mat(delim:"|",-lambda,1,0,dots,0,0;0,-lambda,1,dots,0,0;dots.v,dots.v,dots.v,,dots.v,dots.v;0,0,0,dots,-lambda,1;10^10,0,0,dots,0,-lambda). $
根据行列式特点，按第一列展开，得
$ |A-lambda E|&=(-lambda)mat(delim:"|",-lambda,1,0,dots,0;0,-lambda,1,dots,0;dots.v,dots.v,dots.v,,dots.v;0,0,0,dots,1;0,0,0,dots,-lambda) \
& quad -10^10 mat(delim:"|",1,0,0,dots,0;-lambda,1,0,dots,0;dots.v,dots.v,dots.v,,dots.v;0,0,0,dots,0;0,0,0,dots,1) \
&=(-lambda)(-lambda)^9-10^10=lambda^10-10^10. $
]
]

#ezexam.question(label: n => [1991 数五 1（4）])[
$n$ 阶行列式
$ mat(delim: "|", a,b,0,dots,0,0;0,a,b,dots,0,0;0,0,a,dots,0,0;dots.v,dots.v,dots.v,dots,dots.v,dots.v;0,0,0,dots,a,b;b,0,0,dots,0,a) =$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
行列式展开中只有主对角线项和循环项不为零. 循环置换的符号为 $(-1)^(n-1)$，故行列式为 $a^n+(-1)^(n+1)b^n$.
]
]

#ezexam.question(label: n => [1992 数四 12])[
已知实矩阵 $A=(a_(i j))_(3 times 3)$ 满足条件：

（1）$a_(i j)=A_(i j) (i,j=1,2,3)$，其中 $A_(i j)$ 是 $a_(i j)$ 的代数余子式；

（2）$a_(1 1)!=0$. 计算行列式 $abs(A)$.
#ezexam.solution(show-number: false)[
分析：与代数余子式有关，可联系伴随矩阵及公式 $A A^*=|A|E$. 由 $a_(i j)=A_(i j)$，得 $A^*=A^T$，所以 $A A^T=|A|E$. 两边取行列式，得 $|A|^2=|A|^3$，因此 $|A|=1$ 或 $0$. 又由 $a_(1 1)!=0$，
$ |A|=a_(1 1)A_(1 1)+a_(1 2)A_(1 2)+a_(1 3)A_(1 3)=a_(1 1)^2+a_(1 2)^2+a_(1 3)^2!=0. $
所以 $|A|=1$. 注：把行列式、代数余子式和行列式中的元素联系起来的公式有按行或列展开定理，以及
$ sum_(j=1)^n a_(i j)A_(i j)=|A|, quad sum_(j=1)^n a_(i j)A_(k j)=0 quad (i!=k). $
]
]

#ezexam.question(label: n => [1993 数五 2（3）])[
若 $alpha_1,alpha_2,alpha_3,beta_1,beta_2$ 都是四维列向量，且四阶行列式 $det(alpha_1,alpha_2,alpha_3,beta_1)=m$，$det(alpha_1,alpha_2,beta_2,alpha_3)=n$，则四阶行列式 $det(alpha_3,alpha_2,alpha_1,beta_1+beta_2)$ 等于（　）.
#choices[$m+n$][$-(m+n)$][$n-m$][$m-n$]
#ezexam.solution(show-number: false)[
C. 交换第一、三列并按末列拆开，得 $-[m+det(alpha_1,alpha_2,alpha_3,beta_2)]=-m+n$.
]
]

#ezexam.question(label: n => [1995 数MBA 1（4）])[
行列式 $det mat(3,2,1,0;0,0,1,1;0,1,0,1;1,0,0,1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
沿第一列展开，得 $3(-1)-3=-6$.
]
]

#ezexam.question(label: n => [1995 数一 9、数二 9])[
设 $A$ 是 $n$ 阶矩阵，满足 $A A^T=I$（$I$ 是 $n$ 阶单位阵，$A^T$ 是 $A$ 的转置矩阵），$det A<0$，求 $det(A+I)$.
#ezexam.solution(show-number: false)[
有 $det(A+I)=det(A+A A^T)=det(A)det(I+A^T)=det(A)det(I+A)$. 由于 $det A<0$，$1-det A≠0$，故 $det(A+I)=0$.

$X∼B(10,0.4)$，所以 $E X=4$、$D X=2.4$，$E(X^2)=D X+(E X)^2=18.4$.
]
]

#ezexam.question(label: n => [1996 数一 2（5）])[
四阶行列式 $det mat(a_1,0,0,b_1;0,a_2,b_2,0;0,b_3,a_3,0;b_4,0,0,a_4)$ 的值等于（　）.
#choices[$a_1 a_2 a_3 a_4-b_1 b_2 b_3 b_4$][$a_1 a_2 a_3 a_4+b_1 b_2 b_3 b_4$][$(a_1 a_2-b_1 b_2)(a_3 a_4-b_3 b_4)$][$(a_2 a_3-b_2 b_3)(a_1 a_4-b_1 b_4)$]
#ezexam.solution(show-number: false)[
D. 同时按1、4、2、3重排行列，化为两个二阶块的行列式之积，即所选表达式.
]
]

#ezexam.question(label: n => [1996 数五 1（4）])[
行列式 $det mat(1-a,a,0,0,0;-1,1-a,a,0,0;0,-1,1-a,a,0;0,0,-1,1-a,a;0,0,0,-1,1-a)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
记相应的 $n$ 阶行列式为 $D_n$，展开得 $D_n=(1-a)D_(n-1)+a D_(n-2)$，其中 $D_0=1$、$D_1=1-a$. 递推得 $D_5=1-a+a^2-a^3+a^4-a^5$.
]
]

#ezexam.question(label: n => [1998 数四 1（4）])[
设 $A,B$ 均为 $n$ 阶矩阵，$|A|=2$，$|B|=-3$，则 $|2A^* B^(-1)|=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-frac(2^(2n-1),3)$.
]
]

#ezexam.question(label: n => [1999 数一 2（4）])[
设 $A$ 是 $m times n$ 矩阵，$B$ 是 $n times m$ 矩阵，则（　）.
#choices[当 $m>n$ 时，必有行列式 $|A B|!=0$.][当 $m>n$ 时，必有行列式 $|A B|=0$.][当 $n>m$ 时，必有行列式 $|A B|!=0$.][当 $n>m$ 时，必有行列式 $|A B|=0$.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [1999 数二 2（5）])[
记行列式
$ mat(delim:"|",x-2,x-1,x-2,x-3;2x-2,2x-1,2x-2,2x-3;3x-3,3x-2,4x-5,3x-5;4x,4x-3,5x-7,4x-3) $
为 $f(x)$，则方程 $f(x)=0$ 的根的个数为（　）.
#choices[1.][2.][3.][4.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2001 数四 1（3）])[
设行列式 $D=mat(delim:"|",3,0,4,0;2,2,2,2;0,-7,0,0;5,3,-2,2)$，则第四行各元素余子式之和的值为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-28$.
]
]

#ezexam.question(label: n => [2002 数四 10])[
设实对称矩阵 $A=mat(a,1,1;1,a,-1;1,-1,a)$，求可逆矩阵 $P$，使 $P^(-1)A P$ 为对角形矩阵，并计算行列式 $|A-E|$ 的值.
#ezexam.solution(show-number: false)[
*解* 矩阵 $A$ 的特征多项式
$ |lambda E-A|=mat(delim:"|",lambda-a,-1,-1;-1,lambda-a,1;-1,1,lambda-a)=(lambda-a-1)^2(lambda-a+2). $
由此得矩阵 $A$ 的特征值 $lambda_1=lambda_2=a+1,lambda_3=a-2$. 对于特征值 $lambda_1=lambda_2=a+1$，可得对应的两个线性无关的特征向量
$ alpha_1=(1,1,0)^T,quad alpha_2=(1,0,1)^T. $
对于特征值 $lambda_3=a-2$，可得对应的特征向量 $alpha_3=(-1,1,1)^T$. 令矩阵
$ P=(alpha_1,alpha_2,alpha_3)=mat(1,1,-1;1,0,1;0,1,1), quad Lambda=mat(a+1,,;,a+1,;,,a-2), $
则 $P^(-1)A P=Lambda=mat(a+1,,;,a+1,;,,a-2)$.
$ |A-E|&=|P Lambda P^(-1)-P P^(-1)|=|P|dot |Lambda-E|dot |P^(-1)| \
&=mat(delim:"|",a,0,0;0,a,0;0,0,a-3)=a^2(a-3). $
]
]

#ezexam.question(label: n => [2003 数二 1（6）])[
设三阶方阵 $A,B$ 满足 $A^2 B-A-B=E$，其中 $E$ 为三阶单位矩阵，若 $A=mat(1,0,1;0,2,0;-2,0,1)$，则 $|B|=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/2$.
]
]

#ezexam.question(label: n => [2004 数一 5、数二 6])[
设矩阵 $A=mat(2,1,0;1,2,0;0,0,1)$，矩阵 $B$ 满足 $A B A^*=2B A^*+E$，其中 $A^*$ 为 $A$ 的伴随矩阵，$E$ 是单位矩阵，则 $|B|=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/9$.
]
]

#ezexam.question(label: n => [2004 数三 12、数四 12])[
设 $n$ 阶矩阵 $A$ 与 $B$ 等价，则必有
#choices([当 $|A|=a (a!=0)$ 时，$|B|=a$.],[当 $|A|=a (a!=0)$ 时，$|B|=-a$.],[当 $|A|!=0$ 时，$|B|=0$.],[当 $|A|=0$ 时，$|B|=0$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2005 数一 5、数二 6、数四 5])[
设 $alpha_1,alpha_2,alpha_3$ 均为三维列向量，记矩阵 $A=(alpha_1,alpha_2,alpha_3),B=(alpha_1+alpha_2+alpha_3,alpha_1+2alpha_2+4alpha_3,alpha_1+3alpha_2+9alpha_3)$. 如果 $|A|=1$，那么 $|B|=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2006 数一 5、数二 6、数三 4])[
设矩阵 $A=mat(2,1;-1,2)$，$E$ 为二阶单位矩阵，矩阵 $B$ 满足 $B A=B+2E$，则 $|B|=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2006 数四 4])[
设 $alpha_1,alpha_2$ 为二维列向量，$A=(2alpha_1+alpha_2,alpha_1-alpha_2)$，$B=(alpha_1,alpha_2)$. 若 $|A|=6$，则 $|B|=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-2$.
]
]

#ezexam.question(label: n => [2009 数一 6、数二 7、数三 5])[
设 $A,B$ 均为2阶矩阵，$A^*,B^*$ 分别为 $A,B$ 的伴随矩阵. 若 $|A|=2,|B|=3$，则分块矩阵 $mat(O,A;B,O)$ 的伴随矩阵为
#choices([$mat(O,3B^*;2A^*,O)$.],[$mat(O,2B^*;3A^*,O)$.],[$mat(O,3A^*;2B^*,O)$.],[$mat(O,2A^*;3B^*,O)$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2010 数二 14、数三 13])[
设 $A,B$ 为3阶矩阵，且 $|A|=3,|B|=2,|A^(-1)+B|=2$，则 $|A+B^(-1)|=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
3.
]
]

#ezexam.question(label: n => [2012 数一 20、数二 22、数三 20])[
设 $A=mat(1,a,0,0;0,1,a,0;0,0,1,a;a,0,0,1),beta=mat(1;-1;0;0)$.

（Ⅰ）计算行列式 $|A|$；

（Ⅱ）当实数 $a$ 为何值时，方程组 $A x=beta$ 有无穷多解，并求其通解.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$|A|=lr(|mat(1,a,0,0;0,1,a,0;0,0,1,a;a,0,0,1)|)=1-a^4$.

（Ⅱ）若方程组 $A x=beta$ 有无穷多解，则 $|A|=0$. 由（Ⅰ）可得 $a=1$ 或 $a=-1$. 当 $a=1$ 时，
$ (A:beta)=mat(1,1,0,0,1;0,1,1,0,-1;0,0,1,1,0;1,0,0,1,0,augment:#4) arrow.r mat(1,1,0,0,1;0,1,1,0,-1;0,0,1,1,0;0,0,0,0,-2,augment:#4), $
于是 $r(A)!=r(A:beta)$，故方程组 $A x=beta$ 无解. 当 $a=-1$ 时，
$ (A:beta)=mat(1,-1,0,0,1;0,1,-1,0,-1;0,0,1,-1,0;-1,0,0,1,0,augment:#4) arrow.r mat(1,0,0,-1,0;0,1,0,-1,-1;0,0,1,-1,0;0,0,0,0,0,augment:#4), $
于是 $r(A)=r(A:beta)=3<4$，故方程组 $A x=beta$ 有无穷多解. 此时其通解为 $x=mat(0;-1;0;0)+k mat(1;1;1;1)$，$k$ 为任意常数.
]
]

#ezexam.question(label: n => [2012 数二 14、数三 13])[
设 $A$ 为3阶矩阵，$|A|=3,A^*$ 为 $A$ 的伴随矩阵. 若交换 $A$ 的第1行与第2行得矩阵 $B$，则 $|B A^*|=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-27$.
]
]

#ezexam.question(label: n => [2013 数一 13、数二 14、数三 13])[
设 $A=(a_(i j))$ 是3阶非零矩阵，$A_(i j)$ 为元素 $a_(i j)$ 的代数余子式，若 $a_(i j)+A_(i j)=0 (i,j=1,2,3)$，则 $|A|=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-1$.
]
]

#ezexam.question(label: n => [2014 数一 5、数二 7、数三 5])[
行列式 $mat(delim: "|", 0,a,b,0;a,0,0,b;0,c,d,0;c,0,0,d)=$
#choices([$(a d-b c)^2$.],[$-(a d-b c)^2$.],[$a^2 d^2-b^2 c^2$.],[$b^2 c^2-a^2 d^2$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2015 数一 13])[
$n$ 阶行列式
$ mat(delim: "|",2,0,dots,0,2;-1,2,dots,0,2;dots.v,dots.v,,dots.v,dots.v;0,0,dots,2,2;0,0,dots,-1,2)= $ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2^(n+1)-2$.
]
]

#ezexam.question(label: n => [2016 数一 13、数三 13])[
行列式 $mat(delim: "|",lambda,-1,0,0;0,lambda,-1,0;0,0,lambda,-1;4,3,2,lambda+1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$lambda^4+lambda^3+2lambda^2+3lambda+4$.
]
]

#ezexam.question(label: n => [2019 数二 14])[
已知矩阵 $A=mat(1,-1,0,0;-2,1,-1,1;3,-2,2,-1;0,0,3,4)$，$A_(i j)$ 表示 $abs(A)$ 中 $(i,j)$ 元的代数余子式，则 $A_(1 1)-A_(1 2)=$#fillin[].
#ezexam.solution(show-number: false)[
$-4$.
]
]

#ezexam.question(label: n => [2020 数一 13、数二 14、数三 13])[
行列式 $abs(mat(a,0,-1,1;0,a,1,-1;-1,1,a,0;1,-1,0,a))=$#fillin[].
#ezexam.solution(show-number: false)[
$a^2(a^2-4)$.
]
]

#ezexam.question(label: n => [2021 数一 15])[
设 $A=(a_(i j))$ 为3阶矩阵，$A_(i j)$ 为元素 $a_(i j)$ 的代数余子式. 若 $A$ 的每行元素之和均为2，且 $abs(A)=3$，则 $A_(1 1)+A_(2 1)+A_(3 1)=$#fillin[].
#ezexam.solution(show-number: false)[
$3/2$.
]
]

#ezexam.question(label: n => [2021 数二 16、数三 15])[
多项式 $f(x)=abs(mat(x,x,1,2x;1,x,2,-1;2,1,x,1;2,-1,1,x))$ 中 $x^3$ 项的系数为#fillin[].
#ezexam.solution(show-number: false)[
$-5$.
]
]

#ezexam.question(label: n => [2024 数三 7])[
设矩阵 $A=mat(a+1,b,3;a,b/2,1;1,1,2)$，$M_(i j)$ 表示 $A$ 的 $i$ 行 $j$ 列元素的余子式. 若 $abs(A)=-1/2$，且 $-M_(2 1)+M_(2 2)-M_(2 3)=0$，则（　）.
#choices([$a=0$ 或 $a=-3/2$.],[$a=0$ 或 $a=3/2$.],[$b=1$ 或 $b=-1/2$.],[$b=-1$ 或 $b=1/2$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2025 数三 15])[
已知 $f(x)=abs(mat(2x+1,3,2x+1,1;2x,-3,4x,-2;2x+1,2,2x+1,1;2x,-4,4x,-2))$，$g(x)=abs(mat(2x+1,1,2x+1,3;5x+1,-2,4x,-3;0,1,2x+1,2;2x,-2,4x,-4))$，则方程 $f(x)=g(x)$ 的不同的根的个数为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2$.
]
]
