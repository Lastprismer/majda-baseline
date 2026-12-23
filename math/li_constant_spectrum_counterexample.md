# 常特征速度守恒律的有界解与梯度范数爆破

## 结论、范围与阅读说明

本文给出一个固定三分量解析守恒律和一组固定初值，满足

\[
u_t+\partial_x f(u)=0,\qquad \operatorname{spec}Df(u)=\{-1,0,1\},
\]

初值 \(\varphi\in C^\infty(\mathbb R;\mathbb R^3)\) 且

\[
\sup_x\bigl(|\varphi(x)|+|\varphi'(x)|\bigr)<\infty.
\]

存在相应经典解，在 \(0\le t<1\) 始终取值于一个固定紧集 \(K\Subset\Omega\)，其中 \(\Omega\) 是通量的固定开状态域；但是

\[
\boxed{\frac4{1-t}\le \|u_x(t,\cdot)\|_{L^\infty(\mathbb R)}
\le\frac{\sqrt{24}}{1-t}+1,\qquad 0\le t<1.}
\]

这是否定题面按以下字面含义表述的命题：只要求初值的函数及一阶导数连续有界，以全空间的 \(L^\infty\) 梯度范数判断爆破。

**范围限定必须与结论一起阅读：**

1. 梯度范数发散发生在空间无穷远处。每个固定紧空间区间内，解可以光滑穿过 \(t=1\)。本文不构造有限空间点上的局部奇性。
2. 初值的一阶导数有界但不一致连续。因此初值不属于 \(BUC^1\)，也没有一致的 \(C^{1,\alpha}\) 界；本文不解决额外施加这些假设的版本。
3. 这里的经典解指 \((t,x)\) 的联合光滑函数，在每个 \([0,T]\times\mathbb R\)、\(T<1\) 上具有一致有界的一阶导数。不额外要求 \(t\mapsto u(t)\) 在全局 \(C_b^1\) 范数中强连续。对不一致连续的导数，连线性平移都未必满足后一要求。
4. 通量在一个固定开球 \(\Omega\subset\mathbb R^3\) 上解析，并在整个 \(\Omega\) 上保持同样的互异常特征值。本文不声称它可以延拓为在整个 \(\mathbb R^3\) 上都保持此谱的通量。全部解值都远离 \(\partial\Omega\)。

原论文：Tatsien Li (Daqian Li), *Mechanism of the Formation of Singularities for Quasilinear Hyperbolic Systems*, International Journal of Numerical Analysis and Modeling 6(3), 2009, pp. 520–531，特别是第 4 节 (4.14)–(4.15)。原文 PDF：

<https://www.math.ualberta.ca/ijnam/Volume-6-2009/No-3-09/2009-03-11.pdf>

只使用原文核对问题；下述构造及证明不引用该问题的后续解答。使用的标准定理仅包括解析隐函数定理、Sobolev 嵌入及乘积估计、Gronwall 不等式，以及可对称化双曲系统的局部存在和延拓定理。关键高频一致估计在文内给出。

## 1. 一个固定的解析守恒律

### 1.1 用代数方程唯一指定通量

对 \(u=(u_1,u_2,u_3)\) 定义

\[
M(u)=\begin{pmatrix}
a(u)&u_1/\sqrt2&u_3/\sqrt2\\
-u_1/\sqrt2&b(u)&u_2\\
-u_3/\sqrt2&u_2&c(u)
\end{pmatrix}.
\tag{1}
\]

\(a,b,c\) 是如下代数方程组在 \(u=0\) 附近的唯一解析分支：

\[
\begin{aligned}
a+b+c&=0,\\
a^2+b^2+c^2-u_1^2-u_3^2+2u_2^2&=2,\\
abc-a u_2^2+\tfrac12c u_1^2+\tfrac12b u_3^2-u_1u_2u_3&=0,
\end{aligned}
\qquad (a,b,c)(0)=(0,-1,1).
\tag{2}
\]

关于 \((a,b,c)\) 的 Jacobian 在基点为

\[
\begin{pmatrix}1&1&1\\0&-2&2\\-1&0&0\end{pmatrix},
\qquad \det=-4.
\]

解析隐函数定理保证这一定义成立。永久固定一个充分小的 \(r>0\)，使该解析分支在 \(\Omega=B_r(0)\) 的邻域存在。定义通量

\[
\boxed{
f(u)=\begin{pmatrix}
-c(u)u_1+u_2u_3\\
-a(u)u_2-\tfrac12u_1u_3\\
-b(u)u_3+u_1u_2
\end{pmatrix}.}
\tag{3}
\]

以后所有波包均使用这一个通量；它不依赖波包指标、频率或爆破时间参数。

### 1.2 精确验证三个特征值恒为 \(-1,0,1\)

令 \(J=\operatorname{diag}(-1,1,1)\)。矩阵 \(M\) 属于六维线性空间

\[
\mathcal S_J=\{N:JN=N^TJ\}.
\]

方程 (2) 分别是

\[
\operatorname{tr}M=0,\quad \operatorname{tr}M^2=2,\quad\det M=0.
\]

所以它的特征多项式精确为

\[
\det(zI-M)=z^3-z.
\tag{4}
\]

在基点 \(D=\operatorname{diag}(0,-1,1)\) 附近，这三个不变量的水平集是一个三维解析流形 \(\mathcal O\)。定义线性投影

\[
P(N)=(\sqrt2N_{12},N_{23},\sqrt2N_{13}).
\]

隐函数定理还说明 \(P|_{\mathcal O}\) 是局部坐标，其逆为 \(M(u)\)。直接相乘得到

\[
P(M(u)^2)=f(u).
\tag{5}
\]

考虑切空间上的线性算子

\[
L_M:H\longmapsto MH+HM.
\]

它保持 \(T_M\mathcal O\)。可以在 \(M\) 的本征基中直接看出这一点：三个不变量的一阶变分要求切矩阵的对角元为零；\(J\)-自伴性使三个非对角矩阵对各提供一个独立方向。\(L_M\) 在这些方向上的特征值是不同本征值的两两和：

\[
0+(-1)=-1,\qquad (-1)+1=0,\qquad0+1=1.
\tag{6}
\]

本征基可以在小邻域中取为 \(J\)-正交基：基点的三个本征向量均非零范且符号固定，邻域内保持这一性质。上述切空间计算因而有效。

对 (5) 微分：

\[
Df(u)=P|_{T_M\mathcal O}\circ L_M|_{T_M\mathcal O}\circ DM(u).
\]

由于 \(DM\) 与 \(P|_{T_M\mathcal O}\) 互逆，这是一条相似关系。故

\[
\boxed{\operatorname{spec}Df(u)=\{-1,0,1\},\quad u\in\Omega.}
\tag{7}
\]

这是精确等式，不是 Taylor 截断或数值近似。

### 1.3 后续使用的二次项

对 (2) 在原点微分可知 \(Da(0)=Db(0)=Dc(0)=0\)。因此

\[
f(u)=\Lambda u+Q(u)+O(|u|^3),
\qquad \Lambda=\operatorname{diag}(-1,0,1),
\tag{8}
\]

\[
\boxed{Q(u)=(u_2u_3,-\tfrac12u_1u_3,u_1u_2).}
\tag{9}
\]

记 \(A=Df\)。于是 \(A(0)=\Lambda\)，且 \(A(\varepsilon v)=\Lambda+\varepsilon DQ(v)+O(\varepsilon^2)\)，后面的余项在固定有界轮廓集合上及所需有限阶导数中一致成立。

## 2. 紧支撑的包络方程

永久固定一个 \(\chi\in C_c^\infty(\mathbb R)\)，满足

\[
0\le\chi\le1,\qquad \chi=1\ \text{于 }[-3,3],\qquad
\chi=0\ \text{于 }\mathbb R\setminus[-4,4].
\tag{10}
\]

例如令 \(h(z)=e^{-1/z}\)（\(z>0\)）、\(h(z)=0\)（\(z\le0\)），并取

\[
\chi(s)=\frac{h(16-s^2)}{h(16-s^2)+h(s^2-9)}.
\]

分母处处为正，因此这是一个明确固定的选择。

对每个固定 \(\delta>0\)，考虑半线性输运系统

\[
\begin{cases}
(\partial_t-\partial_s)b_1=b_2b_3,\\
\partial_t b_2=b_1b_3,\\
(\partial_t+\partial_s)b_3=b_1b_2,
\end{cases}
\qquad b_i(0,s)=\frac{\chi(s)}{1+\delta}.
\tag{11}
\]

由特征积分式可知非负性保持。与标量方程 \(m'=m^2\)、\(m(0)=(1+\delta)^{-1}\) 比较，有

\[
0\le b_i(t,s)\le m_\delta(t):=\frac1{1+\delta-t},\quad0\le t\le1.
\tag{12}
\]

这也保证 (11) 光滑存在到 \(t=1\)。具体地，\(b\) 的上界排除半线性方程本身的爆破；对空间求导后，最高阶导数满足系数有界的线性输运系统。对导数阶数归纳并用 Gronwall 即得任意有限阶导数界。

有限传播速度及唯一性进一步给出

\[
\operatorname{supp}b(t,\cdot)\subset[-4-t,4+t],
\tag{13}
\]

\[
b_1(t,s)=b_2(t,s)=b_3(t,s)=m_\delta(t)
\quad\text{当 }|s|\le3-t.
\tag{14}
\]

对固定 \(\delta\)，以下使用的所有包络 Sobolev 范数都有限；不需要它们关于 \(\delta\downarrow0\) 一致。

## 3. 显式高频轮廓与校正

令 \(y\in\mathbb T=\mathbb R/(2\pi\mathbb Z)\)，\(\tau\) 为快时间。定义

\[
U(t,s,\tau,y)=-2\begin{pmatrix}
b_1(t,s)\sin(-y-\tau)\\
b_2(t,s)\sin(2y)\\
b_3(t,s)\sin(y-\tau)
\end{pmatrix},
\tag{15}
\]

\[
W(t,s,\tau,y)=-\frac32\begin{pmatrix}
b_2b_3\cos(3y-\tau)\\
0\\
b_1b_2\cos(-3y-\tau)
\end{pmatrix}.
\tag{16}
\]

记快算子 \(L=\partial_\tau+\Lambda\partial_y\)。直接计算得到

\[
LU=0,
\tag{17}
\]

\[
U_t+\Lambda U_s+\partial_yQ(U)
=6\begin{pmatrix}
b_2b_3\sin(3y-\tau)\\0\\
b_1b_2\sin(-3y-\tau)
\end{pmatrix},
\tag{18}
\]

\[
LW=-6\begin{pmatrix}
b_2b_3\sin(3y-\tau)\\0\\
b_1b_2\sin(-3y-\tau)
\end{pmatrix}.
\tag{19}
\]

式 (18) 中 \(U_t\) 是慢时间偏导数。包络方程 (11) 恰好消掉共振部分，而 (16) 消掉剩下的两个非共振模式。全部计算仅涉及有限个三角函数，不存在小分母或无限 Fourier 级数问题。

## 4. 高频近似引理：从轮廓到精确 PDE 解

### 引理

对每个固定 \(\delta>0\)，存在 \(\varepsilon_*(\delta)>0\) 和有限常数 \(C_\delta\)，使每个 \(0<\varepsilon\le\varepsilon_*(\delta)\) 对应一个精确光滑解 \(u^{\delta,\varepsilon}\)，存在于 \(0\le t\le1\)，其固定初值是

\[
u^{\delta,\varepsilon}(0,x)
=-\frac{2\varepsilon\chi(x)}{1+\delta}
\begin{pmatrix}
\sin(-x/\varepsilon)\\
\sin(2x/\varepsilon)\\
\sin(x/\varepsilon)
\end{pmatrix}.
\tag{20}
\]

该解满足

\[
\operatorname{supp}u^{\delta,\varepsilon}(t,\cdot)
\subset[-4-t,4+t],
\tag{21}
\]

\[
\sup_{t\le1,x}\left|
u^{\delta,\varepsilon}(t,x)-\varepsilon U(t,x,t/\varepsilon,x/\varepsilon)
\right|\le C_\delta\varepsilon^2,
\tag{22}
\]

\[
\sup_{t\le1,x}\left|
u^{\delta,\varepsilon}_x(t,x)-U_y(t,x,t/\varepsilon,x/\varepsilon)
\right|\le C_\delta\varepsilon.
\tag{23}
\]

阈值可进一步缩小，使解值处于任意预先指定的小状态球内。

### 4.1 精确提升方程

在 \(\mathbb R_s\times\mathbb T_y\) 上考虑

\[
v_t+A(\varepsilon v)v_s+\varepsilon^{-1}A(\varepsilon v)v_y=0,
\qquad v(0,s,y)=U(0,s,0,y).
\tag{24}
\]

若 (24) 有解，则链式法则给出

\[
u^{\delta,\varepsilon}(t,x)=\varepsilon v(t,x,x/\varepsilon)
\tag{25}
\]

精确满足 \(u_t+A(u)u_x=0\)。这个步骤没有近似。

### 4.2 公共对称化矩阵

令 \(\lambda_i\in\{-1,0,1\}\)，并取谱投影

\[
P_i(z)=\prod_{j\ne i}\frac{A(z)-\lambda_jI}{\lambda_i-\lambda_j}.
\]

定义

\[
S(z)=\sum_{i=1}^3P_i(z)^TP_i(z).
\tag{26}
\]

由 \(\sum_iP_i=I\) 和 Cauchy–Schwarz，

\[
\xi^TS(z)\xi=\sum_i|P_i\xi|^2\ge\tfrac13|\xi|^2.
\]

而

\[
S(z)A(z)=\sum_i\lambda_iP_i(z)^TP_i(z)
\]

是对称矩阵。故 (24) 对每个固定 \(\varepsilon>0\) 是可对称化双曲系统，可使用标准的局部存在与延拓定理。

### 4.3 大输运系数不会破坏一致能量估计

以下 Sobolev 范数均取在 \(\mathbb R\times\mathbb T\) 上，固定整数 \(k\ge5\)。写

\[
B_\varepsilon(v)=\frac{A(\varepsilon v)-\Lambda}{\varepsilon}
=\int_0^1DA(\sigma\varepsilon v)[v],d\sigma.
\tag{27}
\]

在任意固定 \(H^k\) 有界集合中，\(B_\varepsilon\) 所需的有限阶复合函数估计关于 \(\varepsilon\) 一致。方程变成

\[
v_t+\Lambda v_s+\varepsilon^{-1}\Lambda v_y
+B_\varepsilon(v)(\varepsilon v_s+v_y)=0.
\tag{28}
\]

因此，求空间导数所产生的交换子中，唯一带 \(\varepsilon^{-1}\) 的常系数部分没有贡献。

能量的主部仍用完整的 \(A(\varepsilon v)\) 对称化；并不假设 \(S\Lambda\) 单独对称。对称化能量求导、分部积分出现的项是

\[
S_t,\qquad \partial_s(SA),\qquad
\varepsilon^{-1}\partial_y(SA).
\]

在最后一项中，链式法则准确抵消 \(\varepsilon^{-1}\)：

\[
\varepsilon^{-1}\partial_y[S(\varepsilon v)A(\varepsilon v)]
=D(SA)(\varepsilon v)[v_y].
\tag{29}
\]

时间导数也一样。代入精确方程 (24)，

\[
S_t=DS(\varepsilon v)[\varepsilon v_t]
=-DS(\varepsilon v)[A(\varepsilon v)(\varepsilon v_s+v_y)].
\tag{30}
\]

右侧没有负次幂的 \(\varepsilon\)。标准 Sobolev 乘积、交换子估计因而给出只依赖轮廓 \(H^k\) 界、固定状态紧集及通量的能量常数。近似轮廓的快时间导数虽可为 \(O(\varepsilon^{-1})\)，但不需要对它作单独的一致估计；(30) 使用的是精确解的方程。

### 4.4 残差、差分能量与延拓

定义

\[
p_\varepsilon(t,s,y)=U(t,s,t/\varepsilon,y)
+\varepsilon W(t,s,t/\varepsilon,y).
\tag{31}
\]

由 (8)、(17)–(19)，代入 (24) 后的残差为

\[
\mathcal E_\varepsilon(p_\varepsilon)=\varepsilon R_\varepsilon,
\quad
\sup_{t\le1}\|R_\varepsilon(t)\|_{H^k}\le C_\delta,
\quad
\sup_{t\le1}\|p_\varepsilon(t)\|_{H^{k+1}}\le C_\delta.
\tag{32}
\]

这些常数与 \(\varepsilon\) 无关：所有快相位在 \(y\) 中只有固定的整数波数；包络的慢空间导数在固定 \(\delta\) 下有界；三次及更高通量项留下 \(O(\varepsilon)\) 残差。

令 \(w=v-p_\varepsilon\)。其精确差分方程为

\[
\begin{aligned}
w_t+A(\varepsilon v)w_s+\varepsilon^{-1}A(\varepsilon v)w_y
={}&-\varepsilon R_\varepsilon\\
&-[B_\varepsilon(v)-B_\varepsilon(p_\varepsilon)]
(\varepsilon(p_\varepsilon)_s+(p_\varepsilon)_y).
\end{aligned}
\tag{33}
\]

在 \(\|w\|_{H^k}\le1\) 的自举区间上，(29)–(30) 及 Sobolev 估计给出

\[
\frac{d}{dt}E_k(w)^{1/2}
\le C_\delta E_k(w)^{1/2}+C_\delta\varepsilon,
\tag{34}
\]

其中

\[
E_k(w)=\sum_{|\alpha|\le k}
\int(D^\alpha w)^TS(\varepsilon v)D^\alpha w
\]

与 \(\|w\|_{H^k}^2\) 一致等价。初值为

\[
w(0)=-\varepsilon W(0,s,0,y).
\]

Gronwall 给出

\[
\sup_{0\le t\le1}\|v-p_\varepsilon\|_{H^k}
\le C_\delta\varepsilon.
\tag{35}
\]

选择足够小的 \(\varepsilon\)，使右侧小于自举阈值的一半，并使 \(\varepsilon v\) 位于 \(\Omega\) 内的一个小紧球。标准延拓定理即排除在 \(t=1\) 前终止的可能。高阶正则性由同样的线性最高阶估计传播，因此每个固定波包光滑存在于闭区间 \([0,1]\)。

由二维 Sobolev 嵌入，(35) 控制 \(v-p_\varepsilon\) 的一阶空间导数。结合 (25)，

\[
u_x^{\delta,\varepsilon}=\varepsilon v_s+v_y,
\]

得到 (22)–(23)。

### 4.5 精确的支撑控制

慢空间 \(s\) 方向的特征速度就是 \(A\) 的特征值，均在 \([-1,1]\)。所以 (24) 的支撑在 \(|s|\le4+t\)。

也可以直接证明：在半空间 \(s>4+t\) 上对称化积分，移动边界的通量项为

\[
\tfrac12v^TS(A-I)v\le0.
\]

快变量的边界项因周期性抵消，其他项受外部能量自身控制，初始外部能量为零，故 Gronwall 给出它始终为零。左侧同理，用 \(S(A+I)\)。这证明 (21)，完成引理。

## 5. 一次性固定全部初值

现在令

\[
T=1,\qquad \delta_n=2^{-n},\qquad x_n=12n,\quad n=1,2,\ldots.
\tag{36}
\]

为严格固定频率序列，可以作如下确定性选择。对每个 \(\delta\)，预先固定引理证明产生的正阈值 \(\varepsilon_*(\delta)\) 及常数 \(C_\delta\ge1\)，缩小阈值使其至多为 1。令 \(k_n\) 为满足以下条件的最小正整数，并取 \(\varepsilon_n=2^{-k_n}\)：

\[
\begin{gathered}
\varepsilon_n\le\varepsilon_*(\delta_n),\qquad
\varepsilon_n\le2^{-n},\qquad
C_{\delta_n}\varepsilon_n\le2^{-n},\\
\frac{2\sqrt3\,\varepsilon_n}{\delta_n}
+C_{\delta_n}\varepsilon_n^2
\le r\,2^{-n-2}.
\end{gathered}
\tag{37}
\]

每个 \(k_n\) 都存在，因为这些是有限个严格正阈值。常数、序列及初值只选择一次，不随之后的观察时间改变。数学上的固定数据并不要求把这些极大整数写成十进制列表。

令 \(u_n=u^{\delta_n,\varepsilon_n}\)。其初值明确为

\[
\phi_n(s)=
-\frac{2\varepsilon_n\chi(s)}{1+2^{-n}}
\begin{pmatrix}
\sin(-s/\varepsilon_n)\\
\sin(2s/\varepsilon_n)\\
\sin(s/\varepsilon_n)
\end{pmatrix}.
\tag{38}
\]

定义**一组固定初值**

\[
\boxed{\varphi(x)=\sum_{n=1}^\infty\phi_n(x-12n).}
\tag{39}
\]

这不是一个待取极限的初值族。式 (39) 本身就是一条确定的函数；各项支撑互不相交，且和在每个紧区间局部有限。

### 5.1 初值确实有有界 \(C^1\) 范数

光滑性由局部有限性直接得到。对每个波包，快导数部分的欧氏范数至多 \(\sqrt{24}/(1+\delta_n)\)，慢截断导数部分至多 \(2\sqrt3\,\varepsilon_n\|\chi'\|_\infty/(1+\delta_n)\)。故

\[
\|\varphi'\|_\infty
\le\sqrt{24}+2\sqrt3\|\chi'\|_\infty<\infty.
\tag{40}
\]

函数本身显然一致有界。由 \(\varepsilon_n\to0\)，甚至 \(\varphi(x)\to0\) 当 \(|x|\to\infty\)。

### 5.2 精确解的拼接

定义

\[
\boxed{u(t,x)=\sum_{n=1}^\infty u_n(t,x-12n),\quad0\le t\le1.}
\tag{41}
\]

由支撑引理，每项在 \(t\le1\) 支撑于

\[
[12n-5,12n+5].
\]

这些区间互不相交且间有正距离。故 (41) 是局部有限的光滑函数；在任意一点的邻域内，它或者等于一个精确解，或者恒等于零。由于 \(f(0)=0\)，它精确满足固定 PDE 及固定初值 (39)。不使用非线性方程的一般叠加原理，只使用支撑分离和局部性。

由 (37)，

\[
\sup_{0\le t\le1,x}|u_n(t,x)|\le r2^{-n-2}.
\]

因而整个解的值域位于

\[
K=\overline{B_{r/2}(0)}\Subset\Omega,
\tag{42}
\]

实际上所有波包的最大值都不超过 \(r/8\)。解不会触及通量的状态域边界。

## 6. 同一个解的梯度范数趋于无穷

由 (12)、(15)、(23)、(37)，对所有 \(0\le t<1\)，

\[
\|(u_n)_x(t)\|_\infty
\le\frac{\sqrt{24}}{1+2^{-n}-t}+2^{-n}
\le\frac{\sqrt{24}}{1-t}+1.
\tag{43}
\]

这给出每个严格早于 1 的闭时间区间上全空间的一致梯度上界。

另一方面，第二分量的快相位为 \(2y\)，因此在波包中心 \(s=0,y=0\)，由 (14)–(15) 精确有

\[
U_{2,y}(t,0,t/\varepsilon_n,0)
=-4b_2(t,0)=-\frac4{1+2^{-n}-t}.
\]

近似引理于是给出精确 PDE 解的不等式

\[
|\partial_xu_2(t,12n)|
\ge\frac4{1+2^{-n}-t}-2^{-n}.
\tag{44}
\]

对每个**固定的** \(t<1\)，对 (44) 取全空间上确界，再令 \(n\to\infty\)：

\[
\|u_x(t,\cdot)\|_\infty\ge\frac4{1-t}.
\tag{45}
\]

结合 (43)，

\[
\boxed{
\frac4{1-t}\le\|u_x(t,\cdot)\|_\infty
\le\frac{\sqrt{24}}{1-t}+1,
\qquad
\lim_{t\uparrow1}\|u_x(t,\cdot)\|_\infty=+\infty.}
\tag{46}
\]

这是真正的极限，而非只在一列时间上的发散。与 (42) 合并，证明题面指定的反例性质。

## 7. 这个反例精确利用了什么

### 7.1 不是一个参数族冒充固定初值

参数族只用于证明每个局部波包的存在与控制。在 (37) 后，所有参数永久固定；(39) 是一条函数，(41) 是它对应的一个精确解，(45)–(46) 针对的就是这个解。

### 7.2 初值导数为何不一致连续

在第 \(n\) 个波包中心及其邻近点，截断函数恒为 1，因而

\[
\phi'_{n,2}(0)=-\frac4{1+2^{-n}},\qquad
\phi'_{n,2}(\pi\varepsilon_n/2)=\frac4{1+2^{-n}}.
\]

两点距离趋零，但导数差趋于 8。这证明 \(\varphi'\) 不一致连续，同时不影响它连续且一致有界的事实。

### 7.3 奇性的位置

每个有限空间紧区间只遇到有限个波包；它们各自光滑存在至 \(t=1\)，并可再局部延拓。因此解在有限位置没有出现本文所证的梯度奇点。失效的是全空间一致梯度界。

所以：若“爆破”被加强为某个固定有限点的梯度发散，或者初值被加强为 \(BUC^1\)、具有一致高阶界、周期数据、单个紧支撑数据，本文的反例不适用；那些版本在本文中没有被证明或证伪。

### 7.4 关于状态域

本文给出的是固定 \(\Omega\) 上处处严格双曲且处处同谱的系统，并证明解留在 \(K\Subset\Omega\)。没有以靠近非双曲状态或系数奇点制造爆破。如果另加“\(f\) 必须在所有 \(\mathbb R^3\) 上定义，并处处具有这三个特征值”，则仍缺少满足该额外要求的全局通量延拓，不能用任意截断延拓代替。

## 附录 A：二维情形的独立正结果

若未知量只有两维，\(Df\) 的两个特征值为常数 \(\lambda_1\ne\lambda_2\)，则定义

\[
h_1(u)=\frac{f(u)-\lambda_2u}{\lambda_1-\lambda_2},\qquad
h_2(u)=\frac{\lambda_1u-f(u)}{\lambda_1-\lambda_2}.
\]

\(Dh_i=P_i\) 正好是两个谱投影，且 \(h_1+h_2=u\)。沿经典解，

\[
(\partial_t+\lambda_i\partial_x)h_i(u)
=P_i(\lambda_iI-Df)u_x=0.
\]

所以在解的存在区间内必有精确公式

\[
u(t,x)=h_1(\varphi(x-\lambda_1t))
+h_2(\varphi(x-\lambda_2t)).
\]

若初始值域处于状态域内的紧集，则

\[
\|u_x(t)\|_\infty
\le\left(\sup_{\varphi(\mathbb R)}\|P_1\|
+\sup_{\varphi(\mathbb R)}\|P_2\|\right)\|\varphi'\|_\infty.
\]

因此本构造的三族共振有实质作用；在二维守恒律中，上述正结果直接排除了相同类型的梯度范数爆破。

## 附录 B：符号核验与证明的区别

配套脚本 `verify_li_counterexample.py` 核验矩阵不变量、通量公式、低阶 Taylor 系数及有限 Fourier 校正的精确代数恒等式。精确同谱性质、能量估计、延拓、固定初值拼接和极限论证由本文证明承担；数值观察或计算机打印结果不代替这些步骤。
