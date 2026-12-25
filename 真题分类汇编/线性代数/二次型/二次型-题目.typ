#import "../../template.typ": collection
#show: collection.with(title: "二次型分类汇编", subject: "二次型")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：二次型

#ezexam.question(label: n => [1990 数一 8])[
求一个正交变换化二次型 $f=x_1^2+4x_2^2+4x_3^2-4x_1 x_2+4x_1 x_3-8x_2 x_3$ 成标准形.
]

#ezexam.question(label: n => [1991 数一 8、数二 8])[
设 $A$ 是 $n$ 阶正定阵，$E$ 是 $n$ 阶单位阵，证明 $A+E$ 的行列式大于1.
]

#ezexam.question(label: n => [1991 数四 10])[
考虑二次型 $f=x_1^2+4x_2^2+4x_3^2+2lambda x_1 x_2-2x_1 x_3+4x_2 x_3$. 问 $lambda$ 取何值时，$f$ 为正定二次型？
]

#ezexam.question(label: n => [1992 数三 11])[
设 $A,B$ 分别为 $m,n$ 阶正定矩阵，试判定分块矩阵 $C=mat(A,O;O,B)$ 是否正定矩阵.
]

#ezexam.question(label: n => [1993 数一 7、数二 7])[
已知二次型 $f(x_1,x_2,x_3)=2x_1^2+3x_2^2+3x_3^2+2a x_2 x_3$（$a>0$）通过正交变换化成标准形 $f=y_1^2+2y_2^2+5y_3^2$，求参数 $a$ 及所用的正交变换矩阵.
]

#ezexam.question(label: n => [1993 数四 9])[
设二次型 $f=x_1^2+x_2^2+x_3^2+2alpha x_1 x_2+2beta x_2 x_3+2x_1 x_3$ 经正交变换 $X=P Y$ 化成 $f=y_2^2+2y_3^2$，其中 $X=(x_1,x_2,x_3)^T$ 和 $Y=(y_1,y_2,y_3)^T$ 是三维列向量，$P$ 是3阶正交矩阵. 试求常数 $alpha,beta$.
]

#ezexam.question(label: n => [1995 数四 10])[
已知二次型 $f(x_1,x_2,x_3)=4x_2^2-3x_3^2+4x_1 x_2-4x_1 x_3+8x_2 x_3$.

（1）写出二次型 $f$ 的矩阵表达式；

（2）用正交变换把二次型 $f$ 化为标准型，并写出相应的正交矩阵.
]

#ezexam.question(label: n => [1996 数一 9])[
已知二次型 $f(x_1,x_2,x_3)=5x_1^2+5x_2^2+c x_3^2-2x_1 x_2+6x_1 x_3-6x_2 x_3$ 的秩为2.

（1）求参数 $c$ 及此二次型对应矩阵的特征值；

（2）指出方程 $f(x_1,x_2,x_3)=1$ 表示何种二次曲面.
]

#ezexam.question(label: n => [1997 数三 1（4）])[
若二次型 $f(x_1,x_2,x_3)=2x_1^2+x_2^2+x_3^2+2x_1 x_2+t x_2 x_3$ 是正定的，则 $t$ 的取值范围是#fillin(len: 4em)[].
]

#ezexam.question(label: n => [1998 数一 10])[
已知二次曲面方程
$ x^2+a y^2+z^2+2b x y+2x z+2y z=4 $
可以经过正交变换 $vec(x,y,z)=P vec(xi,eta,zeta)$ 化为椭圆柱面方程 $eta^2+4zeta^2=4$，求 $a,b$ 的值和正交矩阵 $P$.
]

#ezexam.question(label: n => [1998 数三 10])[
设矩阵 $A=mat(1,0,1;0,2,0;1,0,1)$，矩阵 $B=(k E+A)^2$，其中 $k$ 为实数，$E$ 为单位矩阵. 求对角矩阵 $Lambda$，使 $B$ 与 $Lambda$ 相似，并求 $k$ 为何值时，$B$ 为正定矩阵.
]

#ezexam.question(label: n => [1999 数一 11])[
设 $A$ 为 $m$ 阶实对称矩阵且正定，$B$ 为 $m times n$ 实矩阵，$B^"T"$ 为 $B$ 的转置矩阵，试证：$B^"T" A B$ 为正定矩阵的充分必要条件是 $B$ 的秩 $r(B)=n$.
]

#ezexam.question(label: n => [1999 数三 10])[
设 $A$ 为 $m times n$ 实矩阵，$E$ 为 $n$ 阶单位矩阵. 已知矩阵 $B=lambda E+A^T A$，试证：当 $lambda>0$ 时，矩阵 $B$ 为正定矩阵.
]

#ezexam.question(label: n => [2000 数三 10])[
设有 $n$ 元实二次型
$ f(x_1,x_2,dots,x_n)=(x_1+a_1 x_2)^2+(x_2+a_2 x_3)^2+dots+(x_(n-1)+a_(n-1)x_n)^2+(x_n+a_n x_1)^2, $
其中 $a_i$（$i=1,2,dots,n$）为实数. 试问：当 $a_1,a_2,dots,a_n$ 满足何种条件时，二次型 $f(x_1,x_2,dots,x_n)$ 为正定二次型.
]

#ezexam.question(label: n => [2001 数一 2（4）])[
设 $A=mat(1,1,1,1;1,1,1,1;1,1,1,1;1,1,1,1)$，$B=mat(4,0,0,0;0,0,0,0;0,0,0,0;0,0,0,0)$，则 $A$ 与 $B$（　）.
#choices[合同且相似.][合同但不相似.][不合同但相似.][不合同且不相似.]
]

#ezexam.question(label: n => [2001 数三 10])[
设 $A$ 为 $n$ 阶实对称矩阵，秩 $(A)=n$，$A_(i j)$ 是 $A=(a_(i j))_(n times n)$ 中元素 $a_(i j)$ 的代数余子式（$i,j=1,2,dots,n$），二次型
$ f(x_1,x_2,dots,x_n)=sum_(i=1)^n sum_(j=1)^n A_(i j)/|A| x_i x_j. $
（1）记 $X=(x_1,x_2,dots,x_n)^T$，把 $f(x_1,x_2,dots,x_n)$ 写成矩阵形式，并证明二次型 $f(X)$ 的矩阵为 $A^(-1)$；

（2）二次型 $g(X)=X^T A X$ 与 $f(X)$ 的规范形是否相同？说明理由.
]

#ezexam.question(label: n => [2002 数一 1（4）])[
已知实二次型 $f(x_1,x_2,x_3)=a(x_1^2+x_2^2+x_3^2)+4x_1 x_2+4x_1 x_3+4x_2 x_3$ 经正交变换 $x=P y$ 可化成标准形 $f=6y_1^2$，则 $a=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2002 数三 10])[
设 $A$ 为三阶实对称矩阵，且满足条件 $A^2+2A=O$，已知 $A$ 的秩 $r(A)=2$.

（1）求 $A$ 的全部特征值；

（2）当 $k$ 为何值时，矩阵 $A+k E$ 为正定矩阵，其中 $E$ 为三阶单位矩阵.
]

#ezexam.question(label: n => [2003 数三 10])[
设二次型 $f(x_1,x_2,x_3)=X^T A X=a x_1^2+2x_2^2-2x_3^2+2b x_1 x_3 (b>0)$，其中二次型的矩阵 $A$ 的特征值之和为1，特征值之积为 $-12$.

（1）求 $a,b$ 的值；

（2）利用正交变换将二次型 $f$ 化为标准形，并写出所用的正交变换和对应的正交矩阵.
]

#ezexam.question(label: n => [2004 数三 4])[
二次型 $f(x_1,x_2,x_3)=(x_1+x_2)^2+(x_2-x_3)^2+(x_3+x_1)^2$ 的秩为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2005 数一 20])[
已知二次型 $f(x_1,x_2,x_3)=(1-a)x_1^2+(1-a)x_2^2+2x_3^2+2(1+a)x_1 x_2$ 的秩为2.

（Ⅰ）求 $a$ 的值；

（Ⅱ）求正交变换 $bold(x)=Q bold(y)$，把 $f(x_1,x_2,x_3)$ 化成标准形；

（Ⅲ）求方程 $f(x_1,x_2,x_3)=0$ 的解.
]

#ezexam.question(label: n => [2005 数三 21])[
设 $D=mat(A,C;C^T,B)$ 为正定矩阵，其中 $A,B$ 分别为 $m$ 阶、$n$ 阶对称矩阵，$C$ 为 $m times n$ 阶矩阵.

（Ⅰ）计算 $P^T D P$，其中 $P=mat(E_m,-A^(-1)C;O,E_n)$；

（Ⅱ）利用（Ⅰ）的结果判断矩阵 $B-C^T A^(-1)C$ 是否为正定矩阵，并证明你的结论.
]

#ezexam.question(label: n => [2007 数一 8、数二 10、数三 8、数四 8])[
设矩阵 $A=mat(2,-1,-1;-1,2,-1;-1,-1,2),B=mat(1,0,0;0,1,0;0,0,0)$，则 $A$ 与 $B$
#choices[合同，且相似.][合同，但不相似.][不合同，但相似.][既不合同，也不相似.]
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
]

#ezexam.question(label: n => [2008 数二 8、数三 6、数四 6])[
设 $A=mat(1,2;2,1)$，则在实数域上与 $A$ 合同的矩阵为（　）.
#choices([$mat(-2,1;1,-2)$], [$mat(2,-1;-1,2)$], [$mat(2,1;1,2)$], [$mat(1,-2;-2,1)$])
]

#ezexam.question(label: n => [2009 数一 21、数二 23、数三 21])[
设二次型 $f(x_1,x_2,x_3)=a x_1^2+a x_2^2+(a-1)x_3^2+2x_1 x_3-2x_2 x_3$.

（Ⅰ）求二次型 $f$ 的矩阵的所有特征值；

（Ⅱ）若二次型 $f$ 的规范形为 $y_1^2+y_2^2$，求 $a$ 的值.
]

#ezexam.question(label: n => [2010 数一 21])[
已知二次型 $f(x_1,x_2,x_3)=bold(x)^T A bold(x)$ 在正交变换 $bold(x)=Q bold(y)$ 下的标准形为 $y_1^2+y_2^2$，且 $Q$ 的第3列为 $(sqrt(2)/2,0,sqrt(2)/2)^T$.

（Ⅰ）求矩阵 $A$；

（Ⅱ）证明 $A+E$ 为正定矩阵，其中 $E$ 为3阶单位矩阵.
]

#ezexam.question(label: n => [2011 数一 13])[
若二次曲面的方程 $x^2+3y^2+z^2+2a x y+2x z+2y z=4$ 经正交变换化为 $y_1^2+4z_1^2=4$，则 $a=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2011 数三 13])[
设二次型 $f(x_1,x_2,x_3)=x^T A x$ 的秩为1，$A$ 的各行元素之和为3，则 $f$ 在正交变换 $x=Q y$ 下的标准形为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2011 数二 14])[
二次型 $f(x_1,x_2,x_3)=x_1^2+3x_2^2+x_3^2+2x_1 x_2+2x_1 x_3+2x_2 x_3$，则 $f$ 的正惯性指数为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2012 数一 21、数二 23、数三 21])[
已知 $A=mat(1,0,1;0,1,1;-1,0,a;0,a,-1)$，二次型 $f(x_1,x_2,x_3)=x^T(A^T A)x$ 的秩为2.

（Ⅰ）求实数 $a$ 的值；

（Ⅱ）求正交变换 $x=Q y$ 将 $f$ 化为标准形.
]

#ezexam.question(label: n => [2013 数一 21])[
设二次型 $f(x_1,x_2,x_3)=2(a_1 x_1+a_2 x_2+a_3 x_3)^2+(b_1 x_1+b_2 x_2+b_3 x_3)^2$，记 $alpha=(a_1,a_2,a_3)^T,beta=(b_1,b_2,b_3)^T$.

（Ⅰ）证明二次型 $f$ 的矩阵为 $A=2alpha alpha^T+beta beta^T$；

（Ⅱ）若 $alpha,beta$ 为正交单位向量，求二次型 $f$ 的标准形.
]

#ezexam.question(label: n => [2013 数二 23、数三 21])[
设二次型 $f(x_1,x_2,x_3)=2(a_1 x_1+a_2 x_2+a_3 x_3)^2+(b_1 x_1+b_2 x_2+b_3 x_3)^2$，记 $alpha=(a_1,a_2,a_3)^T,beta=(b_1,b_2,b_3)^T$.

（Ⅰ）证明二次型 $f$ 的矩阵为 $A=2alpha alpha^T+beta beta^T$；

（Ⅱ）若 $alpha,beta$ 为正交单位向量，证明 $f$ 在正交变换下的标准形为 $2y_1^2+y_2^2$.
]

#ezexam.question(label: n => [2014 数一 13、数二 14、数三 13])[
设二次型 $f(x_1,x_2,x_3)=x_1^2-x_2^2+2a x_1 x_3+4x_2 x_3$ 的负惯性指数为1，则 $a$ 的取值范围是#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2015 数一 6、数二 8、数三 6])[
设二次型 $f(x_1,x_2,x_3)$ 在正交变换 $x=P y$ 下的标准形为 $2y_1^2+y_2^2-y_3^2$，其中 $P=(e_1,e_2,e_3)$. 若 $Q=(e_1,-e_3,e_2)$，则 $f(x_1,x_2,x_3)$ 在正交变换 $x=Q y$ 下的标准形为
#choices([$2y_1^2-y_2^2+y_3^2$.], [$2y_1^2+y_2^2-y_3^2$.], [$2y_1^2-y_2^2-y_3^2$.], [$2y_1^2+y_2^2+y_3^2$.])
]

#ezexam.question(label: n => [2016 数一 6])[
设二次型 $f(x_1,x_2,x_3)=x_1^2+x_2^2+x_3^2+4x_1 x_2+4x_1 x_3+4x_2 x_3$，则 $f(x_1,x_2,x_3)=2$ 在空间直角坐标下表示的二次曲面为
#choices([单叶双曲面.], [双叶双曲面.], [椭球面.], [柱面.])
]

#ezexam.question(label: n => [2016 数二 8、数三 6])[
设二次型 $f(x_1,x_2,x_3)=a(x_1^2+x_2^2+x_3^2)+2x_1 x_2+2x_2 x_3+2x_1 x_3$ 的正、负惯性指数分别为1、2，则（　）.
#choices([$a>1$],[$a<-2$],[$-2<a<1$],[$a=1$ 或 $a=-2$])
]

#ezexam.question(label: n => [2017 数一 21、数二 23、数三 21])[
设二次型 $f(x_1,x_2,x_3)=2x_1^2-x_2^2+a x_3^2+2x_1 x_2-8x_1 x_3+2x_2 x_3$ 在正交变换 $x=Q y$ 下的标准形为 $lambda_1 y_1^2+lambda_2 y_2^2$，求 $a$ 的值及一个正交矩阵 $Q$.
]

#ezexam.question(label: n => [2018 数一 20、数二 22、数三 20])[
设实二次型 $f(x_1,x_2,x_3)=(x_1-x_2+x_3)^2+(x_2+x_3)^2+(x_1+a x_3)^2$，其中 $a$ 是参数.

（Ⅰ）求 $f(x_1,x_2,x_3)=0$ 的解；

（Ⅱ）求 $f(x_1,x_2,x_3)$ 的规范形.
]

#ezexam.question(label: n => [2019 数一 5、数二 8、数三 6])[
设 $A$ 是3阶实对称矩阵，$E$ 是3阶单位矩阵. 若 $A^2+A=2E$，且 $abs(A)=4$，则二次型 $bold(x)^T A bold(x)$ 的规范形为（　）.
#choices([$y_1^2+y_2^2+y_3^2$.],[$y_1^2+y_2^2-y_3^2$.],[$y_1^2-y_2^2-y_3^2$.],[$-y_1^2-y_2^2-y_3^2$.])
]

#ezexam.question(label: n => [2020 数一 20、数三 20])[
设二次型 $f(x_1,x_2)=x_1^2-4x_1 x_2+4x_2^2$ 经正交变换 $mat(x_1;x_2)=Q mat(y_1;y_2)$ 化为二次型 $g(y_1,y_2)=a y_1^2+4y_1 y_2+b y_2^2$，其中 $a>=b$.

（1）求 $a,b$ 的值；

（2）求正交矩阵 $Q$.
]

#ezexam.question(label: n => [2020 数二 22])[
设二次型 $f(x_1,x_2,x_3)=x_1^2+x_2^2+x_3^2+2a x_1 x_2+2a x_1 x_3+2a x_2 x_3$ 经可逆线性变换 $mat(x_1;x_2;x_3)=P mat(y_1;y_2;y_3)$ 化为二次型 $g(y_1,y_2,y_3)=y_1^2+y_2^2+4y_3^2+2y_1 y_2$.

（1）求 $a$ 的值；

（2）求可逆矩阵 $P$.
]

#ezexam.question(label: n => [2021 数一 5、数二 8、数三 5])[
二次型 $f(x_1,x_2,x_3)=(x_1+x_2)^2+(x_2+x_3)^2-(x_3-x_1)^2$ 的正惯性指数与负惯性指数依次为（　）.
#choices([$2,0$.],[$1,1$.],[$2,1$.],[$1,2$.])
]

#ezexam.question(label: n => [2021 数一 21])[
设矩阵 $A=mat(a,1,-1;1,a,-1;-1,-1,a)$.

（1）求正交矩阵 $P$，使 $P^T A P$ 为对角矩阵；

（2）求正定矩阵 $C$，使 $C^2=(a+3)E-A$，其中 $E$ 为3阶单位矩阵.
]

#ezexam.question(label: n => [2022 数一 21])[
已知二次型 $f(x_1,x_2,x_3)=sum_(i=1)^3 sum_(j=1)^3 i j x_i x_j$.

（1）写出对应矩阵；

（2）求正交变换 $bold(x)=Q bold(y)$ 将二次型化为标准形；

（3）求 $f(x_1,x_2,x_3)=0$ 的解.
]

#ezexam.question(label: n => [2022 数二 22、数三 21])[
已知二次型 $f(x_1,x_2,x_3)=3x_1^2+4x_2^2+3x_3^2+2x_1 x_3$.

（1）求正交变换 $bold(x)=Q bold(y)$ 将二次型化为标准形；

（2）证明：$min_(bold(x)!=bold(0))f(bold(x))/(bold(x)^T bold(x))=2$.
]

#ezexam.question(label: n => [2023 数一 21])[
已知二次型 $f(x_1,x_2,x_3)=x_1^2+2x_2^2+2x_3^2+2x_1 x_2-2x_1 x_3$，$g(y_1,y_2,y_3)=y_1^2+y_2^2+y_3^2+2y_2 y_3$.

（1）求可逆变换 $bold(x)=P bold(y)$ 将 $f$ 化成 $g$；

（2）是否存在正交变换 $bold(x)=Q bold(y)$ 将 $f$ 化成 $g$？
]

#ezexam.question(label: n => [2023 数二 9、数三 6])[
二次型 $f(x_1,x_2,x_3)=(x_1+x_2)^2+(x_1+x_3)^2-4(x_2-x_3)^2$ 的规范形为（　）.
#choices([$y_1^2+y_2^2$.],[$y_1^2-y_2^2$.],[$y_1^2+y_2^2-4y_3^2$.],[$y_1^2+y_2^2-y_3^2$.])
]

#ezexam.question(label: n => [2024 数三 5])[
设二次型 $f(x_1,x_2,x_3)=bold(x)^"T" A bold(x)$ 在正交变换下可化成 $y_1^2-2y_2^2+3y_3^2$，则二次型 $f$ 的矩阵 $A$ 的行列式与迹分别为（　）.
#choices([$-6,-2$.],[$6,-2$.],[$-6,2$.],[$6,2$.])
]

#ezexam.question(label: n => [2024 数二 22])[
设矩阵 $A=mat(0,1,a;1,0,1)$，$B=mat(1,1;1,1;b,2)$，二次型 $f(x_1,x_2,x_3)=bold(x)^"T" B A bold(x)$. 已知方程组 $A bold(x)=bold(0)$ 的解均是 $B^"T" bold(x)=bold(0)$ 的解，但这两个方程组不同解.

（1）求 $a,b$ 的值；

（2）求正交变换 $bold(x)=Q bold(y)$ 将 $f(x_1,x_2,x_3)$ 化为标准形.
]

#ezexam.question(label: n => [2025 数一 5])[
二次型 $f(x_1,x_2,x_3)=x_1^2+2x_1 x_2+2x_1 x_3$ 的正惯性指数为（　）.
#choices([0.],[1.],[2.],[3.])
]

#ezexam.question(label: n => [2025 数三 7])[
设矩阵 $A=mat(1,2;-2,-a)$，$B=mat(1,0;1,a)$. 若 $f(x,y)=abs(x A+y B)$ 是正定二次型，则 $a$ 的取值范围是（　）.
#choices([$(0,2-sqrt(3))$],[$(2-sqrt(3),2+sqrt(3))$],[$(2+sqrt(3),4)$],[$(0,4)$])
]

#ezexam.question(label: n => [2025 数二 22])[
已知矩阵 $A=mat(delim:"[",4,1,-2;1,1,1;-2,1,a)$ 与 $B=mat(k,0,0;0,6,0;0,0,0)$ 合同.

（1）求 $a$ 的值及 $k$ 的取值范围；

（2）若存在正交矩阵 $Q$ 使得 $Q^"T" A Q=B$，求 $k$ 及 $Q$.
]

#ezexam.question(label: n => [2026 数一 7])[
设二次型 $f(x_1,x_2,x_3)=a(x_1^2+x_2^2+x_3^2)+4x_1 x_2+4x_1 x_3+4x_2 x_3$. 若方程 $f(x_1,x_2,x_3)=-1$ 表示的曲面为圆柱面，则（　）.
#choices([$a=-4$，且 $f$ 的规范形为 $-y_1^2-y_2^2-y_3^2$.],[$a=-4$，且 $f$ 在正交变换下的标准形为 $-6y_1^2-6y_2^2$.],[$a=2$，且 $f$ 的规范形为 $-y_1^2-y_2^2-y_3^2$.],[$a=2$，且 $f$ 在正交变换下的标准形为 $-6y_1^2-6y_2^2$.])
]

#ezexam.question(label: n => [2026 数二 16、数三 15])[
设矩阵 $A=mat(1,b,-1;a+2,3,-3a)$. 若二次型 $bold(x)^"T"(A A^"T")bold(x)$ 的规范形为 $y_1^2$，则 $a+b=$#fillin(len: 4em)[].
]
