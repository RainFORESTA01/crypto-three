<h1 align="center">crypto三面任务报告</h1>

# 一.基础论文

 

#### 对于论文7--14节主要内容的理解：

- 关于多维的定义与目的：

多维指多列编码，把信息摊开到每列里，让每列信息变少最后合起来仍是完整信息

> 然后第八节作者统计了N维的实验找最优列数看成功率然后发现5--30列成功率较低。然后展示了多维能提速。

接着作者使用了余数并且构造两列，具体如下：

把"用 LLL 算法解子集和问题"这件事，从传统的一列数据改成了多列数据来编码同一个问题。

就把大数字拆开成两个小数字，**对于如何拆：**

<img src="C:\Users\cyl\AppData\Roaming\Typora\typora-user-images\image-20261123200959044.png" alt="image-20261123200959044" style="zoom:50%;" /> 



`好处：算的快，更容易找对`

**1.算的快：**以前格子里装的是几十个比特的大数(比如20 位的数字),计算机算这种大数得用"多精度运算"。把大数拆成小数后,每个数字够小到能被机器**一次性**装进寄存器(论文叫"单精度"，即：这个数字没超过这个容量，CPU 一条指令就能把它整个拿来算完),运算速度提升几百倍。

**2.更容易找对：**拆成两列小数后,正确答案那一行显得格外短、格外突出,LLL 一眼就认出它



`代价：怎么找k`

**eg**.把 68 拆成"余数 8、商 4"之后,原来的等式 `68 参与求和 = 目标` 就散成了两份:余数那列的和、商那列的和。要证明"两列拼回去仍然是同一个答案",得额外知道一个参数 k(即在该例子中为"选中那些数时,余数加起来跨越了几个 15")。

实际k是一个随具体题目变化的整数，大概在几十。作者先用"答案里约一半是 1"估一个大概值，再在它附近逐个试。



> 关于估计k和列数为什么是2列：
>
> - 怎么估计k：
>
> <img src="C:\Users\cyl\AppData\Roaming\Typora\typora-user-images\image-20261123205151660.png" alt="image-20261123205151660" style="zoom:50%;" /> 
>
> 
>
> 25怎么出来的：并不是精确，是一个估算出的数量级，其中作者在定义k时让
>
> "所有选中数的余数之和 = k·r + m"。然后因为m比较小，即可以近似为k=和/r
>
> 怎么算余数的和：
>
> <img src="C:\Users\cyl\AppData\Roaming\Typora\typora-user-images\image-20261123211926523.png" alt="image-20261123211926523" style="zoom:50%;" /> 
>
> 然后推导25
>
> <img src="C:\Users\cyl\AppData\Roaming\Typora\typora-user-images\image-20261123212035928.png" alt="image-20261123212035928" style="zoom:50%;" /> 
>
> **one.为什么"余数平均是 r/2"？** 余数一定落在 0 到 r−1 之间（比如 r=100 时就是 0～99），这些数有大小有小的。一堆数平均下来大概落在正中间，也就是 r/2 ≈ 50。这是统计上的粗略估计，不是精确值。所以 k 也只能估个大概。
>
> 
>
> - 列数的选择为什么是2： 
>
> <img src="C:\Users\cyl\AppData\Roaming\Typora\typora-user-images\image-20261123205346028.png" alt="image-20261123205346028" style="zoom:50%;" /> 
>
> 



**注意：**第 10–11 节将一维系数拆为商和余数；这不等于增加了两个独立的原始约束。（两个不独立，用k能拼回去）而是把一个方程拆成两个。

<img src="D:\study\ctf\crypto hack\assets\image-20261124172334139.png" alt="image-20261124172334139" style="zoom:50%;" /> 





#### 补充知识点：

+ **第一部分子集和问题：**从一堆数字里挑几个,让它们加起来正好等于一个目标数

<img src="D:\study\ctf\crypto hack\assets\image-20261124111344157.png" alt="image-20261124111344157" style="zoom:50%;" /> 

论文里用01开关表示。0代表不选该数字，1代表选择该数字。即用选择的数字乘以开关（0或者1）。

然后加起来对应公式里的这个：

![image-20261124112338996](D:\study\ctf\crypto hack\assets\image-20261124112338996.png) 

>  拿上面的例子就是3 * 0+7 * 1+11 * 0+16 * 1+20 * 0

---



- **密度相关问题：**密度衡量数字的个数相对数字有多大，分子指数字的个数。分母 log₂(max) ≈ 最大数的二进制位数（严格来说差 1）

<img src="D:\study\ctf\crypto hack\assets\image-20261124114358637.png" alt="image-20261124114358637" style="zoom:50%;" /> 

> 为什么会差1：**分母 log₂(max) 是"位数减 1"（对 2 的整数次幂这种恰好情况），或者说"大约是位数"**。拿16举例：16 = 1×2⁴ + 0×2³ + 0×2² + 0×2¹ + 0×2⁰。它最高用到 2⁴（所以 log₂=4），但要从 2⁰ 数到 2⁴，一共 5 个格子（所以二进制写成 10000 是 5 位）。
>
> 为什么不直接用位数：
>
> 1. **差 1 无关紧要。** 密度是个粗略的难度指标，用来判断"低密度好解 / 密度≈1 难解"。
> 2. 惯例。



密度越低越好解，密度约等于 1 附近最难解：具体如图：

<img src="D:\study\ctf\crypto hack\assets\image-20261124114748531.png" alt="image-20261124114748531" style="zoom:50%;" /> 

论文里公式如下：

![image-20261124113526846](D:\study\ctf\crypto hack\assets\image-20261124113526846.png) 

---



- **论文中独立数据列、商余拆分和进位猜测之间的区别。**



独立数据列：作者做了一组探索性实验：往格矩阵里塞不同数量的**随机数据列**（1、2、3、5…100、200 列），看 LLL 成功率。（随机独立列。它们互相统计独立，线性无关）

> 但"独立"是前提，论文里说：**简单复制数据列不会奏效**，任何让列"线性相关"的操作都无效。



商余拆分：作者原本想用"取余数"造很多独立列，但发现每多一列就要多猜一个k，代价太大，于是**折中到只用两列**。

> 具体如下：只选**一个**除数 `r`，把每个数 `aᵢ` 拆成两半：余数 `sᵢ = aᵢ mod r`（第一列）和商 `pᵢ = aᵢ ÷ r`（第二列）。



进位猜测：因为取余数会丢信息，eg.68 ÷ 15 = 4 余 8。只留了余数8，不知道商几。所以目标和必须写成M = (M mod r) + k·r。那怎么猜k：

> 用"答案里约一半是 1"估出 `k≈n/4`，再在 ±3 内逐个试（97% 真值落在 ±2）。
>
> 注意：第 9 节的多独立列方案每列一个除数、各带一个 k，组合数随列数指数增长，太大了不可行。第 10 节的商余拆分只用一个除数 r，余数与商由同一个进位 k 关联。
>
> 



|    name    |     出处      |                             区别                             |
| :--------: | :-----------: | :----------------------------------------------------------: |
| 独立数据列 | 第8节性能试验 | 实验筛出来的一个**理想性质**：列要够多、且各列携带不重叠的信息。 |
|  商余拆分  |    10-11节    |     是实验的**具体构造方法**，用一个kl把大数字变成小数字     |
|  进位猜测  |     第9节     |                      需要猜测的进位商k                       |



三者的因果链：想要独立列的好处（①）→ 用商余拆分去造列（②）→ 却引入猜 k 的代价（③）→ 代价指数涨 → 折中只造 2 列。

> 独立数据列是第 8 节实验追求的性质，但猜 k 的指数代价让多列不可行；于是第 10 节改用商余拆分造两列，它虽不严格独立，但靠单精度运算同样实现了提速 



---



# 二.关于记号与模型的理解

- one.  x是上文所讲的开关，1是选，0是不选。

（该公式指x 有 n 个位置，每个位置只能填 0 或 1）

$$
\qquad x\in\{0,1\}^n,
$$

对于固定一维子集和问题（对应位置相乘再相加得M：`a₁x₁ + a₂x₂ + ... + aₙxₙ`）

$$
a^T x=M\qquad
$$

>  格秩是格基中独立生成向量的数量；环境维数是格向量坐标所在空间的维数。

 

- two.

$$
R=[\,2I_n\mid Ca\,]\in\mathbb Z^{n\times(n+1)},\qquad
u=(\mathbf1_n^T,CM).
$$

> Ca指正整数C乘数列a，ℤ^{n×(n+1)}指元素都是整数且行列为n*n+1，1ₙᵀ指n 个 1 组成的向量（转置符号 ᵀ 只是说它是横着写的），CM指给目标M也乘以一个正整数C。
>
> **关于C 取多大？** 不是越大越好（太大数值会溢出、LLL 变慢）。`C=2¹⁰=1024`最好，论文实验下来这个量级效果最佳。
>
> （关于为什么乘以C：让LLL优先保证方程成立。如图所示：<img src="D:\study\ctf\crypto hack\assets\image-20261127170510483.png" alt="image-20261127170510483" style="zoom:50%;" />)
>
> 
>
> 
>
> **为什么这么造**：左边 `2Iₙ` 负责造出 ±1 答案形状；右边 `Ca` 负责塞进方程；`u` 提供相减时要扣掉的常数。如果代入论文例子（n=5，a=68,43,85,53,111，M=121）就如图所示：
>
> <img src="D:\study\ctf\crypto hack\assets\image-20261127165340179.png" alt="image-20261127165340179" style="zoom:50%;" /> 
>
> 这个的运行步骤：先取论文的答案z=x=10010，算zᵀR − u（相差的向量。cvp就是找让这个向量最短的z）
>
> <img src="D:\study\ctf\crypto hack\assets\image-20261127165522574.png" alt="image-20261127165522574" style="zoom:50%;" /> 
>
> （选第 1、4 个数（`68` 和 `53`）加起来等于 `121`，而取了第 1、4 行算出的 `zᵀR`，减掉 `u` 后得到干净的 ±1 向量，长度平方正好 `n`。这**证明**了 `z=x` 是对的。）



- three.

| 构造              | 行基矩阵                                     |         格秩 | 环境维数 |
| ----------------- | -------------------------------------------- | -----------: | -------: |
| 直接 CVP          | \(R\)，目标 \(u\),(**`R = [2Iₙ |Ca]`**)      |            n |  \(n+1\) |
| 增广短向量构造    | \(S=\begin{pmatrix}R\\u\end{pmatrix}\)       | 通常 \(n+1\) |  \(n+1\) |
| Kannan CVP-to-SVP | \(E_h=\begin{pmatrix}R&0\\u&h\end{pmatrix}\) |      \(n+1\) |  \(n+2\) |

把这个表格以图例形式如图：

<img src="D:\study\ctf\crypto hack\assets\image-20261127162717456.png" alt="image-20261127162717456" style="zoom:50%;" /> 

> **注意为什么把钥匙 0/1 换成 ±1：**
>
> `xᵢ` 是 0 或 1，但 LLL 需要长度固定又短的向量，0和1 向量的长度取决于选了几个数，但是忽长忽短。所以把每个 `xᵢ` 换成 `2xᵢ−1`，那么选就是`+1`，不选就是`−1`。这样不管答案是什么，向量长度**平方**永远是 `n`（n 个 ±1，每个平方都是 1）。



**格秩看行数，环境维度看列数**。三种构造的行数是 `n`、`n+1`、`n+1`，列数是 `n+1`、`n+1`、`n+2`。所以说`n, n+1, n+2` 不是"格秩一路增大"的序列——Kannan 那个 `n+2` 是**列数**（环境维度），它的格秩其实还是 `n+1`。

> 注意：对于为什么格秩是行数，环境维数是列数：
>
> <img src="D:\study\ctf\crypto hack\assets\image-20261127171901917.png" alt="image-20261127171901917" style="zoom:50%;" /> 
>
> 
>
> 1. 对于cvp：第 **n+1 列放 `Ca`**：让格点带上 `C·aᵀz`。目标 `u` 最后那个 `CM` 减掉它，得到 C(aᵀz−M)；
>
> 对整数向量 \(z\)，
>
> $$
> \|z^TR-u\|^2=\|2z-\mathbf1_n\|^2+C^2(a^Tz-M)^2\ge n.
> $$
>
> - 第一项 `‖2z−1ₙ‖²`：如果 `z` 是正确的 0/1 答案，`2z−1` 就是一整串 ±1，n 个坐标每个平方都是 1，加起来正好 **n**。
> - 第二项 `C²(aᵀz−M)²`：如果 `z` 满足原方程 `aᵀz=M`，这一项变成 **0**。
>
> 所以只有正确答案能让这个距离平方小到n。
>
> 
>
> 2. 增广：把u变成一行塞进格基，使最近点向量`zᵀR − u`在格里面。因为只加了一个生成向量，没加新坐标，所以列数还是n+1.
>
> $$
> (x^T,-1)S=(2x-\mathbf1_n,0),
> $$
>
> 长度平方为 \(n\)。但该向量不一定是最短向量，也不一定出现在 LLL 输出基中。另须检查
>
> $$
> \det S=2^{n-1}C\left(2M-\sum_i a_i\right).
> $$
>
> 若 \(2M=\sum_i a_i\)，则 \(S\) 秩降为 \(n\)。
>
> 
>
> 3. kannan：给每个向量补一个坐标 h，给`R` 的行补 0，`u` 行补 h。这样正确答案对应的向量末尾是 `−h`。行数还是n+1没变，多了一列标记。
>
> 
>
> Kannan 构造的一般格向量为
> $$
> (z^T,\ell)E_h=(2z+\ell\mathbf1_n,\ C(a^Tz+\ell M),\ \ell h).
> $$
>
> 正确答案对应 `ℓ=−1`，得到 `(2x−1ₙ, 0, −h)`，长度平方 `n+h²`。这里的解码套路就是从 LLL 输出里挑**末坐标是 ±h** 的向量然后把它整体翻到 `−h` 最后检查中间那段坐标是 0而且前 n 个是 ±1 
>
> Kannan 构造也不保证目标向量必为最短向量。





# 三.论文复现



- #### **第一步：论文第 7–9 节和第 10–11 节方法的区别，以及推导商余分解中的进位关系过程。**

区别：前者要造很多个独立列，每列各拆一个k；后者改用一个余数拆出两列，让两列共用一个k。

推导过程：

> 对于符号的解释理解：把每个数 `aᵢ` 除以 r，写成商 × r + 余数的形式：`aᵢ = r·qᵢ + sᵢ`；同理目标 `M = r·q₀ + s₀`。这里 `sᵢ, s₀` 都是除数 r 的余数（在 0 到 r−1 之间）。`q` 是商。

$$
a_i=rq_i+s_i,\qquad M=rq_0+s_0,\qquad 0\le s_i,s_0<r,
$$

1. **第一步：把拆开的形式代会原方程（Σaᵢxᵢ = M），即：**

```
Σ (r qᵢ + sᵢ) xᵢ  =  r q₀ + s₀
r·Σqᵢxᵢ + Σsᵢxᵢ  =  r q₀ + s₀
用向量记号：  r·(qᵀx) + sᵀx = r·q₀ + s₀
```

> `q、s、x` 都是长度为 5 的一串数，`qᵀx` 就是"对应位置相乘再相加"（点积）。拿论文的例子就是：
>
> <img src="D:\study\ctf\crypto hack\assets\向量记号的具体数字展开_论文例子r15.png" alt="向量记号的具体数字展开_论文例子r15" style="zoom:30%;" /> 

2. **第二步，两边取模逼出k。**

> 即余数之和跟目标余数除以 r 同余，所以取模把所有带r的整项消去剩下余数。

```
sᵀx ≡ s₀ (mod r)
即：sᵀx − s₀ = k·r
```

3. **第三步，代回消元**

> 把 `sᵀx = s₀ + kr` 代回第①步的 `r(qᵀx) + sᵀx = rq₀ + s₀`：
>
> ```
> r·(qᵀx) + (s₀ + k r)  =  r q₀ + s₀
> 两边减 s₀：  r·(qᵀx) + k r = r q₀
> 两边除以 r： qᵀx = q₀ − k        （式 2）
> ```

而只要猜到整数k，余数列和商列就出来了。
$$
s^Tx=s_0+kr,\qquad q^Tx=q_0-k.
$$

然后拿论文里的数字`r=15`、`a=[68,43,85,53,111]`、`M=121`、`c = 1111`  (放大倍数，论文写的 10 位数） 。拆成余数 `s=[8,13,10,8,6]` 和商 `p=[4,2,5,3,7]`，`m=1、p0=8`。推演如上图小字。

4. **第四步，猜k**

**论文第 9 节公式：`k ≈** (余数之和 × 1/2) / r`。 

eg.论文例子余数之和 = 8+13+10+8+6 = 45

所以 `k = floor(45 × 0.5 / 15) = 1`。

5. **第五步，造矩阵**

6 行 × 8 列，前 5 列是"开关"列，第 6、7 列是数据列，第 8 列是标记列。

- 前 5 行 i：第 i 列填 2，第 6 列填 `c×sᵢ`，第 7 列填 `c×pᵢ`，最后一列 0。

- 第 6 行：前 5 列全填 1，第 6 列填 `c×(余数)`，第 7 列填 `c×(商)`（这两个数字是由k决定的），最后一列填 1。

以论文里的数据举例就是

<img src="D:\study\ctf\crypto hack\assets\image-20261127215710183.png" alt="image-20261127215710183" style="zoom:50%;" /> 

然后把答案拼出来就是b1+b4-b6，这个结果等于0时LLL就找对了

![image-20261127220108435](D:\study\ctf\crypto hack\assets\image-20261127220108435.png)

最后跑完LLL之后检查最后一列是 ±1（满足）、两个数据列都是 0（满足）、前 5 列都是 ±1（满足）。

然后按理论推导，最后一列是 −1 时，前 5 列里"和它**异号**"的位置就是选中的。



- #### **第二步，说明 \(k\) 如何参与论文的格构造，错误猜测为何可能丢失解，以及进位搜索成本如何计入实验**



1. **k 怎么参与格构造**：k 只出现在矩阵最后一行的两个数据格：`c(s0+kr)` 和 `c(q0-k)`。k 对了，短向量的两个数据列才会同时变成 0。



2. **错误猜测为什么丢解**：底行错了会导致真正的 0/1 解对应的向量不再是这个格里的短向量，然后LLL 找到的短向量数据列非 0 而使检查失败。



3. **进位搜索成本怎么计入实验**：每换一个 k 就要**重新造矩阵、重新跑一次 LLL**。论文从初值上下各试 3 个（最多 7 次），每个实例最多 100 轮 LLL、每轮最多 10 次配对化简。实验表格除了成功率，还要记录 LLL 调用次数和 CPU 时间，不能只写成功率。



- #### **其余解释**

1. **秩 / 格秩 / 环境维数**

   - 线性方程组只有 1 个式子 `Σaᵢxᵢ=M`，例子有5 个未知数，秩 = 1

   (**线性方程的秩就是系数矩阵的秩，即独立方程（或独立未知数）的个数**)，所以解不唯一，要靠"短向量"来挑。而秩决定了解的结构

   

   - 矩阵 6 行 8 列，6 个行向量线性无关，所以**格秩 = 6**；**环境维数 = 8**（5 个开关列 + 2 个数据列 + 1 个标记列）。

    **格秩是格里独立向量的个数。**比如n+1 个基向量若都是独立的，格秩就是 n+1。

   

   -  环境维数指这些向量所在外层空间的维数。攻击里每个向量长 n+1 位，环境维数就是 R^(n+1)。

     关键关系：**格秩 ≤ 环境维数。格秩 = 环境维数**  时叫满秩格，才有行列式 det(L)=|det(基)|；缺秩时行列式为零，得用“子格的行列式”来描述格的粗细。

     

   - 三个概念有区别：方程组的秩说的是约束个数；格秩说的是基向量个数；环境维数说的是每个向量有多少个坐标。

     

2. **LLL 的保证边界**
   - **第一条向量不长**
   - **整个基都有界**



3. **为什么针对特定背包结构的攻击 ≠ LLL 能解所有子集和。**

   因为LLL只是挑出短的出来，并没有办法锁定答案。

   如果是低密度背包的话（密钥数字大，个数少）整个里只有一个短的那么答案很容易出来，

   但如果是高密度背包（数字小，个数多）每个解在格里都变成差不多的短向量，即真的答案里还混着各种别的短向量。LLL没有办法区分





- #### **第三步，实现论文第 10–12 节的小规模复现路径**

复现步骤：

<img src="D:\study\ctf\crypto hack\assets\image-20261127225036269.png" alt="image-20261127225036269" style="zoom:50%;" /> 

#### 1. 已知答案的单元测试(实验A)

代码如下

````
a=[68,43,85,53,111]
M=121
r=15
k=1
c=1111

s=[]
p=[]
for v in a:
    s.append(v % r)
    p.append(v // r)
m=M%r
p0=M//r

B=Matrix(ZZ,6,8)
for i in range(5):
    B[i,i]=2
    B[i,5]=c*s[i]
    B[i,6]=c*p[i]
for i in range(5):
    B[5,i]=1
    B[5,5]=c*(k*r+m)
    B[5,6]=c*(p0-k)
    B[5,7]=1
Bred=B.LLL()
print(Bred)

z=Bred[0]#
x=[]
for i in range(5):
    x.append((1-z[7]*z[i])//2)
print(x)

total=0
for i in range(5):
    total=total+a[i]*x[i]
print(total)

````



>  取第一行 `Bred[0]`，按公式 `(1 − z[7]×z[i])/2` 把 ±1 翻回 0/1，得到 `x`。最后算 `a[i]×x[i]` 的总和，`print(total)`打出 **121**，就复现成功了。



<img src="D:\study\ctf\crypto hack\assets\image-20261128000606675.png" alt="image-20261128000606675" style="zoom:50%;" /> 





#### 2. 求解器仅接收公开输入的独立实验(实验B)

代码如下

````
a=[68,43,85,53,111]
M=121
r=15
c=1111

s=[]
p=[]
for v in a:
    s.append(v % r)
    p.append(v // r)
m=M%r
p0=M//r

for k in range(6):

    B=Matrix(ZZ,6,8)
    for i in range(5):
        B[i,i]=2
        B[i,5]=c*s[i]
        B[i,6]=c*p[i]
    for i in range(5):
        B[5,i]=1
        B[5,5]=c*(k*r+m)
        B[5,6]=c*(p0-k)
        B[5,7]=1


    Bred=B.LLL()
    z=Bred[0]
    x=[]
    for i in range(5):
        x.append((1-z[7]*z[i])//2)

    total=0
    for i in range(5):
        total=total+a[i]*x[i]
    
    if total==M:
        print("k= ",k,"x= ",x,"total= ",total)
        break

````



```sage
for k in range(6):
```

k 依次等于 0、1、2、3、4、5，每个都跑一遍下面全部代码。因为只有 5 个数，进位不会超过 5。



![image-20261128002314511](D:\study\ctf\crypto hack\assets\image-20261128002314511.png)



两遍记录

<img src="D:\study\ctf\crypto hack\assets\image-20261128002934914.png" alt="image-20261128002934914" style="zoom:50%;" /> 





# 四.三种构造的比较实验



#### 1. 关于直接CVP

- **实例A**（以下以C=4为例）

one.先造格

结果如图所示

<img src="D:\study\ctf\crypto hack\assets\image-20261128114301470.png" alt="image-20261128114301470" style="zoom:50%;" /> 



two.然后LLL预处理

<img src="D:\study\ctf\crypto hack\assets\image-20261128114538822.png" alt="image-20261128114538822" style="zoom:50%;" /> 



three.Babai找最近点

<img src="D:\study\ctf\crypto hack\assets\image-20261128120150802.png" alt="image-20261128120150802" style="zoom:50%;" /> 



four.解码运算

<img src="D:\study\ctf\crypto hack\assets\image-20261128120556747.png" alt="image-20261128120556747" style="zoom:50%;" /> 





整个步骤完整代码如下（CVPA.sage）：

````
a=[68,43,85,53,111]
M=121
n=5
C=4
R=Matrix(ZZ,n,n+1)
for i in range(n):
    R[i,i]=2
    R[i,n]=C*a[i]
print(R)

u=vector(ZZ,[1]*n+[C*M])
print(u)


Bred=R.LLL()
print(Bred)


from sage.modules.free_module_integer import IntegerLattice

L=IntegerLattice(Bred)
p=L.approximate_closest_vector(u,algorithm="nearest_plane")
print(p)
w=p-u
print(w)


x=[]
for i in range(n):
    x.append((w[i]+1)//2)
print(x)

total=0
for i in range(n):
    total=total+a[i]*x[i]
print(total)


````



> 关于其他C=1，16结果
>
> 1. C=1时<img src="D:\study\ctf\crypto hack\assets\image-20261128121117072.png" alt="image-20261128121117072" style="zoom:33%;" />
>
>    
>
> 2. C=16时<img src="D:\study\ctf\crypto hack\assets\image-20261128121150392.png" alt="image-20261128121150392" style="zoom:33%;" />
>
>    





- **实例B**

当C=1时

![image-20261128130258767](D:\study\ctf\crypto hack\assets\image-20261128130258767.png)

C=4时

![image-20261128130355890](D:\study\ctf\crypto hack\assets\image-20261128130355890.png)



C=16时

![image-20261128130432968](D:\study\ctf\crypto hack\assets\image-20261128130432968.png)



总结CVP的各参数值

| 实例  | 构造    | C    | h    | 形状  | 秩   | 环境维 | LLL参数 | 算法接口            | 候选x                     | 验证 | 状态 | 耗时     |
| :---- | :------ | :--- | :--- | :---- | :--- | :----- | :------ | :------------------ | :------------------------ | :--- | :--- | :------- |
| 实例A | 直接CVP | 1    | -    | 5x6   | 5    | 6      | δ=0.75  | nearest-plane Babai | 10010                     | 通过 | 成功 | 0m1.249s |
| -     | -       | 4    | -    | -     | -    | -      | -       | -                   | -                         | 通过 | 成功 | 0m1.253s |
| -     | -       | 16   | -    | -     | -    | -      | -       | -                   | -                         | 通过 | 成功 | 0m1.322s |
| -     | -       | 1    | -    | -     | -    | -      | δ=0.99  | -                   | -                         | 通过 | 成功 | 0m1.452s |
| -     | -       | 4    | -    | -     | -    | -      | -       | -                   | -                         | 通过 | 成功 | 0m1.341s |
| -     | -       | 16   | -    | -     | -    | -      | -       | -                   | -                         | 通过 | 成功 | 0m1.488s |
| 实例B | 直接CVP | 1    | -    | 24x25 | 24   | 25     | δ=0.75  | Babai               | 100100011111 000100000100 | 通过 | 成功 | 0m1.283s |
| -     | -       | 4    | -    | -     | -    | -      | -       | -                   | -                         | 通过 | 成功 | 0m1.412s |
| -     | -       | 16   | -    | -     | -    | -      | -       | -                   | -                         | 通过 | 成功 | 0m1.428s |
| -     | -       | 1    | -    | -     | -    | -      | δ=0.90  | -                   | -                         | 通过 | 成功 | 0m1.338s |
| -     | -       | 4    | -    | -     | -    | -      | -       | -                   | -                         | 通过 | 成功 | 0m1.436s |
| -     | -       | 16   | -    | -     | -    | -      | -       | -                   | -                         | 通过 | 成功 | 0m1.231s |







#### 2. 关于增广短向量构造

> **把 u 塞进矩阵里当最后一行**，问题从"找最近点"变成"在格子里找短向量"



- **实例A**

one.在CVP的基础上造格

<img src="D:\study\ctf\crypto hack\assets\image-20261128140026381.png" alt="image-20261128140026381" style="zoom:50%;" />  



two.从 Sred 里挑出藏着答案的那一行

> 1. 最后一格 = 0
> 2. 前 5 格全是 1或 -1

找到时第一行之后



three.解码运算

<img src="D:\study\ctf\crypto hack\assets\image-20261128140401328.png" alt="image-20261128140401328" style="zoom:50%;" /> 



完整代码如下（增广短向量A.sage）

````
a=[68,43,85,53,111]
M=121
n=5
C=4
R=Matrix(ZZ,n,n+1)
for i in range(n):
    R[i,i]=2
    R[i,n]=C*a[i]
print(R)

u=vector(ZZ,[1]*n+[C*M])
print(u)


S=Matrix(ZZ,R.rows()+[u])
print(S)

Sred=S.LLL()
print(Sred)


row = Sred[0]
print(row)

x = []
for i in range(n):
    x.append((1 - row[i]) // 2)
print(x)

total = 0
for i in range(n):
    total = total + a[i] * x[i]
print(total)

````





- **实例B**

##### ！！！注意

对于增广短向量，实例A行列数不怎么大可以直接看出来藏着答案的一行。但像实例B那样行列数够多无法直观看出来的。可以写个循环让sage扫，如下：

（完整代码：增广短向量B.sage）

````
for row in Sred:
    if row[n] != 0:
        continue
    if all(v in [1, -1] for v in row[:n]):
        for sign in [1, -1]:
            x = []
            for i in range(n):
                x.append((1 - sign*row[i]) // 2)
            total = sum(a[i]*x[i] for i in range(n))
            if total == M:
                print("候选行:", row)
                print("x =", x)
                print("total =", total)
````

> 因为在做C=4的实例B的时候我发现了俩行都有可能是答案行。所以这里代码写了个候选行。（结果验证两个都可以）

最后结果如下（此时实例B的C=4）

![image-20261128142258687](D:\study\ctf\crypto hack\assets\image-20261128142258687.png)



总结增广短向量的各参数值

| 实例  | 构造       | C    | h    | 形状  | 秩   | 环境维 | LLL参数 | 算法接口             | 候选x                                                 | 验证 | 状态 | 耗时     |
| :---- | :--------- | :--- | :--- | :---- | :--- | :----- | :------ | :------------------- | :---------------------------------------------------- | :--- | :--- | :------- |
| 实例A | 增广短向量 | 1    | -    | 6x6   | 6    | 6      | δ=0.75  | LLL 约化后扫描 ±1 行 | 10010                                                 | 通过 | 成功 | 0m1.399s |
| -     | -          | 4    | -    | -     | -    | -      | -       | -                    | -                                                     | 通过 | 成功 | 0m1.219s |
| -     | -          | 16   | -    | -     | -    | -      | -       | -                    | -                                                     | 通过 | 成功 | 0m1.418s |
| -     | -          | 1    | -    | -     | -    | -      | δ=0.99  | -                    | -                                                     | 通过 | 成功 | 0m1.256s |
| -     | -          | 4    | -    | -     | -    | -      | -       | -                    | -                                                     | 通过 | 成功 | 0m1.188s |
| -     | -          | 16   | -    | -     | -    | -      | -       | -                    | -                                                     | 通过 | 成功 | 0m1.247s |
| 实例B | 增广短向量 | 1    | -    | 25x25 | 25   | 25     | δ=0.75  | LLL 约化后扫描 ±1 行 | 100111100000 001100000000                             | 通过 | 成功 | 0m1.446s |
| -     | -          | 4    | -    | -     | -    | -      | -       | -                    | 111010000000 110100000100和 000100001111 010001100000 | 通过 | 成功 | 0m1.378s |
| -     | -          | 16   | -    | -     | -    | -      | -       | -                    | 000100001111 010001100000和11101000000011 0100000100  | 通过 | 成功 | 0m1.353s |
| -     | -          | 1    | -    | -     | -    | -      | δ=0.90  | -                    | 1001111000000 01100000000                             | 通过 | 成功 | 0m1.199s |
| -     | -          | 4    | -    | -     | -    | -      | -       | -                    | 10000000110011 0010010100和10010001111100 0100000100  | 通过 | 成功 | 0m1.134s |
| -     | -          | 16   | -    | -     | -    | -      | -       | -                    | 1001000111110 00100000100和100000001100 110010010100  | 通过 | 成功 | 0m1.221s |





#### 3.关于Kannan 构造

>  kannan相较于增广短向量，矩阵从 (n+1)×(n+1) 变成 (n+1)×(n+2)，即多一列标记列



- **实例A**

one.在增广短向量的基础上构造嵌入矩阵然后对新格跑LLL结果如下：（该处以h=1为例）

<img src="D:\study\ctf\crypto hack\assets\image-20261128152704049.png" alt="image-20261128152704049" style="zoom:50%;" /> 



two.从Ered里挑答案行然后解码演算

> 1. 末列（最后那个数）必须是 h或 -h
> 2. 倒数第二列必须是 0
> 3. 前 n 格全是 1或 -1

（实例A可以看出来答案行就是第一行，所以kannan的实例A也可以像增广短向量一样直接写E[0],此处用的循环。可以运行多个行列，具体和增广类似，如下代码：）

````
for row in Ered:
    if abs(row[n + 1]) != h:
        continue
    if row[n] != 0:
        continue
    if all(v in [1, -1] for v in row[:n]):
        for sign in [1, -1]:
            x = []
            for i in range(n):
                x.append((1 - sign*row[i]) // 2)
            total = sum(a[i]*x[i] for i in range(n))
            if total == M:
                print("候选行:", row)
                print("x =", x)
                print("total =", total)
````

然后运行结果如下：

<img src="D:\study\ctf\crypto hack\assets\image-20261128153607168.png" alt="image-20261128153607168" style="zoom:50%;" /> 





- **实例B**

（h=1，C=4为例）

![image-20261128153751623](D:\study\ctf\crypto hack\assets\image-20261128153751623.png)



总结Kannan构造的各参数值

| 实例  | 构造       | C    | h    | 形状  | 秩   | 环境维 | LLL参数 | 算法接口                         | 候选x                      | 验证 | 状态 | 耗时     |
| :---- | :--------- | :--- | :--- | :---- | :--- | :----- | :------ | :------------------------------- | :------------------------- | :--- | :--- | :------- |
| 实例A | Kannan构造 | 1    | 1    | 6x7   | 6    | 7      | δ=0.75  | LLL + 行扫描解码（末列 ±h 筛选） | 10010                      | 通过 | 成功 | 0m1.445s |
| -     | -          | 4    | 1    | -     | -    | -      | -       | -                                | -                          | 通过 | 成功 | 0m1.283s |
| -     | -          | 16   | 1    | -     | -    | -      | -       | -                                | -                          | 通过 | 成功 | 0m1.458s |
| -     | -          | 1    | 2    | -     | -    | -      | -       | -                                | -                          | 通过 | 成功 | 0m1.245s |
| -     | -          | 4    | 2    | -     | -    | -      | -       | -                                | -                          | 通过 | 成功 | 0m1.257s |
| -     | -          | 16   | 2    | -     | -    | -      | -       | -                                | -                          | 通过 | 成功 | 0m1.260s |
|       |            | 1    | 4    |       |      |        |         |                                  |                            | 通过 | 成功 | 0m3.547s |
|       |            | 4    | 4    |       |      |        |         |                                  |                            | 通过 | 成功 | 0m1.302s |
|       |            | 16   | 4    |       |      |        |         |                                  |                            | 通过 | 成功 | 0m1.277s |
|       |            | 1    | 8    |       |      |        |         |                                  |                            | 通过 | 成功 | 0m1.303s |
|       |            | 4    | 8    |       |      |        |         |                                  |                            | 通过 | 成功 | 0m1.306s |
|       |            | 16   | 8    |       |      |        |         |                                  |                            | 通过 | 成功 | 0m1.295s |
| 实例B | Kanna构造  | 1    | 1    | 25x26 | 25   | 26     | δ=0.75  | LLL + 行扫描解码（末列 ±h 筛选） | 100111100000 001100000000  | 通过 | 成功 | 0m1.308s |
| -     | -          | 4    | 1    | -     | -    | -      | -       | -                                | 1110100000001 101000001000 | 通过 | 成功 | 0m3.368s |
| -     | -          | 16   | 1    | -     | -    | -      | -       | -                                | 11101000000 0110100000100  | 通过 | 成功 | 0m1.283s |
| -     | -          | 1    | 2    | -     | -    | -      | -       | -                                | 1001111000000011 00000000  | 通过 | 成功 | 0m1.322s |
| -     | -          | 4    | 2    | -     | -    | -      | -       | -                                | 111010000000 110100000100  | 通过 | 成功 | 0m1.109s |
| -     | -          | 16   | 2    | -     | -    | -      | -       | -                                | 11101000000 0110100000100  | 通过 | 成功 | 0m1.176s |
|       |            | 1    | 4    |       |      |        |         |                                  | 100111100000001 100000000  | 通过 | 成功 | 0m1.319s |
|       |            | 4    | 4    |       |      |        |         |                                  | 111010000000 110100000100  | 通过 | 成功 | 0m1.201s |
|       |            | 16   | 4    |       |      |        |         |                                  | 11101000000011 0100000100  | 通过 | 成功 | 0m1.369s |
|       |            | 1    | 8    |       |      |        |         |                                  | 1001111000000 01100000000  | 通过 | 成功 | 0m3.072s |
|       |            | 4    | 8    |       |      |        |         |                                  | 11101000000 0110100000100  | 通过 | 成功 | 0m1.304s |
|       |            | 16   | 8    |       |      |        |         |                                  | 111010000000 110100000100  | 通过 | 成功 | 0m1.268s |





#### 补充：

精确 CVP：

把近似Babai的这行代码

````
p = L.approximate_closest_vector(u, algorithm="nearest_plane")   # 近似（Babai）
````

改成精确CVP

````
p = L.closest_vector(u)
````

然后运行结果如下：（该运行是在CVPA的基础上改的，明显时间更久了，此处为实例A的运行结果及对应时间）

<img src="D:\study\ctf\crypto hack\assets\image-20261128160751052.png" alt="image-20261128160751052" style="zoom:50%;" /> 









# 五.Basis 调整与多维推广



- ### 对实例A进行Basis调整

> 补充约束权重（c的改变：C 越大，约束列（C·a）的数越大，LLL 找短向量时就越不敢动那一列，所以更容易逼出满足 a·x=M的解。但 C 太大也会让矩阵数变大、变慢。上面C=1/4/16，那段结果时间显示。）
>
> 即：**C 增大让约束列权重上升，使 LLL 更倾向保留约束满足**





**one. unimodular 换基（换个说法描述一个格）**

> - 某一行 + 另一行的整数倍（比如 第0行 = 第0行 + 3×第1行）
>
> - 或者交换两行、某一行乘 -1
>
>   之前报告二提到过这些操作叫"幺模变换"。它有两个关键性质：
>
>   1. **格不变**：新基张出来的格点和旧基完全一样。
>   2. **可逆**：能用同样的操作换回去（+3倍 换回来就是 -3倍）。



第一步：造一个换基后的格R2

<img src="D:\study\ctf\crypto hack\assets\image-20261128163046027.png" alt="image-20261128163046027" style="zoom:50%;" /> 

>  **注意**：换基后第 0 行从 [2,0,0,0,0,272] 变成了 [2,6,0,0,0,788] 。变长、变歪了（第 2 列冒出个 6，最后一列从 272 涨到 788）。基被换得不好辨别了。但格没变，LLL 会把它约化回来。



第二步：然后对换基后的R2做LLL，再用Babai找R2上离u最近的点，最后解码验算

<img src="D:\study\ctf\crypto hack\assets\image-20261128163431103.png" alt="image-20261128163431103" style="zoom:50%;" /> 



具体代码如下：

````
a = [68, 43, 85, 53, 111]
M = 121
n = 5
C = 4

R = Matrix(ZZ, n, n + 1)
for i in range(n):
    R[i, i] = 2
    R[i, n] = C * a[i]
u = vector(ZZ, [1] * n + [C * M])
print(R)

R2=Matrix(R)
R2 =copy(R)
R2[0] = R2[0] + 3 * R2[1]
print("\n")
print(R2)

from sage.modules.free_module_integer import IntegerLattice

Bred2 = R2.LLL()
L2 = IntegerLattice(Bred2)
p2 = L2.approximate_closest_vector(u, algorithm="nearest_plane")
w2 = p2 - u

x2 = []
for i in range(n):
    x2.append((w2[i] + 1) // 2)
print("x2 =", x2)

total2 = sum(a[i] * x2[i] for i in range(n))
print("total2 =", total2)

````





第三步：总结步骤如下

```
症状：unimodular 换基后基向量变长（第0行末列 272→788）
修改：R2[0] = R2[0] + 3×R2[1]
是否保持原格：是，unimodular 变换不改变格点集合
解码为何成立：格未变、目标 u 未变，LLL+Babai 解出 x=[1,0,0,1,0]，
              验算 a·x=121 通过，与换基前一致
```

<img src="D:\study\ctf\crypto hack\assets\image-20261128163952483.png" alt="image-20261128163952483" style="zoom:50%;" />



**two. 坐标缩放**

>  把矩阵的**某一列**整体乘一个常数。比如把最后一列（约束列）乘 3
>
> 因为坐标缩放动的是列，所以格变了、距离度量也变了



第一步：先造格R3，把约束列和目标都放大3倍。结果如图：

> 注意得把目标最后一格也乘 3，484→1452。因为约束列放大了 3 倍，等式右边必须跟着放大，否则 a·x=M的关系就被破坏了。两边同乘 3，解 x 不变。

<img src="D:\study\ctf\crypto hack\assets\image-20261128165413197.png" alt="image-20261128165413197" style="zoom:50%;" /> 



第二步：对R3进行LLL然后Babai找最短向量最后解码验算

<img src="D:\study\ctf\crypto hack\assets\image-20261128165629861.png" alt="image-20261128165629861" style="zoom:50%;" /> 



具体代码如下：

````
a = [68, 43, 85, 53, 111]
M = 121
n = 5
C = 4

R = Matrix(ZZ, n, n + 1)
for i in range(n):
    R[i, i] = 2
    R[i, n] = C * a[i]
u = vector(ZZ, [1] * n + [C * M])
print(R)

R3=Matrix(R)
R3 =copy(R)
for i in range(n):
    R3[i, n] = 3 * R3[i, n]
print("\n")
print(R3)

u3 = vector(ZZ, list(u))
u3[n] = 3 * u3[n]
print(u3)


from sage.modules.free_module_integer import IntegerLattice

Bred3 = R3.LLL()
L3 = IntegerLattice(Bred3)
p3 = L3.approximate_closest_vector(u3, algorithm="nearest_plane")
w3 = p3 - u3

x3 = []
for i in range(n):
    x3.append((w3[i] + 1) // 2)
print("x3 =", x3)

total3 = sum(a[i] * x3[i] for i in range(n))
print("total3 =", total3)
````



第三步：总结步骤

```
备选方案：坐标缩放（约束列和 u 的最后一格同乘 3）
症状：约束列数字变大（272→816），格被沿这一维拉长
改了什么：R 第 n 列 ×3，u 第 n 格 ×3（两边同步）
是否保持原格：否，格改变；距离度量也改变（该列权重 4→12）
解码为何成立：前 n 列 2x-1 结构没动，约束列和 u 同乘 3，
               a·x=M 等价成立，解仍是 x=10010，验算 121 通过
```

> - **坐标缩放**把那一维的尺子整体拉长，格变了、距离度量变了，但因为两边同步缩放，解不变。
>
>   即：**坐标缩放改变该维尺度但同步缩放目标后解不变**



补充总结：关于区分 unimodular 换基、坐标缩放、改变 \(C\)、改变 Kannan 参数 \(h\) 和改变 LLL 参数对格与目标的影响

![image-20261128161815862](D:\study\ctf\crypto hack\assets\image-20261128161815862.png)





- ### 将直接 CVP 和 Kannan 构造推广到多维问题



**one. CVP推广到多维问题**

关于怎么推广到多维：这里d取2，就是两行a

![image-20261128170928944](D:\study\ctf\crypto hack\assets\image-20261128170928944.png)

多维推广就是原来矩阵末尾只有 1 列装 C·a，现在有 d 列装 C·A的每一行；目标 u 末尾也从 1 格变成 d 格。前面那 n 列的 2x−1结构没动。

这里用CVP多维推广举个例子

造A和t

```sage
A = matrix(ZZ, [[68, 43, 85, 53, 111],
                [1, 2, 3, 4, 5]])
t = vector(ZZ, [121, 5])
```

A是2 行 5 列，每行是一个等式。第 1 行就是实例 A 的 a，第 2 行我填了一个简单的

t = [121, 5]就是两个目标。选 x=[1,0,0,1,0] 时：第1行 68+53=121，第2行 1+4=5，所以 t 这么填。

> 这就是

$$
Ax=t,\qquad A\in\mathbb Z^{d\times n},\quad t\in\mathbb Z^d,\quad x\in\{0,1\}^n.
$$

$$
R_A=[\,2I_n\mid CA^T\,]\in\mathbb Z^{n\times(n+d)},\qquad
u_A=(\mathbf1_n^T,Ct^T).
$$



第一步：（c=4）

造矩阵（注意矩阵是5 行 7 列，前 5 列还是对角 2，然后第 5、6 列分别填 4×A第1行、4×A第2行）

> 行不变，列加d，所以多维 CVP 行格的秩为 \(n\)、环境维数为 \(n+d\)

然后目标向量`u = vector(ZZ, [1] * n + [C * t[j] for j in range(d)]) `前 5 个 1，后 2 格是 4×121=484和4×5=20.

<img src="D:\study\ctf\crypto hack\assets\image-20261128171600126.png" alt="image-20261128171600126" style="zoom:50%;" /> 



第二步：

LLL + Babai + 解码 + 双等式验算

````
s = sum(A[j, i] * x[i] for i in range(n))  #把第 j 行代回算和
    print("等式", j + 1, ": 左边", s, "右边", t[j])
````

必须得两个等式都成立才能证明推广对了

(**左边是 x 挑出来的数加起来，右边是题目要凑成的数**)

<img src="D:\study\ctf\crypto hack\assets\image-20261128171722421.png" alt="image-20261128171722421" style="zoom:50%;" /> 



具体代码如下：

````
A = matrix(ZZ, [[68, 43, 85, 53, 111],
                [1, 2, 3, 4, 5]])
t = vector(ZZ, [121, 5])
n = 5
d = 2
C = 4

RA = Matrix(ZZ, n, n + d)
for i in range(n):
    RA[i, i] = 2
    for j in range(d):
        RA[i, n + j] = C * A[j, i]
print(RA)

u = vector(ZZ, [1] * n + [C * t[j] for j in range(d)])
print(u)


from sage.modules.free_module_integer import IntegerLattice

Bred = RA.LLL()
L = IntegerLattice(Bred)
p = L.approximate_closest_vector(u, algorithm="nearest_plane")
w = p - u

x = []
for i in range(n):
    x.append((w[i] + 1) // 2)
print("x =", x)

for j in range(d):
    s = sum(A[j, i] * x[i] for i in range(n))
    print("等式", j + 1, ": 左边", s, "右边", t[j])

````





**one. Kanan构造推广到多维问题**

先是Kannan多维矩阵列布局(c=4，h=1)

<img src="D:\study\ctf\crypto hack\assets\image-20261128172857152.png" alt="image-20261128172857152" style="zoom:50%;" /> 



第一步：

造矩阵E（形状是 **6 行 8 列**（n+1 行，n+d+1 列））并LLL约化

<img src="D:\study\ctf\crypto hack\assets\image-20261128173227618.png" alt="image-20261128173227618" style="zoom:50%;" /> 



第二步：

找出答案行然后解码验算

<img src="D:\study\ctf\crypto hack\assets\image-20261128173413976.png" alt="image-20261128173413976" style="zoom:50%;" /> 

还是得两个等式都成立才能成立。



具体代码如下：

````
A = matrix(ZZ, [[68, 43, 85, 53, 111],
                [1, 2, 3, 4, 5]])
t = vector(ZZ, [121, 5])
n = 5
d = 2
C = 4

RA = Matrix(ZZ, n, n + d)
for i in range(n):
    RA[i, i] = 2
    for j in range(d):
        RA[i, n + j] = C * A[j, i]
print(RA)
print("\n")

u = vector(ZZ, [1] * n + [C * t[j] for j in range(d)])
print(u)
print("\n")

h = 1

Erows = []
for i in range(n):
    Erows.append(list(RA[i]) + [0])
Erows.append(list(u) + [h])

E = Matrix(ZZ, Erows)
print(E)
print("\n")

Ered = E.LLL()
print(Ered)



for row in Ered:
    if abs(row[n + d]) != h:
        continue
    if any(row[n + j] != 0 for j in range(d)):
        continue
    if all(v in [1, -1] for v in row[:n]):
        for sign in [1, -1]:
            x = []
            for i in range(n):
                x.append((1 - sign*row[i]) // 2)
            ok = True
            for j in range(d):
                s = sum(A[j, i] * x[i] for i in range(n))
                if s != t[j]:
                    ok = False
            if ok:
                print("候选行:", row)
                print("x =", x)
                for j in range(d):
                    print("等式", j + 1, ": 左边", s, "右边", t[j])
````



