#import "../../template.typ": collection
#show: collection.with(title: "随机事件和概率分类汇编", subject: "随机事件和概率")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：随机事件和概率

#ezexam.question(label: n => [1987 数一 9（1）])[
设在一次试验中，事件 $A$ 发生的概率为 $p$，现进行 $n$ 次独立试验，则 $A$ 至少发生一次的概率为 #fillin(len: 4em)[]，而事件 $A$ 至多发生一次的概率为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1987 数一 9（2）])[
有两个箱子，第1个箱子有3个白球，2个红球，第2个箱子有4个白球，4个红球. 现从第1个箱子中随机地取1个球放到第2个箱子里，再从第2个箱子中取出1个球，此球是白球的概率为 #fillin(len: 4em)[]. 已知上述从第2个箱子中取出的球是白球，则从第1个箱子中取出的球是白球的概率为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1987 数三 2（5）])[
设 $A,B$ 为两事件且 $P(A B)=0$，则（　）.
#choices([$A$ 与 $B$ 互斥.],[$A B$ 是不可能事件.],[$A B$ 未必是不可能事件.],[$P(A)=0$ 或 $P(B)=0$.])
]

#ezexam.question(label: n => [1987 数三 十四、数四 十四])[
设两箱内装有同种零件，第一箱装50件，有10件一等品，第二箱装30件，有18件一等品，先从两箱中任挑一箱，再从此箱中前、后不放回地任取两个零件，求：（1）先取出的零件是一等品的概率 $p$；（2）在先取的是一等品的条件下，后取的仍是一等品的条件概率 $q$.
]

#ezexam.question(label: n => [1987 数四 2（5）])[
设 $A,B$ 为两事件，则 $P(A-B)$ 等于（　）.
#choices([$P(A)-P(B)$],[$P(A)-P(B)+P(A B)$],[$P(A)-P(A B)$],[$P(A)+P(B)-P(A B)$])
]

#ezexam.question(label: n => [1988 数一 11（1）])[
设在三次独立试验中，事件 $A$ 出现的概率相等，若已知 $A$ 至少出现一次的概率等于 $19/27$，则事件 $A$ 在一次试验中出现的概率是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1988 数一 11（2）])[
若在区间 $(0,1)$ 内任取两个数，则事件“两数之和小于 $6/5$”的概率为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1988 数三 1（5）、数四 1（5）])[
若事件 $A,B,C$ 满足等式 $A+C=B+C$，则 $A=B$.（　）
]

#ezexam.question(label: n => [1988 数三 2（4）、数四 2（4）])[
设 $P(A)=0.4,P(A+B)=0.7$，若事件 $A$ 与 $B$ 互斥，则 $P(B)=$ #fillin(len: 4em)[]；若事件 $A$ 与 $B$ 独立，则 $P(B)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1988 数三 十四、数四 十三])[
设玻璃杯整箱出售，每箱20只，各箱含0，1，2只残次品的概率分别为0.8，0.1，0.1，一顾客欲购买一箱玻璃杯，由售货员任取一箱，经顾客开箱随机察看4只，若无残次品，则买此箱玻璃杯，否则不买. 求：（1）顾客买此箱玻璃杯的概率 $alpha$；（2）在顾客买的此箱玻璃杯中，确实没残次品的概率 $beta$.
]

#ezexam.question(label: n => [1989 数一 1（4）])[
向量场 $bold(u)(x,y,z)=x y^2 bold(i)+y e^z bold(j)+x ln(1+z^2)bold(k)$ 在点 $P(1,1,0)$ 处的散度 $op("div")bold(u)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数一 10（1）])[
已知随机事件 $A$ 的概率 $P(A)=0.5$，随机事件 $B$ 的概率 $P(B)=0.6$ 及条件概率 $P(B|A)=0.8$，则和事件 $A union B$ 的 $P(A union B)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数一 10（2）])[
甲、乙两人独立地对同一目标射击一次，其命中率分别为0.6和0.5. 现已知目标被命中，则它是甲射中的概率为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数三 2（5）、数四 2（5）])[
以 $A$ 表示事件“甲种产品畅销，乙种产品滞销”，则其对立事件 $overline(A)$ 为（　）.
#choices([“甲种产品滞销，乙种产品畅销”.],[“甲、乙两种产品均畅销”.],[“甲种产品滞销”.],[“甲种产品滞销或乙种产品畅销”.])
]

#ezexam.question(label: n => [1989 数三 4])[
设某厂家打算生产一批商品投放市场. 已知该商品的需求函数为 $P=P(x)=10e^(-x/2)$，且最大需求量为6，其中 $x$ 表示需求量，$P$ 表示价格.

（1）求该商品的收益函数和边际收益函数.（2分）

（2）求使收益最大时的产量、最大收益和相应的价格.（4分）

（3）画出收益函数的图形.（3分）
]

#ezexam.question(label: n => [1990 数一 10（2）])[
设随机事件 $A,B$ 及其和事件 $A union B$ 的概率分别是0.4，0.3和0.6，若 $overline(B)$ 表示 $B$ 的对立事件，那么积事件 $A overline(B)$ 的概率 $P(A overline(B))=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1990 数三 1（5）])[
一射手对同一目标独立地进行四次射击，若至少命中一次的概率为 $80/81$，则该射手的命中率为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1990 数三 2（4）])[
设 $A,B$ 为两随机事件，且 $B subset A$，则下列式子正确的是（　）.
#choices([$P(A+B)=P(A)$],[$P(A B)=P(A)$],[$P(B|A)=P(B)$],[$P(B-A)=P(B)-P(A)$])
]

#ezexam.question(label: n => [1990 数三 9])[
从0，1，2，…，9十个数字中任意选出三个不同的数字，试求下列事件的概率：

$A_1=$ {三个数字中不含0和5}；

$A_2=$ {三个数字中不含0或5}.
]

#ezexam.question(label: n => [1990 数四 9])[
从0，1，2，…，9等十个数字中任意选出三个不同的数字，试求下列事件的概率：

$A_1=$ {三个数字中不含0和5}；

$A_2=$ {三个数字中含0但不含5}.
]

#ezexam.question(label: n => [1990 数四 10])[
甲、乙两人独立地各进行两次射击，假设甲的命中率为0.2，乙的命中率为0.5. 以 $X$ 和 $Y$ 分别表示甲和乙的命中次数，试求 $X$ 和 $Y$ 的联合概率分布.
]

#ezexam.question(label: n => [1991 数一 3（2）、数二 3（2）])[
设 $arrow(n)$ 是曲面 $2x^2+3y^2+z^2=6$ 在点 $P(1,1,1)$ 处的指向外侧的法向量，求函数 $u=sqrt(6x^2+8y^2)/z$ 在点 $P$ 处沿方向 $arrow(n)$ 的方向导数.
]

#ezexam.question(label: n => [1991 数一 9、数二 9])[
在上半平面求一条向上凹的曲线，其上任一点 $P(x,y)$ 处的曲率等于此曲线在该点的法线段 $P Q$ 长度的倒数（$Q$ 是法线与 $x$ 轴的交点），且曲线在点 $(1,1)$ 处的切线与 $x$ 轴平行.
]

#ezexam.question(label: n => [1991 数五 1（5）])[
设 $A,B$ 为随机事件，$P(A)=0.7$，$P(A-B)=0.3$，则 $P(overline(A B))=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1991 数四 2（4）、数五 2（5）])[
设 $A$ 和 $B$ 是任意两个概率不为零的不相容事件，则下列结论中肯定正确的是
#choices([$overline(A)$ 与 $overline(B)$ 不相容.],[$overline(A)$ 与 $overline(B)$ 相容.],[$P(A B)=P(A)P(B)$.],[$P(A-B)=P(A)$.])
]

#ezexam.question(label: n => [1991 数四 12])[
一汽车沿一街道行驶，需要通过三个均设有红绿信号灯的路口，每个信号灯为红或绿与其他信号灯为红或绿相互独立，且红绿两种信号显示的时间相等，以 $X$ 表示该汽车首次遇到红灯前已通过的路口的个数. 求 $X$ 的概率分布.
]

#ezexam.question(label: n => [1992 数一 10（1）])[
已知 $P(A)=P(B)=P(C)=1/4,P(A B)=0,P(A C)=P(B C)=1/16$，则事件 $A,B,C$ 全不发生的概率为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数三 1（5）])[
将 C、C、E、E、I、N、S 等七个字母随机地排成一行，那么，恰好排成英语单词 SCIENCE 的概率为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数三 2（4）])[
设当事件 $A$ 与 $B$ 同时发生时，事件 $C$ 必发生，则（　）.
#choices([$P(C)<=P(A)+P(B)-1$],[$P(C)>=P(A)+P(B)-1$],[$P(C)=P(A B)$],[$P(C)=P(A union B)$])
]

#ezexam.question(label: n => [1992 数四 1（5）])[
设对于事件 $A,B,C$，有 $P(A)=P(B)=P(C)=1/4,P(A B)=P(B C)=0,P(A C)=1/8$，则 $A,B,C$ 三个事件中至少出现一个的概率为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数四 2（5）])[
设当事件 $A$ 与 $B$ 同时发生时，事件 $C$ 也发生，则（　）.
#choices([$P(C)=P(A B)$],[$P(C)=P(A union B)$],[$P(C)<=P(A)+P(B)-1$],[$P(C)>=P(A)+P(B)-1$])
]

#ezexam.question(label: n => [1993 数五 1（5）])[
设10件产品中有4件不合格品，从中任取两件，已知所取两件产品中有一件是不合格品，则另一件也是不合格品的概率为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1993 数四 2（4）])[
假设事件 $A$ 和 $B$ 满足 $P(B|A)=1$，则（　）.
#choices[$A$ 是必然事件][$P(B|overline(A))=0$][$A⊃B$][$A⊂B$]
]

#ezexam.question(label: n => [1994 数五 1（5）])[
假设一批产品中一、二、三等品各占60%、30%、10%，从中随意取出一件，结果不是三等品，则取到的是一等品的概率为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1994 数四 2（4）、数五 2（5）])[
设 $0<P(A)<1$，$0<P(B)<1$，$P(A|B)+P(overline(A)|overline(B))=1$，则（　）.
#choices[事件 $A$ 和 $B$ 互不相容][事件 $A$ 和 $B$ 互相对立][事件 $A$ 和 $B$ 互不独立][事件 $A$ 和 $B$ 相互独立]
]

#ezexam.question(label: n => [1995 数MBA 1（6）])[
设事件 $A,B,C$ 相互独立，$P(A)=0.3$，$P(B)=0.4$，$P(C)=0.5$，则 $A,B,C$ 至少有一个发生的概率为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [1995 数MBA 10])[
假设一商店出售的某种电器元件来自甲、乙、丙三个厂家. 三厂家生产的这种元件各占该商店存货的50%、30%、20%，每只元件在规定时间内正常工作的概率相应为0.9、0.8和0.7. 一顾客从该店购买一只电器元件，求该元件能在规定时间内正常工作的概率 $alpha$.
]

#ezexam.question(label: n => [1995 数四 11、数五 11])[
假设一厂家生产的每台仪器，以概率0.70可以直接出厂；以概率0.30需进一步调试，经调试后以概率0.80可以出厂，以概率0.20定为不合格品不能出厂. 现该厂新生产了 $n$（$n>=2$）台仪器，假设各台仪器的生产过程相互独立. 求：

（1）全部能出厂的概率 $alpha$；

（2）其中恰好有两件不能出厂的概率 $beta$；

（3）其中至少有两件不能出厂的概率 $theta$.
]

#ezexam.question(label: n => [1996 数五 1（5）])[
一实习生用同一台机器接连独立地制造了三个同种零件，第 $i$ 个零件是不合格品的概率为 $1/(i+1)$（$i=1,2,3$）. 以 $X$ 表示三个零件中合格品的个数，则 $P(X=2)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1996 数五 2（5）])[
设事件 $A subset B$，且 $P(B)>0$，则（　）.
#choices[$P(A)<P(A|B)$][$P(A)<=P(A|B)$][$P(A)>P(A|B)$][$P(A)>=P(A|B)$]
]

#ezexam.question(label: n => [1996 数四 2（5）])[
已知 $0<P(B)<1$，且 $P((A_1 union A_2)|B)=P(A_1|B)+P(A_2|B)$，则下列成立的是（　）.
#choices[$P((A_1 union A_2)|overline(B))=P(A_1|overline(B))+P(A_2|overline(B))$][$P(A_1 B union A_2 B)=P(A_1 B)+P(A_2 B)$][$P(A_1 union A_2)=P(A_1|B)+P(A_2|B)$][$P(B)=P(A_1)P(B|A_1)+P(A_2)P(B|A_2)$]
]

#ezexam.question(label: n => [1996 数四 12])[
考虑一元二次方程 $x^2+B x+C=0$，其中 $B,C$ 分别为将一枚骰子接连掷两次先后出现的点数. 求方程有实根的概率 $p$ 和有重根的概率 $q$.
]

#ezexam.question(label: n => [1997 数一 1（5）])[
袋中有50个乒乓球，其中20个是黄球，30个是白球. 今有两人依次随机地从袋中各取一球，取后不放回，则第二个人取得黄球的概率是#fillin(len: 4em)[].
]

#ezexam.question(label: n => [1997 数四 1（4）])[
设 $A,B$ 是任意两个随机事件，则 $P[(overline(A)+B)(A+B)(overline(A)+overline(B))(A+overline(B))]=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1998 数一 2（5）])[
设 $A,B$ 是两个随机事件，且 $0<P(A)<1$，$P(B)>0$，$P(B|A)=P(B|overline(A))$，则必有（　）.
#choices[$P(A|B)=P(overline(A)|B)$.][$P(A|B)!=P(overline(A)|B)$.][$P(A B)=P(A)P(B)$.][$P(A B)!=P(A)P(B)$.]
]

#ezexam.question(label: n => [1998 数三 12])[
设有来自三个地区的各10名、15名和25名考生的报名表，其中女生的报名表分别为3份、7份和5份. 随机地取一个地区的报名表，从中先后抽出两份.

（1）求先抽到的一份是女生表的概率 $p$；

（2）已知后抽到的一份是男生表，求先抽到的一份是女生表的概率 $q$.
]

#ezexam.question(label: n => [1998 数四 1（5）])[
设一次试验成功的概率为 $p$，进行100次独立重复试验，当 $p=$ #fillin(len: 4em)[] 时，成功次数的标准差的值最大，其最大值为 #fillin(len: 4em)[].（注：第一空2分，第二空1分.）
]

#ezexam.question(label: n => [1998 数四 2（4）])[
设 $A,B,C$ 是三个相互独立的随机事件，且 $0<P(C)<1$. 则在下列给定的四对事件中不相互独立的是（　）.
#choices[$overline(A+B)$ 与 $C$.][$overline(A C)$ 与 $overline(C)$.][$overline(A-B)$ 与 $overline(C)$.][$overline(A B)$ 与 $overline(C)$.]
]

#ezexam.question(label: n => [1999 数一 1（5）])[
设两两相互独立的三事件 $A,B$ 和 $C$ 满足条件：$A B C=emptyset$，$P(A)=P(B)=P(C)<frac(1,2)$，且已知 $P(A union B union C)=frac(9,16)$，则 $P(A)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1999 数一 8])[
设 $S$ 为椭球面 $frac(x^2,2)+frac(y^2,2)+z^2=1$ 的上半部分，点 $P(x,y,z)in S$，$pi$ 为 $S$ 在点 $P$ 处的切平面，$rho(x,y,z)$ 为点 $O(0,0,0)$ 到平面 $pi$ 的距离，求 $integral.double_S frac(z,rho(x,y,z))dif S$.
]

#ezexam.question(label: n => [2000 数一 1（5）])[
设两个相互独立的事件 $A$ 和 $B$ 都不发生的概率为 $frac(1,9)$，$A$ 发生 $B$ 不发生的概率与 $B$ 发生 $A$ 不发生的概率相等，则 $P(A)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2000 数三 2（5）])[
在电炉上安装了4个温控器，其显示温度的误差是随机的. 在使用过程中，只要有两个温控器显示的温度不低于临界温度 $t_0$，电炉就断电. 以 $E$ 表示事件“电炉断电”，而 $T_((1))<=T_((2))<=T_((3))<=T_((4))$ 为4个温控器显示的按递增顺序排列的温度值，则事件 $E$ 等于（　）.
#choices[${T_((1))>=t_0}$.][${T_((2))>=t_0}$.][${T_((3))>=t_0}$.][${T_((4))>=t_0}$.]
]

#ezexam.question(label: n => [2001 数四 2（4）])[
对于任意二事件 $A$ 和 $B$，与 $A union B=B$ 不等价的是（　）.
#choices[$A subset B$.][$overline(B) subset overline(A)$.][$A overline(B)=emptyset$.][$overline(A)B=emptyset$.]
]

#ezexam.question(label: n => [2002 数四 11])[
设 $A,B$ 是任意二事件，其中 $A$ 的概率不等于0和1，证明，$P(B|A)=P(B|overline(A))$ 是事件 $A$ 与 $B$ 独立的充分必要条件.
]

#ezexam.question(label: n => [2003 数三 2（6）])[
将一枚硬币独立地掷两次，引进事件：$A_1=$｛掷第一次出现正面｝，$A_2=$｛掷第二次出现正面｝，$A_3=$｛正、反面各出现一次｝，$A_4=$｛正面出现两次｝，则事件（　）.
#choices[$A_1,A_2,A_3$ 相互独立.][$A_2,A_3,A_4$ 相互独立.][$A_1,A_2,A_3$ 两两独立.][$A_2,A_3,A_4$ 两两独立.]
]

#ezexam.question(label: n => [2003 数四 2（5）])[
对于任意二事件 $A$ 和 $B$，（　）.
#choices[若 $A B != emptyset$，则 $A,B$ 一定独立.][若 $A B != emptyset$，则 $A,B$ 有可能独立.][若 $A B != emptyset$，则 $B,B$ 一定独立.][若 $A B != emptyset$，则 $A,B$ 一定不独立.]
]

#ezexam.question(label: n => [2005 数一 6、数三 5、数四 6])[
从数1，2，3，4中任取一个数，记为 $X$，再从 $1,dots,X$ 中任取一个数，记为 $Y$，则 $P{Y=2}=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2006 数一 13、数四 13])[
设 $A,B$ 为随机事件，且 $P(B)>0,P(A|B)=1$，则必有
#choices([$P(A union B)>P(A)$.],[$P(A union B)>P(B)$.],[$P(A union B)=P(A)$.],[$P(A union B)=P(B)$.])
]

#ezexam.question(label: n => [2007 数一 9、数三 9、数四 9])[
某人向同一目标独立重复射击，每次射击命中目标的概率为 $p (0<p<1)$，则此人第4次射击恰好第2次命中目标的概率为
#choices([$3p(1-p)^2$.],[$6p(1-p)^2$.],[$3p^2(1-p)^2$.],[$6p^2(1-p)^2$.])
]

#ezexam.question(label: n => [2007 数一 16、数三 16、数四 16])[
在区间 $(0,1)$ 中随机地取两个数，则这两个数之差的绝对值小于 $1/2$ 的概率为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2009 数三 7])[
设事件 $A$ 与事件 $B$ 互不相容，则
#choices([$P(overline(A) overline(B))=0$.],[$P(A B)=P(A)P(B)$.],[$P(A)=1-P(B)$.],[$P(overline(A) union overline(B))=1$.])
]

#ezexam.question(label: n => [2012 数一 14、数三 14])[
设 $A,B,C$ 是随机事件，$A$ 与 $C$ 互不相容，$P(A B)=1/2,P(C)=1/3$，则 $P(A B|overline(C))=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2014 数一 7、数三 7])[
设随机事件 $A$ 与 $B$ 相互独立，且 $P(B)=0.5,P(A-B)=0.3$，则 $P(B-A)=$
#choices([0.1.],[0.2.],[0.3.],[0.4.])
]

#ezexam.question(label: n => [2015 数一 7、数三 7])[
若 $A,B$ 为任意两个随机事件，则
#choices([$P(A B)<=P(A)P(B)$.], [$P(A B)>=P(A)P(B)$.], [$P(A B)<=(P(A)+P(B))/2$.], [$P(A B)>=(P(A)+P(B))/2$.])
]

#ezexam.question(label: n => [2016 数三 7])[
设 $A,B$ 为两个随机事件，且 $0<P(A)<1$，$0<P(B)<1$，如果 $P(A bar.v B)=1$，则（　）.
#choices([$P(overline(B) bar.v overline(A))=1$],[$P(A bar.v overline(B))=0$],[$P(A union B)=1$],[$P(B bar.v A)=1$])
]

#ezexam.question(label: n => [2016 数三 14])[
设袋中有红、白、黑球各1个，从中有放回地取球，每次取1个，直到三种颜色的球都取到时停止，则取球次数恰好为4的概率为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2017 数一 7])[
设 $A,B$ 为随机事件. 若 $0<P(A)<1$，$0<P(B)<1$，则 $P(A bar.v B)>P(A bar.v overline(B))$ 的充分必要条件是（　）.
#choices([$P(B bar.v A)>P(B bar.v overline(A))$],[$P(B bar.v A)<P(B bar.v overline(A))$],[$P(overline(B) bar.v A)>P(overline(B) bar.v overline(A))$],[$P(overline(B) bar.v A)<P(B bar.v overline(A))$])
]

#ezexam.question(label: n => [2017 数三 7])[
设 $A,B,C$ 为三个随机事件，且 $A$ 与 $C$ 相互独立，$B$ 与 $C$ 相互独立，则 $A union B$ 与 $C$ 相互独立的充分必要条件是（　）.
#choices([$A$ 与 $B$ 相互独立.],[$A$ 与 $B$ 互不相容.],[$A B$ 与 $C$ 相互独立.],[$A B$ 与 $C$ 互不相容.])
]

#ezexam.question(label: n => [2018 数一 14])[
设随机事件 $A$ 与 $B$ 相互独立，$A$ 与 $C$ 相互独立，$B C=emptyset$. 若 $P(A)=P(B)=1/2$，$P(A C bar.v A B union C)=1/4$，则 $P(C)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2018 数三 14])[
随机事件 $A,B,C$ 相互独立，且 $P(A)=P(B)=P(C)=1/2$，则 $P(A C bar.v A union B)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2019 数一 4])[
设函数 $Q(x,y)=x/y^2$. 如果对上半平面（$y>0$）内的任意有向光滑封闭曲线 $C$ 都有 $integral.cont_C P(x,y)dif x+Q(x,y)dif y=0$，那么函数 $P(x,y)$ 可取为（　）.
#choices([$y-x^2/y^3$.],[$1/y-x^2/y^3$.],[$1/x-1/y$.],[$x/y^2$.])
]

#ezexam.question(label: n => [2019 数一 7、数三 7])[
设 $A,B$ 为随机事件，则 $P(A)=P(B)$ 的充分必要条件是（　）.
#choices([$P(A union B)=P(A)+P(B)$.],[$P(A B)=P(A)P(B)$.],[$P(A overline(B))=P(overline(A)B)$.],[$P(A B)=P(A overline(B))$.])
]

#ezexam.question(label: n => [2020 数一 7、数三 7])[
设 $A,B,C$ 为三个随机事件，且 $P(A)=P(B)=P(C)=1/4$，$P(A B)=0$，$P(A C)=P(B C)=1/12$，则 $A,B,C$ 中恰有一个事件发生的概率为（　）.
#choices([$3/4$.],[$2/3$.],[$1/2$.],[$5/12$.])
]

#ezexam.question(label: n => [2021 数一 8、数三 8])[
设 $A,B$ 为随机事件，且 $0<P(B)<1$. 下列命题中为假命题的是（　）.
#choices([若 $P(A | B)=P(A)$，则 $P(A | overline(B))=P(A)$.],[若 $P(A | B)>P(A)$，则 $P(overline(A) | overline(B))>P(overline(A))$.],[若 $P(A | B)>P(A | overline(B))$，则 $P(A | B)>P(A)$.],[若 $P(A | A union B)>P(overline(A) | A union B)$，则 $P(A)>P(B)$.])
]

#ezexam.question(label: n => [2022 数一 16、数三 16])[
设 $A,B,C$ 为随机事件，且 $A$ 与 $B$ 互不相容，$A$ 与 $C$ 互不相容，$B$ 与 $C$ 相互独立，$P(A)=P(B)=P(C)=1/3$，则 $P(B union C | A union B union C)=$#fillin[].
]

#ezexam.question(label: n => [2023 数一 17])[
设曲线 $y=y(x)$（$x>0$）经过点 $(1,2)$，该曲线上任一点 $P(x,y)$ 到 $y$ 轴的距离等于该点处的切线在 $y$ 轴上的截距.

（1）求 $y(x)$；

（2）求函数 $f(x)=integral_1^x y(t)dif t$ 在 $(0,+infinity)$ 上的最大值.
]

#ezexam.question(label: n => [2023 数二 17])[
设曲线 $L:y=y(x)$（$x>e$）经过点 $(e^2,0)$，$L$ 上任一点 $P(x,y)$ 到 $y$ 轴的距离等于该点处的切线在 $y$ 轴上的截距.

（1）求 $y(x)$；

（2）在 $L$ 上求一点，使该点处的切线与两坐标轴所围三角形的面积最小，并求此最小面积.
]

#ezexam.question(label: n => [2024 数一 2])[
设 $P=P(x,y,z)$，$Q=Q(x,y,z)$ 均为连续函数，$Sigma$ 为曲面 $z=sqrt(1-x^2-y^2)$（$x<=0,y>=0$）的上侧，则 $integral.double_Sigma P dif y dif z+Q dif z dif x=$（　）.
#choices([$integral.double_Sigma (x/z P+y/z Q) dif x dif y$],[$integral.double_Sigma (-x/z P+y/z Q) dif x dif y$],[$integral.double_Sigma (x/z P-y/z Q) dif x dif y$],[$integral.double_Sigma (-x/z P-y/z Q) dif x dif y$])
]

#ezexam.question(label: n => [2024 数一 16、数三 16])[
设随机试验每次成功的概率为 $p$，现进行3次独立重复试验，在至少成功1次的条件下3次试验全部成功的概率为 $4/13$，则 $p=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2025 数一 16])[
设 $A,B$ 为两个随机事件，且 $A$ 与 $B$ 相互独立. 已知 $P(A)=2P(B)$，$P(A union B)=5/8$，则在事件 $A,B$ 至少有一个发生的条件下，$A,B$ 中恰有一个发生的概率为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2025 数三 16])[
设 $A,B,C$ 为三个随机事件，且 $A$ 与 $B$ 相互独立，$B$ 与 $C$ 相互独立，$A$ 与 $C$ 互不相容. 已知 $P(A)=P(C)=1/4$，$P(B)=1/2$，则在事件 $A,B,C$ 至少有一个发生的条件下，$A,B,C$ 中恰有一个发生的概率为#fillin(len: 4em)[].
]
