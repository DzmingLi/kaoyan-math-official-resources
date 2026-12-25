#import "../../template.typ": collection
#show: collection.with(title: "多元函数的概念与极限分类汇编", subject: "多元函数的概念与极限")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：多元函数的概念与极限

#ezexam.question(label: n => [1994 数一 2（2）、数二 2（2）])[
二元函数 $f(x,y)$ 在点 $(x_0,y_0)$ 处两个偏导数 $f_x(x_0,y_0)$、$f_y(x_0,y_0)$ 存在，是 $f(x,y)$ 在该点连续的（　）.
#choices[充分条件而非必要条件][必要条件而非充分条件][充分必要条件][既非充分条件又非必要条件]
#ezexam.solution(show-number: false)[
D. 函数 $x y/(x^2+y^2)$ 在原点补定义为零后，两偏导数存在却不连续；函数 $sqrt(x^2+y^2)$ 连续，但在原点的两偏导数均不存在.
]
]

#ezexam.question(label: n => [2007 数二 7])[
二元函数 $f(x,y)$ 在点 $(0,0)$ 处可微的一个充分条件是
#choices([$lim_((x,y)->(0,0))[f(x,y)-f(0,0)]=0$.],[$lim_(x->0)(f(x,0)-f(0,0))/x=0$，且 $lim_(y->0)(f(0,y)-f(0,0))/y=0$.],[$lim_((x,y)->(0,0))(f(x,y)-f(0,0))/sqrt(x^2+y^2)=0$.],[$lim_(x->0)[f'_x(x,0)-f'_x(0,0)]=0$，且 $lim_(y->0)[f'_y(0,y)-f'_y(0,0)]=0$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2012 数一 3])[
如果函数 $f(x,y)$ 在点 $(0,0)$ 处连续，那么下列命题正确的是
#choices([若极限 $lim_((x,y)->(0,0))f(x,y)/(|x|+|y|)$ 存在，则 $f(x,y)$ 在点 $(0,0)$ 处可微.],[若极限 $lim_((x,y)->(0,0))f(x,y)/(x^2+y^2)$ 存在，则 $f(x,y)$ 在点 $(0,0)$ 处可微.],[若 $f(x,y)$ 在点 $(0,0)$ 处可微，则极限 $lim_((x,y)->(0,0))f(x,y)/(|x|+|y|)$ 存在.],[若 $f(x,y)$ 在点 $(0,0)$ 处可微，则极限 $lim_((x,y)->(0,0))f(x,y)/(x^2+y^2)$ 存在.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2012 数三 11])[
设连续函数 $z=f(x,y)$ 满足 $lim_((x,y)->(0,1))(f(x,y)-2x+y-2)/sqrt(x^2+(y-1)^2)=0$，则 $lr(dif z)|_(0,1)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2dif x-dif y$.
]
]

#ezexam.question(label: n => [2020 数二 5])[
关于函数 $f(x,y)=cases(x y & x y!=0,x & y=0,y & x=0)$，给出以下结论：

① $f_x(0,0)=1$；② $f_(x y)(0,0)=1$；③ $lim_((x,y)->(0,0))f(x,y)=0$；④ $lim_(y->0)lim_(x->0)f(x,y)=0$. 其中正确的个数为（　）.
#choices([$4$.],[$3$.],[$2$.],[$1$.])
#ezexam.solution(show-number: false)[
B.
]
]
