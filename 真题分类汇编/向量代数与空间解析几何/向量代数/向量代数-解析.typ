#import "../../template.typ": collection
#show: collection.with(title: "向量代数分类汇编", subject: "向量代数")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：向量代数

#ezexam.question(label: n => [1994 数三 3（5）])[
如图，设曲线方程为 $y=x^2+1/2$，梯形 $O A B C$ 的面积为 $D$，曲边梯形 $O A B C$ 的面积为 $D_1$，点 $A$ 的坐标为 $(a,0)$，$a>0$. 证明：$D/D_1<3/2$.
#cetz.canvas({
 import cetz.draw: *
 line((-.3,0),(2.3,0),mark:(end:"stealth")); content((2.4,0),$x$)
 line((0,-.3),(0,2.8),mark:(end:"stealth")); content((.2,2.8),$y$)
 line((0,.5),(1.5,2.75),(1.5,0))
 line(..range(0,51).map(i=>{let x=1.5*i/50; (x,x*x+.5)}))
 content((-.15,-.15),$O$); content((1.5,-.2),$A$); content((1.7,2.75),$B$); content((-.2,.5),$C$)
 content((1.1,.8),$y=x^2+1/2$)
})
#ezexam.solution(show-number: false)[
$D_1=integral_0^a (x^2+1/2)dif x=a^3/3+a/2$，$D=a(a^2+1)/2$. 故
$ D/D_1=3/2 (a^2+1)/(a^2+3/2)<3/2. $
]
]

#ezexam.question(label: n => [1995 数一 1（3）、数二 1（3）])[
设 $(arrow(a) times arrow(b))dot arrow(c)=2$，则 $[(arrow(a)+arrow(b))times(arrow(b)+arrow(c))]dot(arrow(c)+arrow(a))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
展开混合积后，非零项为 $(arrow(a) times arrow(b))dot arrow(c)$ 与 $(arrow(b) times arrow(c))dot arrow(a)$，两项均为2，故答案为4.
]
]

#ezexam.question(label: n => [2020 数一 3])[
设函数 $f(x,y)$ 在点 $(0,0)$ 处可微，$f(0,0)=0$，$bold(n)=((partial f)/(partial x),(partial f)/(partial y),-1)|_((0,0))$，非零向量 $bold(a)$ 与 $bold(n)$ 垂直，则（　）.
#choices([$lim_((x,y)->(0,0))abs(bold(n) dot (x,y,f(x,y)))/sqrt(x^2+y^2)$ 存在.],[$lim_((x,y)->(0,0))abs(bold(n) times (x,y,f(x,y)))/sqrt(x^2+y^2)$ 存在.],[$lim_((x,y)->(0,0))abs(bold(a) dot (x,y,f(x,y)))/sqrt(x^2+y^2)$ 存在.],[$lim_((x,y)->(0,0))abs(bold(a) times (x,y,f(x,y)))/sqrt(x^2+y^2)$ 存在.])
#ezexam.solution(show-number: false)[
A.
]
]
