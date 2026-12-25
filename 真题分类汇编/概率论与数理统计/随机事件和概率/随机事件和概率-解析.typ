#import "../../template.typ": collection
#show: collection.with(title: "随机事件和概率分类汇编", subject: "随机事件和概率")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：随机事件和概率

#ezexam.question(label: n => [1987 数一 9（1）])[
设在一次试验中，事件 $A$ 发生的概率为 $p$，现进行 $n$ 次独立试验，则 $A$ 至少发生一次的概率为 #fillin(len: 4em)[]，而事件 $A$ 至多发生一次的概率为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由伯努利概型的概率计算公式知：
$ P(A"至少发生1次")&=1-P(A"发生0次") \
&=1-binom(n,0)p^0(1-p)^(n-0)=1-(1-p)^n, \
P(A"至多发生1次")&=P(A"发生0次")+P(A"发生1次") \
&=binom(n,0)p^0(1-p)^(n-0)+binom(n,1)p^1(1-p)^(n-1) \
&=(1-p)^n+n p(1-p)^(n-1). $
]
]

#ezexam.question(label: n => [1987 数一 9（2）])[
有两个箱子，第1个箱子有3个白球，2个红球，第2个箱子有4个白球，4个红球. 现从第1个箱子中随机地取1个球放到第2个箱子里，再从第2个箱子中取出1个球，此球是白球的概率为 #fillin(len: 4em)[]. 已知上述从第2个箱子中取出的球是白球，则从第1个箱子中取出的球是白球的概率为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
设 $A_i={"从第"i"个箱子中抽取的球为白球"}$（$i=1,2$），根据题意，则
$ P(A_1)=frac(3,5),quad P(overline(A_1))=frac(2,5),quad P(A_2|A_1)=frac(5,9),quad P(A_2|overline(A_1))=frac(4,9). $
由全概率公式知
$ P(A_2)=P(A_1)P(A_2|A_1)+P(overline(A_1))P(A_2|overline(A_1))=frac(23,45). $
根据贝叶斯公式知，在 $A_2$ 发生的条件下 $A_1$ 发生的概率为
$ P(A_1|A_2)=frac(P(A_1)P(A_2|A_1),P(A_2))=frac(15,23). $
]
]

#ezexam.question(label: n => [1987 数三 2（5）])[
设 $A,B$ 为两事件且 $P(A B)=0$，则（　）.
#choices([$A$ 与 $B$ 互斥.],[$A B$ 是不可能事件.],[$A B$ 未必是不可能事件.],[$P(A)=0$ 或 $P(B)=0$.])
#ezexam.solution(show-number: false)[
若 $A B$ 恰是某连续型随机变量 $X$ 在某一点 $x_0$ 处的取值；例如 $A={X<=x_0},B={X>=x_0}$，则 $P(A B)=P{X=x_0}=0$，但 $A B={X=x_0}$，不是不可能事件. 故应选 C. 注　本题利用了“连续型随机变量取任何给定实数值的概率都等于0”这个性质. 实际上，选项 A、B、D 都是 $P(A B)=0$ 的充分条件，而不是必要条件.
]
]

#ezexam.question(label: n => [1987 数三 十四、数四 十四])[
设两箱内装有同种零件，第一箱装50件，有10件一等品，第二箱装30件，有18件一等品，先从两箱中任挑一箱，再从此箱中前、后不放回地任取两个零件，求：（1）先取出的零件是一等品的概率 $p$；（2）在先取的是一等品的条件下，后取的仍是一等品的条件概率 $q$.
#ezexam.solution(show-number: false)[
设 $A_i$ 为“第 $i$ 箱被挑出”（$i=1,2$），$B_j$ 为“第 $j$ 次取出的零件是一等品”（$j=1,2$）. 则由题设可知
$ P(A_1)=P(A_2)=1/2, quad P(B_1|A_1)=10/50=1/5, quad P(B_1|A_2)=18/30=3/5, $
$ P(B_1 B_2|A_1)=binom(10,2)/binom(50,2)=9/245, quad P(B_1 B_2|A_2)=binom(18,2)/binom(30,2)=51/145. $

（1）由全概率公式，先取出的零件是一等品的概率
$ p=P(B_1)=P(B_1|A_1)P(A_1)+P(B_1|A_2)P(A_2)=1/5 dot 1/2+3/5 dot 1/2=2/5. $

（2）由条件概率的定义和全概率公式，有
$ q=P(B_2|B_1)=P(B_1 B_2)/P(B_1) $
$ =5/2[P(B_1 B_2|A_1)P(A_1)+P(B_1 B_2|A_2)P(A_2)] $
$ =5/2(9/245 dot 1/2+51/145 dot 1/2)=1/4(9/49+51/29) approx 0.486. $
]
]

#ezexam.question(label: n => [1987 数四 2（5）])[
设 $A,B$ 为两事件，则 $P(A-B)$ 等于（　）.
#choices([$P(A)-P(B)$],[$P(A)-P(B)+P(A B)$],[$P(A)-P(A B)$],[$P(A)+P(B)-P(A B)$])
#ezexam.solution(show-number: false)[
解法一　由于 $A=(A-B) union (A B)$，$(A-B) inter (A B)=emptyset$，由加法公式可得 $P(A)=P(A B)+P(A-B)$，即 $P(A-B)=P(A)-P(A B)$. 因此选 C. 解法二　由文氏图可知 $B=(B-A) union (A B)$，且 $A-B$、$A B$、$B-A$ 互不相容，从而 $A-B=A-(A B)$. 于是 $P(A-B)=P(A)-P(A B)$.
#align(center)[#image("assets/1987-数四-1987-数学四-事件.svg", width: 50mm)]
]
]

#ezexam.question(label: n => [1988 数一 11（1）])[
设在三次独立试验中，事件 $A$ 出现的概率相等，若已知 $A$ 至少出现一次的概率等于 $19/27$，则事件 $A$ 在一次试验中出现的概率是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
设在一次伯努利试验中，事件 $A$ 出现的概率为 $p$，则由伯努利概型的概率计算公式知：在三次独立试验中，
$ P(A"至少发生1次")&=1-P(A"发生0次") \
&=1-binom(3,0)p^0(1-p)^(3-0)=1-(1-p)^3=frac(19,27). $
从而可知 $p=frac(1,3)$.
]
]

#ezexam.question(label: n => [1988 数一 11（2）])[
若在区间 $(0,1)$ 内任取两个数，则事件“两数之和小于 $6/5$”的概率为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
设用 $X$ 和 $Y$ 分别表示在 $(0,1)$ 中随机抽取的两个数，则 $(X,Y)$ 取值的区域是以 1 为边长的正方形，其面积为 1. 而事件 $A={X+Y<frac(6,5)}$ 所对应的区域是图中阴影部分，其面积为 $1-frac(1,2)(frac(4,5))^2=frac(17,25)$. 因此由几何概型的定义可知所求概率为 $P(A)=frac(17,25)$.
#align(center)[#image("assets/1988-数一-1988-数学一-概率区域.svg", width: 36mm)]
]
]

#ezexam.question(label: n => [1988 数三 1（5）、数四 1（5）])[
若事件 $A,B,C$ 满足等式 $A+C=B+C$，则 $A=B$.（　）
#ezexam.solution(show-number: false)[
使用图解法，取 $A=G_1 union G_2,B=G_1,C=G_2 union G_3$，则有 $A union C=B union C=G_1 union G_2 union G_3$，但 $A!=B$，故结论错误.
#align(center)[#image("assets/1988-数三-1988-数学三-事件.svg", width: 48mm)]
注：画出文氏图可以使集合和事件的运算直观、简洁.
]
]

#ezexam.question(label: n => [1988 数三 2（4）、数四 2（4）])[
设 $P(A)=0.4,P(A+B)=0.7$，若事件 $A$ 与 $B$ 互斥，则 $P(B)=$ #fillin(len: 4em)[]；若事件 $A$ 与 $B$ 独立，则 $P(B)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由 $P(A union B)=P(A)+P(B)-P(A B)$，得：
（1）若 $A,B$ 互不相容，则 $A B=nothing$，从而 $P(A B)=0$，故由加法公式得
$ P(B)=P(A union B)-P(A)=0.7-0.4=0.3. $
（2）若 $A,B$ 相互独立，则 $P(A B)=P(A)P(B)$，根据加法公式有
$ P(A union B)=P(A)+P(B)-P(A B)=P(A)+P(B)-P(A)P(B). $
得 $P(B)=frac(P(A union B)-P(A),1-P(A))=frac(0.7-0.4,1-0.4)=0.5$.
]
]

#ezexam.question(label: n => [1988 数三 十四、数四 十三])[
设玻璃杯整箱出售，每箱20只，各箱含0，1，2只残次品的概率分别为0.8，0.1，0.1，一顾客欲购买一箱玻璃杯，由售货员任取一箱，经顾客开箱随机察看4只，若无残次品，则买此箱玻璃杯，否则不买. 求：（1）顾客买此箱玻璃杯的概率 $alpha$；（2）在顾客买的此箱玻璃杯中，确实没残次品的概率 $beta$.
#ezexam.solution(show-number: false)[
设 $A_i={"箱中有"i"件残次品"}$（$i=0,1,2$），$P(A_0)=0.8,P(A_1)=0.1,P(A_2)=0.1$. 这是完备事件集. 又设 $B={"顾客买下该箱"}$，则
$ P(B|A_0)=1,quad P(B|A_1)=frac(binom(19,4),binom(20,4))=frac(4,5),quad P(B|A_2)=frac(binom(18,4),binom(20,4))=frac(12,19). $
（1）由全概率公式可知
$ alpha=P(B)=sum_(i=0)^2 P(B|A_i)P(A_i)=1times 0.8+frac(4,5)times 0.1+frac(12,19)times 0.1 approx 0.943. $
（2）由贝叶斯公式可知
$ beta=P(A_0|B)=frac(P(B|A_0)P(A_0),P(B))=frac(1times 0.8,0.943) approx 0.848. $
]
]

#ezexam.question(label: n => [1989 数一 1（4）])[
向量场 $bold(u)(x,y,z)=x y^2 bold(i)+y e^z bold(j)+x ln(1+z^2)bold(k)$ 在点 $P(1,1,0)$ 处的散度 $op("div")bold(u)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$ op("div")bold(u)|_P&=[frac(partial(x y^2),partial x)+frac(partial(y e^z),partial y)+frac(partial(x ln(1+z^2)),partial z)]|_P \
&=[y^2+e^z+frac(2x z,1+z^2)]|_((1,1,0))=2. $
]
]

#ezexam.question(label: n => [1989 数一 10（1）])[
已知随机事件 $A$ 的概率 $P(A)=0.5$，随机事件 $B$ 的概率 $P(B)=0.6$ 及条件概率 $P(B|A)=0.8$，则和事件 $A union B$ 的 $P(A union B)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$ P(A B)=P(A)P(B|A)=0.5times 0.8=0.4. $
所以 $P(A union B)=P(A)+P(B)-P(A B)=0.5+0.6-0.4=0.7$.
]
]

#ezexam.question(label: n => [1989 数一 10（2）])[
甲、乙两人独立地对同一目标射击一次，其命中率分别为0.6和0.5. 现已知目标被命中，则它是甲射中的概率为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
设 $A,B,C$ 分别表示“甲命中”“乙命中”“目标被击中”，则 $C=A union B,A C=A$. 因 $A,B$ 独立，
$ P(C)=0.6+0.5-0.6times 0.5=0.8. $
所以 $P(A|C)=frac(P(A C),P(C))=frac(P(A),P(C))=frac(0.6,0.8)=0.75$.
]
]

#ezexam.question(label: n => [1989 数三 2（5）、数四 2（5）])[
以 $A$ 表示事件“甲种产品畅销，乙种产品滞销”，则其对立事件 $overline(A)$ 为（　）.
#choices([“甲种产品滞销，乙种产品畅销”.],[“甲、乙两种产品均畅销”.],[“甲种产品滞销”.],[“甲种产品滞销或乙种产品畅销”.])
#ezexam.solution(show-number: false)[
设 $A_1$ 表示甲畅销，$A_2$ 表示乙畅销，则 $A=A_1 overline(A_2)$. 由德摩根公式，
$ overline(A)=overline(A_1 overline(A_2))=overline(A_1) union A_2. $
故选 D.
]
]

#ezexam.question(label: n => [1989 数三 4])[
设某厂家打算生产一批商品投放市场. 已知该商品的需求函数为 $P=P(x)=10e^(-x/2)$，且最大需求量为6，其中 $x$ 表示需求量，$P$ 表示价格.

（1）求该商品的收益函数和边际收益函数.（2分）

（2）求使收益最大时的产量、最大收益和相应的价格.（4分）

（3）画出收益函数的图形.（3分）
#ezexam.solution(show-number: false)[
（1）总收益为 $R=x P=10x e^(-x/2)$，$0<=x<=6$；边际收益为
$ M R=frac(dif R,dif x)=5(2-x)e^(-x/2). $
（2）令 $R'=0$，得 $x_0=2$，且
$ R''|_(x=2)=(5/2)(x-4)e^(-x/2)|_(x=2)=-5e^(-1)<0. $
故当产量为 $2$、价格为 $10e^(-1)$ 时，总收益最大，最大值为 $R(2)=20e^(-1)$.

#block(breakable:false)[
（3）列表讨论如下.
#align(center)[#table(columns:6,align:center,inset:4pt,
[$x$],[$[0,2)$],[$2$],[$(2,4)$],[$4$],[$(4,6]$],
[$R'$],[$+$],[$0$],[$-$],[],[$-$],
[$R''$],[$-$],[],[$-$],[$0$],[$+$],
[$R$],[$arrow.tr$],[极大值 $20/e$],[$arrow.br$],[拐点 $(4,40/e^2)$],[$arrow.br$])]
#align(center)[#image("assets/1989-数三-1989-数学三-收益曲线.svg",width:83mm)]
]
]
]

#ezexam.question(label: n => [1990 数一 10（2）])[
设随机事件 $A,B$ 及其和事件 $A union B$ 的概率分别是0.4，0.3和0.6，若 $overline(B)$ 表示 $B$ 的对立事件，那么积事件 $A overline(B)$ 的概率 $P(A overline(B))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
解法一：由加法公式，得 $P(A B)=P(A)+P(B)-P(A union B)=0.1$. 又 $A B union A overline(B)=A$，且两事件不相容，所以
$ P(A overline(B))=P(A)-P(A B)=0.4-0.1=0.3. $
解法二：$A overline(B)$ 与 $B$ 不相容，且 $A union B=A overline(B)union B$，故
$ P(A overline(B))=P(A union B)-P(B)=0.3. $
注：解法二中不需要条件 $P(A)=0.4$.
]
]

#ezexam.question(label: n => [1990 数三 1（5）])[
一射手对同一目标独立地进行四次射击，若至少命中一次的概率为 $80/81$，则该射手的命中率为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
设命中率为 $p$，命中次数为 $X$，则 $X~B(4,p)$. 由题设，
$ frac(80,81)=P{X>=1}=1-P{X=0}=1-(1-p)^4. $
于是 $(1-p)^4=frac(1,81)$，得 $p=frac(2,3)$. 注：“至少发生”或“至多发生”问题，往往通过对立事件求解. 在 $n$ 次独立重复试验中，至少成功一次的概率为 $1-(1-p)^n$，至少失败一次的概率为 $1-p^n$.
]
]

#ezexam.question(label: n => [1990 数三 2（4）])[
设 $A,B$ 为两随机事件，且 $B subset A$，则下列式子正确的是（　）.
#choices([$P(A+B)=P(A)$],[$P(A B)=P(A)$],[$P(B|A)=P(B)$],[$P(B-A)=P(B)-P(A)$])
#ezexam.solution(show-number: false)[
因为 $B subset A$，所以 $A+B=A$，故 $P(A+B)=P(A)$，选 A.
]
]

#ezexam.question(label: n => [1990 数三 9])[
从0，1，2，…，9十个数字中任意选出三个不同的数字，试求下列事件的概率：

$A_1=$ {三个数字中不含0和5}；

$A_2=$ {三个数字中不含0或5}.
#ezexam.solution(show-number: false)[
解法一：从十个数字中任选三个的基本事件总数为 $binom(10,3)$.
（1）只须从除 $0,5$ 外的八个数字中选三个，所以
$ P(A_1)=frac(binom(8,3),binom(10,3))=frac(7,15). $
 #block(breakable:false)[
（2）对立事件为“三个数字中含 $0$ 和 $5$”，剩下一个从八个数字中选，所以
$ P(A_2)=1-frac(binom(8,1),binom(10,3))=frac(14,15). $
]
解法二：记 $B$ 为“三个数字中不含 $0$”，$C$ 为“三个数字中不含 $5$”，则
$ P(B)=P(C)=frac(binom(9,3),binom(10,3))=frac(7,10), quad P(B C)=frac(7,15). $
于是 $P(A_1)=P(B C)=frac(7,15)$，
$ P(A_2)=P(B union C)=P(B)+P(C)-P(B C)=frac(14,15). $
]
]

#ezexam.question(label: n => [1990 数四 9])[
从0，1，2，…，9等十个数字中任意选出三个不同的数字，试求下列事件的概率：

$A_1=$ {三个数字中不含0和5}；

$A_2=$ {三个数字中含0但不含5}.
#ezexam.solution(show-number: false)[
解法一：将从十个数字中任取三个不同数字作为基本事件，基本事件总数为 $binom(10,3)$.
（1）$A_1$ 中不含 $0$ 和 $5$，只须从其余八个数字中选三个，因此
$ P(A_1)=frac(binom(8,3),binom(10,3))=frac(7,15). $
（2）$A_2$ 含 $0$，只须从其余九个数字中选两个；又不含 $5$，所以从其余八个数字中选两个，因此
$ P(A_2)=frac(binom(8,2),binom(10,3))=frac(7,30). $
解法二：记 $B$ 为“三个数字中不含 $0$”，$C$ 为“三个数字中不含 $5$”，则
$ P(B)=P(C)=frac(binom(9,3),binom(10,3))=frac(7,10), quad P(B C)=frac(binom(8,3),binom(10,3))=frac(7,15). $
从而
$ P(A_1)=P(B C)=frac(7,15), $
$ P(A_2)=P(overline(B)C)=P(C)-P(B C)=frac(7,10)-frac(7,15)=frac(7,30). $
]
]

#ezexam.question(label: n => [1990 数四 10])[
甲、乙两人独立地各进行两次射击，假设甲的命中率为0.2，乙的命中率为0.5. 以 $X$ 和 $Y$ 分别表示甲和乙的命中次数，试求 $X$ 和 $Y$ 的联合概率分布.
#ezexam.solution(show-number: false)[
由题意 $X~B(2,0.2),Y~B(2,0.5)$，根据公式 $P{X=k}=binom(n,k)p^k q^(n-k)$，可得概率分布分别为
#align(center)[#table(columns:4,align:center,[$X$],[0],[1],[2],[$p_k$],[0.64],[0.32],[0.04])]
#align(center)[#table(columns:4,align:center,[$Y$],[0],[1],[2],[$p_k$],[0.25],[0.5],[0.25])]
由 $X,Y$ 的独立性知其联合概率分布为
#align(center)[#table(columns:4,align:center,[$Y backslash X$],[0],[1],[2],[0],[0.16],[0.08],[0.01],[1],[0.32],[0.16],[0.02],[2],[0.16],[0.08],[0.01])]
]
]

#ezexam.question(label: n => [1991 数一 3（2）、数二 3（2）])[
设 $arrow(n)$ 是曲面 $2x^2+3y^2+z^2=6$ 在点 $P(1,1,1)$ 处的指向外侧的法向量，求函数 $u=sqrt(6x^2+8y^2)/z$ 在点 $P$ 处沿方向 $arrow(n)$ 的方向导数.
#ezexam.solution(show-number: false)[
外法向量可取 $arrow(n)=(4,6,2)$，单位方向为 $(2,3,1)/sqrt(14)$. 在 $P$ 点有
$ u_x=6/sqrt(14), quad u_y=8/sqrt(14), quad u_z=-sqrt(14). $
故所求方向导数为
$ (6/sqrt(14),8/sqrt(14),-sqrt(14)) dot (2,3,1)/sqrt(14)=11/7. $
]
]

#ezexam.question(label: n => [1991 数一 9、数二 9])[
在上半平面求一条向上凹的曲线，其上任一点 $P(x,y)$ 处的曲率等于此曲线在该点的法线段 $P Q$ 长度的倒数（$Q$ 是法线与 $x$ 轴的交点），且曲线在点 $(1,1)$ 处的切线与 $x$ 轴平行.
#ezexam.solution(show-number: false)[
法线与 $x$ 轴交于 $(x+y y',0)$，故法线段长为 $y sqrt(1+y'^2)$（$y'=0$ 时也成立）. 由曲率条件得
$ y''/(1+y'^2)^(3/2)=1/(y sqrt(1+y'^2)), quad y y''=1+y'^2, $
初始条件为 $y(1)=1,y'(1)=0$. 令 $p=y'$，有 $y''=p dif p/(dif y)$，从而
$ p/(1+p^2)dif p=(dif y)/y, quad y=sqrt(1+p^2). $
继续积分得 $ln(y+sqrt(y^2-1))=plus.minus(x-1)$. 结合左右两支，所求曲线为
$ y=1/2(e^(x-1)+e^(-(x-1))). $

正态分布关于均值2对称，故 $P(0<X<2)=0.3$. 因此 $P(X<0)=0.5-0.3=0.2$.
]
]

#ezexam.question(label: n => [1991 数五 1（5）])[
设 $A,B$ 为随机事件，$P(A)=0.7$，$P(A-B)=0.3$，则 $P(overline(A B))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$P(A B)=P(A)-P(A-B)=0.4$，故 $P(overline(A B))=1-0.4=0.6$.
]
]

#ezexam.question(label: n => [1991 数四 2（4）、数五 2（5）])[
设 $A$ 和 $B$ 是任意两个概率不为零的不相容事件，则下列结论中肯定正确的是
#choices([$overline(A)$ 与 $overline(B)$ 不相容.],[$overline(A)$ 与 $overline(B)$ 相容.],[$P(A B)=P(A)P(B)$.],[$P(A-B)=P(A)$.])
#ezexam.solution(show-number: false)[
*D.* 不相容意味着 $A ∩ B=∅$，所以 $A-B=A$. 补事件是否相容还取决于 $A ∪ B$ 是否为整个样本空间；又 $P(A B)=0$ 而 $P(A)P(B)>0$.
]
]

#ezexam.question(label: n => [1991 数四 12])[
一汽车沿一街道行驶，需要通过三个均设有红绿信号灯的路口，每个信号灯为红或绿与其他信号灯为红或绿相互独立，且红绿两种信号显示的时间相等，以 $X$ 表示该汽车首次遇到红灯前已通过的路口的个数. 求 $X$ 的概率分布.
#ezexam.solution(show-number: false)[
由题意 $X$ 可能取0、1、2、3. 把各路口遇到红灯的事件记为 $A_i$（$i=1,2,3$），这些事件相互独立，且概率均为 $1/2$. 于是
$ P(X=0)=1/2, quad P(X=1)=1/4, quad P(X=2)=1/8, quad P(X=3)=1/8. $
最后一项表示三个路口全为绿灯.
]
]

#ezexam.question(label: n => [1992 数一 10（1）])[
已知 $P(A)=P(B)=P(C)=1/4,P(A B)=0,P(A C)=P(B C)=1/16$，则事件 $A,B,C$ 全不发生的概率为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
因 $A B C subset A B$ 且 $0<=P(A B C)<=P(A B)=0$，得 $P(A B C)=0$. 所以
$ P(overline(A)overline(B)overline(C))&=1-P(A union B union C) \
&=1-[P(A)+P(B)+P(C)-P(A B)-P(A C)-P(B C)+P(A B C)] \
&=1-(frac(1,4)+frac(1,4)+frac(1,4)-0-frac(1,16)-frac(1,16)+0)=frac(3,8). $
]
]

#ezexam.question(label: n => [1992 数三 1（5）])[
将 C、C、E、E、I、N、S 等七个字母随机地排成一行，那么，恰好排成英语单词 SCIENCE 的概率为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
将七个字母的一种排列作为基本事件，全部基本事件为 $7!$ 个，有利基本事件为 $1times 2times 1times 2times 1times 1times 1=4$ 个. 故所求概率为
$ frac(4,7!)=frac(1,1260). $
]
]

#ezexam.question(label: n => [1992 数三 2（4）])[
设当事件 $A$ 与 $B$ 同时发生时，事件 $C$ 必发生，则（　）.
#choices([$P(C)<=P(A)+P(B)-1$],[$P(C)>=P(A)+P(B)-1$],[$P(C)=P(A B)$],[$P(C)=P(A union B)$])
#ezexam.solution(show-number: false)[
解法一：由 $C supset A B$ 得
$ P(C)>=P(A B)=P(A)+P(B)-P(A union B)>=P(A)+P(B)-1. $
故选 B. 解法二：取 $A=B=emptyset,C=Omega$，显然 $A B subset C$. 代入四选项，分别得 $1<=-1$、$1>=-1$、$1=0$、$1=0$，只有 B 正确.
]
]

#ezexam.question(label: n => [1992 数四 1（5）])[
设对于事件 $A,B,C$，有 $P(A)=P(B)=P(C)=1/4,P(A B)=P(B C)=0,P(A C)=1/8$，则 $A,B,C$ 三个事件中至少出现一个的概率为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由于 $A B C subset A B$ 且 $P(A B)=0$，得 $P(A B C)=0$. 根据加法公式，
$ P(A union B union C)&=P(A)+P(B)+P(C)-P(A B)-P(A C)-P(B C)+P(A B C) \
&=frac(1,4)+frac(1,4)+frac(1,4)-0-frac(1,8)+0=frac(5,8). $
]
]

#ezexam.question(label: n => [1992 数四 2（5）])[
设当事件 $A$ 与 $B$ 同时发生时，事件 $C$ 也发生，则（　）.
#choices([$P(C)=P(A B)$],[$P(C)=P(A union B)$],[$P(C)<=P(A)+P(B)-1$],[$P(C)>=P(A)+P(B)-1$])
#ezexam.solution(show-number: false)[
解法一：由 $C supset A B$ 得
$ P(C)>=P(A B)=P(A)+P(B)-P(A union B)>=P(A)+P(B)-1. $
故选 D. 解法二：取 $A=B=emptyset,C=Omega$，则 $A B subset C$. 四项分别成为 $1=0$、$1=0$、$1<=-1$、$1>=-1$，仅 D 正确.
]
]

#ezexam.question(label: n => [1993 数五 1（5）])[
设10件产品中有4件不合格品，从中任取两件，已知所取两件产品中有一件是不合格品，则另一件也是不合格品的概率为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
条件是两件中至少一件不合格，故所求条件概率为
$ binom(4,2)/(binom(10,2)-binom(6,2))=6/30=1/5. $
]
]

#ezexam.question(label: n => [1993 数四 2（4）])[
假设事件 $A$ 和 $B$ 满足 $P(B|A)=1$，则（　）.
#choices[$A$ 是必然事件][$P(B|overline(A))=0$][$A⊃B$][$A⊂B$]
#ezexam.solution(show-number: false)[
D，事件包含按忽略零概率集的意义理解. 由条件概率得 $P(A∩B)=P(A)$，即 $P(A∩overline(B))=0$；因此 $A$ 发生时，$B$ 以概率1发生. 严格的集合包含关系本身不能仅由此概率等式推出.
]
]

#ezexam.question(label: n => [1994 数五 1（5）])[
假设一批产品中一、二、三等品各占60%、30%、10%，从中随意取出一件，结果不是三等品，则取到的是一等品的概率为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由条件概率，所求为 $0.6/(1-0.1)=2/3$.
]
]

#ezexam.question(label: n => [1994 数四 2（4）、数五 2（5）])[
设 $0<P(A)<1$，$0<P(B)<1$，$P(A|B)+P(overline(A)|overline(B))=1$，则（　）.
#choices[事件 $A$ 和 $B$ 互不相容][事件 $A$ 和 $B$ 互相对立][事件 $A$ 和 $B$ 互不独立][事件 $A$ 和 $B$ 相互独立]
#ezexam.solution(show-number: false)[
D. 条件等价于 $P(A|B)=P(A|overline(B))$. 由全概率公式，这两者均等于 $P(A)$，故独立.
]
]

#ezexam.question(label: n => [1995 数MBA 1（6）])[
设事件 $A,B,C$ 相互独立，$P(A)=0.3$，$P(B)=0.4$，$P(C)=0.5$，则 $A,B,C$ 至少有一个发生的概率为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
利用对立事件及独立性，得 $1-(1-0.3)(1-0.4)(1-0.5)=0.79$.
]
]

#ezexam.question(label: n => [1995 数MBA 10])[
假设一商店出售的某种电器元件来自甲、乙、丙三个厂家. 三厂家生产的这种元件各占该商店存货的50%、30%、20%，每只元件在规定时间内正常工作的概率相应为0.9、0.8和0.7. 一顾客从该店购买一只电器元件，求该元件能在规定时间内正常工作的概率 $alpha$.
#ezexam.solution(show-number: false)[
由全概率公式，
$ alpha=0.5 times 0.9+0.3 times 0.8+0.2 times 0.7=0.83. $
]
]

#ezexam.question(label: n => [1995 数四 11、数五 11])[
假设一厂家生产的每台仪器，以概率0.70可以直接出厂；以概率0.30需进一步调试，经调试后以概率0.80可以出厂，以概率0.20定为不合格品不能出厂. 现该厂新生产了 $n$（$n>=2$）台仪器，假设各台仪器的生产过程相互独立. 求：

（1）全部能出厂的概率 $alpha$；

（2）其中恰好有两件不能出厂的概率 $beta$；

（3）其中至少有两件不能出厂的概率 $theta$.
#ezexam.solution(show-number: false)[
单台能出厂的概率为 $p=0.70+0.30 times 0.80=0.94$，不能出厂的概率为0.06. 由独立性及二项分布，
$ alpha=0.94^n, quad beta=binom(n,2)0.06^2 0.94^(n-2), $
$ theta=1-0.94^n-n dot 0.06 dot 0.94^(n-1). $
]
]

#ezexam.question(label: n => [1996 数五 1（5）])[
一实习生用同一台机器接连独立地制造了三个同种零件，第 $i$ 个零件是不合格品的概率为 $1/(i+1)$（$i=1,2,3$）. 以 $X$ 表示三个零件中合格品的个数，则 $P(X=2)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
恰有一个不合格，按其位置分类：$P(X=2)=1/2 times 2/3 times 3/4+1/2 times 1/3 times 3/4+1/2 times 2/3 times 1/4=11/24$.
]
]

#ezexam.question(label: n => [1996 数五 2（5）])[
设事件 $A subset B$，且 $P(B)>0$，则（　）.
#choices[$P(A)<P(A|B)$][$P(A)<=P(A|B)$][$P(A)>P(A|B)$][$P(A)>=P(A|B)$]
#ezexam.solution(show-number: false)[
B.$P(A|B)=P(A)/P(B)>=P(A)$.
]
]

#ezexam.question(label: n => [1996 数四 2（5）])[
已知 $0<P(B)<1$，且 $P((A_1 union A_2)|B)=P(A_1|B)+P(A_2|B)$，则下列成立的是（　）.
#choices[$P((A_1 union A_2)|overline(B))=P(A_1|overline(B))+P(A_2|overline(B))$][$P(A_1 B union A_2 B)=P(A_1 B)+P(A_2 B)$][$P(A_1 union A_2)=P(A_1|B)+P(A_2|B)$][$P(B)=P(A_1)P(B|A_1)+P(A_2)P(B|A_2)$]
#ezexam.solution(show-number: false)[
B. 将已知等式乘以 $P(B)$，由条件概率定义即得到B.
]
]

#ezexam.question(label: n => [1996 数四 12])[
考虑一元二次方程 $x^2+B x+C=0$，其中 $B,C$ 分别为将一枚骰子接连掷两次先后出现的点数. 求方程有实根的概率 $p$ 和有重根的概率 $q$.
#ezexam.solution(show-number: false)[
共有36个等可能结果. 实根条件为 $B^2>=4C$，当 $B=1,2,3,4,5,6$ 时，允许的 $C$ 分别有0、1、2、4、6、6个，故 $p=19/36$. 重根条件为 $B^2=4C$，对应 $(B,C)=(2,1),(4,4)$，故 $q=1/18$.
]
]

#ezexam.question(label: n => [1997 数一 1（5）])[
袋中有50个乒乓球，其中20个是黄球，30个是白球. 今有两人依次随机地从袋中各取一球，取后不放回，则第二个人取得黄球的概率是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由全概率公式，$P=20/50 times 19/49+30/50 times 20/49=2/5$.
]
]

#ezexam.question(label: n => [1997 数四 1（4）])[
设 $A,B$ 是任意两个随机事件，则 $P[(overline(A)+B)(A+B)(overline(A)+overline(B))(A+overline(B))]=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
前两因子的交为 $B$，后两因子的交为 $overline(B)$，整个事件为空集，概率为0.
]
]

#ezexam.question(label: n => [1998 数一 2（5）])[
设 $A,B$ 是两个随机事件，且 $0<P(A)<1$，$P(B)>0$，$P(B|A)=P(B|overline(A))$，则必有（　）.
#choices[$P(A|B)=P(overline(A)|B)$.][$P(A|B)!=P(overline(A)|B)$.][$P(A B)=P(A)P(B)$.][$P(A B)!=P(A)P(B)$.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [1998 数三 12])[
设有来自三个地区的各10名、15名和25名考生的报名表，其中女生的报名表分别为3份、7份和5份. 随机地取一个地区的报名表，从中先后抽出两份.

（1）求先抽到的一份是女生表的概率 $p$；

（2）已知后抽到的一份是男生表，求先抽到的一份是女生表的概率 $q$.
#ezexam.solution(show-number: false)[
设 $H_i={"报名表是第" i "区考生的"}$（$i=1,2,3$），$A_j={"第" j "次抽到的报名表是男生表"}$（$j=1,2$），则
$ P(H_1)=P(H_2)=P(H_3)=frac(1,3); \
P(A_1|H_1)=frac(7,10), quad P(A_1|H_2)=frac(8,15), quad P(A_1|H_3)=frac(20,25). quad "（1分）" $
（1）
$ p=P(overline(A)_1)&=sum_(i=1)^3 P(H_i)P(overline(A)_1|H_i) \
&=frac(1,3)(frac(3,10)+frac(7,15)+frac(5,25))=frac(29,90). quad "（3分）" $
（2）由全概公式得
$ P(A_2|H_1)=frac(7,10), quad P(A_2|H_2)=frac(8,15), quad P(A_2|H_3)=frac(20,25). quad "（4分）" $
$ P(overline(A)_1 A_2|H_1)=frac(7,30), quad P(overline(A)_1 A_2|H_2)=frac(8,30), \
P(overline(A)_1 A_2|H_3)=frac(5,30). quad "（5分）" $
$ P(A_2)&=sum_(i=1)^3 P(H_i)dot P(A_2|H_i)=frac(1,3)[frac(7,10)+frac(8,15)+frac(20,25)]=frac(61,90). quad "（6分）" \
P(overline(A)_1 A_2)&=sum_(i=1)^3 P(H_i)P(overline(A)_1 A_2|H_i)=frac(1,3)(frac(7,30)+frac(8,30)+frac(5,30))=frac(2,9). quad "（7分）" $
因此，
$ q=P(overline(A)_1|A_2)=frac(P(overline(A)_1 A_2),P(A_2))=frac(frac(2,9),frac(61,90))=frac(20,61). quad "（9分）" $
]
]

#ezexam.question(label: n => [1998 数四 1（5）])[
设一次试验成功的概率为 $p$，进行100次独立重复试验，当 $p=$ #fillin(len: 4em)[] 时，成功次数的标准差的值最大，其最大值为 #fillin(len: 4em)[].（注：第一空2分，第二空1分.）
#ezexam.solution(show-number: false)[
$frac(1,2)$；5.
]
]

#ezexam.question(label: n => [1998 数四 2（4）])[
设 $A,B,C$ 是三个相互独立的随机事件，且 $0<P(C)<1$. 则在下列给定的四对事件中不相互独立的是（　）.
#choices[$overline(A+B)$ 与 $C$.][$overline(A C)$ 与 $overline(C)$.][$overline(A-B)$ 与 $overline(C)$.][$overline(A B)$ 与 $overline(C)$.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [1999 数一 1（5）])[
设两两相互独立的三事件 $A,B$ 和 $C$ 满足条件：$A B C=emptyset$，$P(A)=P(B)=P(C)<frac(1,2)$，且已知 $P(A union B union C)=frac(9,16)$，则 $P(A)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$frac(1,4)$.
]
]

#ezexam.question(label: n => [1999 数一 8])[
设 $S$ 为椭球面 $frac(x^2,2)+frac(y^2,2)+z^2=1$ 的上半部分，点 $P(x,y,z)in S$，$pi$ 为 $S$ 在点 $P$ 处的切平面，$rho(x,y,z)$ 为点 $O(0,0,0)$ 到平面 $pi$ 的距离，求 $integral.double_S frac(z,rho(x,y,z))dif S$.
#ezexam.solution(show-number: false)[
设 $(X,Y,Z)$ 为 $pi$ 上任意一点，则 $pi$ 的方程为
$ frac(x X,2)+frac(y Y,2)+z Z=1, quad "（1分）" $
从而知
$ rho(x,y,z)=(frac(x^2,4)+frac(y^2,4)+z^2)^(-frac(1,2)). quad "（3分）" $
由 $z=sqrt(1-(frac(x^2,2)+frac(y^2,2)))$，有
$ frac(partial z,partial x)=frac(-x,2sqrt(1-(frac(x^2,2)+frac(y^2,2)))), quad frac(partial z,partial y)=frac(-y,2sqrt(1-(frac(x^2,2)+frac(y^2,2)))), $
于是
$ dif S=sqrt(1+(frac(partial z,partial x))^2+(frac(partial z,partial y))^2)dif sigma=frac(sqrt(4-x^2-y^2),2sqrt(1-(frac(x^2,2)+frac(y^2,2))))dif sigma. quad "（5分）" $
所以
$ integral.double_S frac(z dif S,rho(x,y,z))&=frac(1,4)integral.double_D (4-x^2-y^2)dif sigma \
&=frac(1,4)integral_0^(2pi) dif theta integral_0^(sqrt(2)) (4-r^2)r dif r=frac(3,2)pi. quad "（7分）" $
]
]

#ezexam.question(label: n => [2000 数一 1（5）])[
设两个相互独立的事件 $A$ 和 $B$ 都不发生的概率为 $frac(1,9)$，$A$ 发生 $B$ 不发生的概率与 $B$ 发生 $A$ 不发生的概率相等，则 $P(A)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$frac(2,3)$.
]
]

#ezexam.question(label: n => [2000 数三 2（5）])[
在电炉上安装了4个温控器，其显示温度的误差是随机的. 在使用过程中，只要有两个温控器显示的温度不低于临界温度 $t_0$，电炉就断电. 以 $E$ 表示事件“电炉断电”，而 $T_((1))<=T_((2))<=T_((3))<=T_((4))$ 为4个温控器显示的按递增顺序排列的温度值，则事件 $E$ 等于（　）.
#choices[${T_((1))>=t_0}$.][${T_((2))>=t_0}$.][${T_((3))>=t_0}$.][${T_((4))>=t_0}$.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2001 数四 2（4）])[
对于任意二事件 $A$ 和 $B$，与 $A union B=B$ 不等价的是（　）.
#choices[$A subset B$.][$overline(B) subset overline(A)$.][$A overline(B)=emptyset$.][$overline(A)B=emptyset$.]
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2002 数四 11])[
设 $A,B$ 是任意二事件，其中 $A$ 的概率不等于0和1，证明，$P(B|A)=P(B|overline(A))$ 是事件 $A$ 与 $B$ 独立的充分必要条件.
#ezexam.solution(show-number: false)[
*证* 由于 $A$ 的概率不等于0和1，知题中两个条件概率都存在.

（1）必要性. 由事件 $A$ 与 $B$ 独立，知事件 $overline(A)$ 与 $B$ 也独立，因此 $P(B|A)=P(B),P(B|overline(A))=P(B)$，从而 $P(B|A)=P(B|overline(A))$.

（2）充分性. 由 $P(B|A)=P(B|overline(A))$，可见
$ (P(A B))/(P(A))=(P(overline(A)B))/(P(overline(A)))=(P(B)-P(A B))/(1-P(A)), \
P(A B)[1-P(A)]=P(A)P(B)-P(A)P(A B), \
P(A B)=P(A)P(B), $
因此 $A$ 和 $B$ 独立.
]
]

#ezexam.question(label: n => [2003 数三 2（6）])[
将一枚硬币独立地掷两次，引进事件：$A_1=$｛掷第一次出现正面｝，$A_2=$｛掷第二次出现正面｝，$A_3=$｛正、反面各出现一次｝，$A_4=$｛正面出现两次｝，则事件（　）.
#choices[$A_1,A_2,A_3$ 相互独立.][$A_2,A_3,A_4$ 相互独立.][$A_1,A_2,A_3$ 两两独立.][$A_2,A_3,A_4$ 两两独立.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2003 数四 2（5）])[
对于任意二事件 $A$ 和 $B$，（　）.
#choices[若 $A B != emptyset$，则 $A,B$ 一定独立.][若 $A B != emptyset$，则 $A,B$ 有可能独立.][若 $A B != emptyset$，则 $B,B$ 一定独立.][若 $A B != emptyset$，则 $A,B$ 一定不独立.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2005 数一 6、数三 5、数四 6])[
从数1，2，3，4中任取一个数，记为 $X$，再从 $1,dots,X$ 中任取一个数，记为 $Y$，则 $P{Y=2}=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$13/48$.
]
]

#ezexam.question(label: n => [2006 数一 13、数四 13])[
设 $A,B$ 为随机事件，且 $P(B)>0,P(A|B)=1$，则必有
#choices([$P(A union B)>P(A)$.],[$P(A union B)>P(B)$.],[$P(A union B)=P(A)$.],[$P(A union B)=P(B)$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2007 数一 9、数三 9、数四 9])[
某人向同一目标独立重复射击，每次射击命中目标的概率为 $p (0<p<1)$，则此人第4次射击恰好第2次命中目标的概率为
#choices([$3p(1-p)^2$.],[$6p(1-p)^2$.],[$3p^2(1-p)^2$.],[$6p^2(1-p)^2$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2007 数一 16、数三 16、数四 16])[
在区间 $(0,1)$ 中随机地取两个数，则这两个数之差的绝对值小于 $1/2$ 的概率为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$3/4$.
]
]

#ezexam.question(label: n => [2009 数三 7])[
设事件 $A$ 与事件 $B$ 互不相容，则
#choices([$P(overline(A) overline(B))=0$.],[$P(A B)=P(A)P(B)$.],[$P(A)=1-P(B)$.],[$P(overline(A) union overline(B))=1$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2012 数一 14、数三 14])[
设 $A,B,C$ 是随机事件，$A$ 与 $C$ 互不相容，$P(A B)=1/2,P(C)=1/3$，则 $P(A B|overline(C))=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$3/4$.
]
]

#ezexam.question(label: n => [2014 数一 7、数三 7])[
设随机事件 $A$ 与 $B$ 相互独立，且 $P(B)=0.5,P(A-B)=0.3$，则 $P(B-A)=$
#choices([0.1.],[0.2.],[0.3.],[0.4.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2015 数一 7、数三 7])[
若 $A,B$ 为任意两个随机事件，则
#choices([$P(A B)<=P(A)P(B)$.], [$P(A B)>=P(A)P(B)$.], [$P(A B)<=(P(A)+P(B))/2$.], [$P(A B)>=(P(A)+P(B))/2$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2016 数三 7])[
设 $A,B$ 为两个随机事件，且 $0<P(A)<1$，$0<P(B)<1$，如果 $P(A bar.v B)=1$，则（　）.
#choices([$P(overline(B) bar.v overline(A))=1$],[$P(A bar.v overline(B))=0$],[$P(A union B)=1$],[$P(B bar.v A)=1$])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2016 数三 14])[
设袋中有红、白、黑球各1个，从中有放回地取球，每次取1个，直到三种颜色的球都取到时停止，则取球次数恰好为4的概率为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2/9$.
]
]

#ezexam.question(label: n => [2017 数一 7])[
设 $A,B$ 为随机事件. 若 $0<P(A)<1$，$0<P(B)<1$，则 $P(A bar.v B)>P(A bar.v overline(B))$ 的充分必要条件是（　）.
#choices([$P(B bar.v A)>P(B bar.v overline(A))$],[$P(B bar.v A)<P(B bar.v overline(A))$],[$P(overline(B) bar.v A)>P(overline(B) bar.v overline(A))$],[$P(overline(B) bar.v A)<P(B bar.v overline(A))$])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2017 数三 7])[
设 $A,B,C$ 为三个随机事件，且 $A$ 与 $C$ 相互独立，$B$ 与 $C$ 相互独立，则 $A union B$ 与 $C$ 相互独立的充分必要条件是（　）.
#choices([$A$ 与 $B$ 相互独立.],[$A$ 与 $B$ 互不相容.],[$A B$ 与 $C$ 相互独立.],[$A B$ 与 $C$ 互不相容.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2018 数一 14])[
设随机事件 $A$ 与 $B$ 相互独立，$A$ 与 $C$ 相互独立，$B C=emptyset$. 若 $P(A)=P(B)=1/2$，$P(A C bar.v A B union C)=1/4$，则 $P(C)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/4$.
]
]

#ezexam.question(label: n => [2018 数三 14])[
随机事件 $A,B,C$ 相互独立，且 $P(A)=P(B)=P(C)=1/2$，则 $P(A C bar.v A union B)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/3$.
]
]

#ezexam.question(label: n => [2019 数一 4])[
设函数 $Q(x,y)=x/y^2$. 如果对上半平面（$y>0$）内的任意有向光滑封闭曲线 $C$ 都有 $integral.cont_C P(x,y)dif x+Q(x,y)dif y=0$，那么函数 $P(x,y)$ 可取为（　）.
#choices([$y-x^2/y^3$.],[$1/y-x^2/y^3$.],[$1/x-1/y$.],[$x/y^2$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2019 数一 7、数三 7])[
设 $A,B$ 为随机事件，则 $P(A)=P(B)$ 的充分必要条件是（　）.
#choices([$P(A union B)=P(A)+P(B)$.],[$P(A B)=P(A)P(B)$.],[$P(A overline(B))=P(overline(A)B)$.],[$P(A B)=P(A overline(B))$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2020 数一 7、数三 7])[
设 $A,B,C$ 为三个随机事件，且 $P(A)=P(B)=P(C)=1/4$，$P(A B)=0$，$P(A C)=P(B C)=1/12$，则 $A,B,C$ 中恰有一个事件发生的概率为（　）.
#choices([$3/4$.],[$2/3$.],[$1/2$.],[$5/12$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2021 数一 8、数三 8])[
设 $A,B$ 为随机事件，且 $0<P(B)<1$. 下列命题中为假命题的是（　）.
#choices([若 $P(A | B)=P(A)$，则 $P(A | overline(B))=P(A)$.],[若 $P(A | B)>P(A)$，则 $P(overline(A) | overline(B))>P(overline(A))$.],[若 $P(A | B)>P(A | overline(B))$，则 $P(A | B)>P(A)$.],[若 $P(A | A union B)>P(overline(A) | A union B)$，则 $P(A)>P(B)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2022 数一 16、数三 16])[
设 $A,B,C$ 为随机事件，且 $A$ 与 $B$ 互不相容，$A$ 与 $C$ 互不相容，$B$ 与 $C$ 相互独立，$P(A)=P(B)=P(C)=1/3$，则 $P(B union C | A union B union C)=$#fillin[].
#ezexam.solution(show-number: false)[
$5/8$. 分析　本题考查条件概率、和事件、积事件及互不相容与独立的区别. 解法1　由题设，$P(A B)=P(A C)=P(A B C)=0$，$P(B C)=1/9$，所以
$ P(A union B union C)=8/9，quad P(B union C)=5/9. $
因 $B union C subset A union B union C$，所求条件概率为 $(5/9)/(8/9)=5/8$. 解法2　先由独立性得 $P(B union C)=5/9$，再由 $A$ 与 $B union C$ 互不相容，得其总和概率为 $1/3+5/9=8/9$，同样得到 $5/8$. 典型错误　计算三个事件的和时直接相加；混淆互不相容与相互独立；不知条件概率分子可化为 $P(B union C)$.
]
]

#ezexam.question(label: n => [2023 数一 17])[
设曲线 $y=y(x)$（$x>0$）经过点 $(1,2)$，该曲线上任一点 $P(x,y)$ 到 $y$ 轴的距离等于该点处的切线在 $y$ 轴上的截距.

（1）求 $y(x)$；

（2）求函数 $f(x)=integral_1^x y(t)dif t$ 在 $(0,+infinity)$ 上的最大值.
#ezexam.solution(show-number: false)[
分析　本题考查一阶非齐次线性微分方程、变上限积分函数求导、函数最大值与最小值的求法. 解　（1）曲线在 $P(x,y)$ 处的切线为 $Y-y=y'(X-x)$，其在 $y$ 轴上的截距为 $y-x y'$. 由题设 $y-x y'=x$（$x>0$），即 $y'-y/x=-1$. 解此一阶线性方程得 $y=x(C-ln x)$. 由 $y(1)=2$ 得 $C=2$，故 $y=x(2-ln x)$.

（2）由 $f(x)=integral_1^x y(t) dif t$ 得 $f'(x)=y(x)$. 由（1），当 $0<x<e^2$ 时为正，当 $x>e^2$ 时为负，因此最大值在 $x=e^2$ 处取得.
$ f(e^2)=integral_1^(e^2)t(2-ln t)dif t=1/2 t^2(2-ln t)|_1^(e^2)+1/2 integral_1^(e^2)t dif t=(e^4-5)/4. $

典型错误　不能根据题意列出正确的微分方程；将一阶非齐次线性微分方程的通解公式写错；变上限积分求导或积分计算错误.
]
]

#ezexam.question(label: n => [2023 数二 17])[
设曲线 $L:y=y(x)$（$x>e$）经过点 $(e^2,0)$，$L$ 上任一点 $P(x,y)$ 到 $y$ 轴的距离等于该点处的切线在 $y$ 轴上的截距.

（1）求 $y(x)$；

（2）在 $L$ 上求一点，使该点处的切线与两坐标轴所围三角形的面积最小，并求此最小面积.
#ezexam.solution(show-number: false)[
分析　本题考查一元函数微分学应用与一阶线性微分方程.

（1）由题设 $y-x y'=x$，解得 $y=x(C-ln x)$. 由 $y(e^2)=0$ 得 $C=2$，故 $y=2x-x ln x$.

（2）切线斜率为 $1-ln x$，在两轴上的截距分别为 $x/(ln x-1)$、$x$. 因而面积为 $S(x)=x^2/(2(ln x-1))$. 导数为 $(2x ln x-3x)/(2(ln x-1)^2)$，在 $e<x<e^(3/2)$ 时为负，在 $x>e^(3/2)$ 时为正. 故所求点为 $(e^(3/2),e^(3/2)/2)$，最小面积为 $e^3$. 典型错误　不熟悉一阶线性微分方程解法；把截距误认为距离；计算错误.
]
]

#ezexam.question(label: n => [2024 数一 2])[
设 $P=P(x,y,z)$，$Q=Q(x,y,z)$ 均为连续函数，$Sigma$ 为曲面 $z=sqrt(1-x^2-y^2)$（$x<=0,y>=0$）的上侧，则 $integral.double_Sigma P dif y dif z+Q dif z dif x=$（　）.
#choices([$integral.double_Sigma (x/z P+y/z Q) dif x dif y$],[$integral.double_Sigma (-x/z P+y/z Q) dif x dif y$],[$integral.double_Sigma (x/z P-y/z Q) dif x dif y$],[$integral.double_Sigma (-x/z P-y/z Q) dif x dif y$])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2024 数一 16、数三 16])[
设随机试验每次成功的概率为 $p$，现进行3次独立重复试验，在至少成功1次的条件下3次试验全部成功的概率为 $4/13$，则 $p=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2/3$.
]
]

#ezexam.question(label: n => [2025 数一 16])[
设 $A,B$ 为两个随机事件，且 $A$ 与 $B$ 相互独立. 已知 $P(A)=2P(B)$，$P(A union B)=5/8$，则在事件 $A,B$ 至少有一个发生的条件下，$A,B$ 中恰有一个发生的概率为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$4/5$.
]
]

#ezexam.question(label: n => [2025 数三 16])[
设 $A,B,C$ 为三个随机事件，且 $A$ 与 $B$ 相互独立，$B$ 与 $C$ 相互独立，$A$ 与 $C$ 互不相容. 已知 $P(A)=P(C)=1/4$，$P(B)=1/2$，则在事件 $A,B,C$ 至少有一个发生的条件下，$A,B,C$ 中恰有一个发生的概率为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2/3$.
]
]
