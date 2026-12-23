# A fixed algebraic analytic flux from a degree-two trigonometric profile

Research record, 2026-12-05.

This appendix gives a second fixed conservative constant-spectrum counterexample. Its flux is real analytic and algebraic (a Nash map) on an annular open state domain. It is not asserted to be a polynomial flux. The construction uses only rational functions, finite-dimensional implicit-function theory, and elementary inequalities; root counting is unnecessary for this final example.

## 1. Fixed profile

Write \(s=\sin\theta\), \(c=\cos\theta\), and fix
\[
\boxed{
B(\theta)=\frac{11}{10}-\sin2\theta,\qquad
a(\theta)=\frac{11}{10}(c-1)+\frac{10}{3}s^3.
}
\tag{1.1}
\]
Define
\[
\boxed{
R=-B'+sa
=2-4s^2+\frac{10}{3}s^4+\frac{11}{10}s(c-1),\qquad
A=ca.
}
\tag{1.2}
\]
The exact identities
\[
a'=s(B''-B),\qquad
cA'+sB=-sR',\qquad
cB'-sA=-cR
\tag{1.3}
\]
follow by differentiation. Here primes mean derivatives with respect to \(\theta\).

The state cylinder and its flux trace are
\[
U(\theta,\psi)=\bigl(R(\theta)e^{i\psi},s\bigr),\qquad
\mathcal F(\theta,\psi)=\bigl((A(\theta)+iB(\theta))e^{i\psi},c\bigr).
\tag{1.4}
\]
The first entry is interpreted as two real components.

## 2. Elementary positive bounds

Globally,
\[
B=\frac1{10}+(s-c)^2\ge\frac1{10}.
\tag{2.1}
\]
On \(|\theta|\le\pi/2\), where \(c\ge0\), one has
\[
s(c-1)\ge-s^2.
\]
For \(s<0\), the left side is nonnegative. For \(s\ge0\), this is \(s(s+c-1)\ge0\), and \(s+c\ge1\) follows from \((s+c)^2=1+2sc\).

Consequently, putting \(z=s^2\),
\[
R\ge2-\frac{51}{10}z+\frac{10}{3}z^2
=\frac{197}{4000}
+\frac{10}{3}\left(z-\frac{153}{200}\right)^2
\ge\frac{197}{4000}.
\tag{2.2}
\]
Moreover,
\[
R'
=sc\left[-8+\frac{40}{3}s^2\right]
+\frac{11}{10}(\cos2\theta-c).
\]
Using \(|sc|\le1/2\), the bracket's absolute value at most 8, and
\(|\cos2\theta-c|\le2\), gives
\[
|R'|\le\frac{31}{5}.
\tag{2.3}
\]

Introduce the rational parameter
\[
q=\tan(\theta/2),\qquad
s(q)=\frac{2q}{1+q^2},\qquad
c(q)=\frac{1-q^2}{1+q^2}.
\tag{2.4}
\]
Since \(d\theta/dq=2/(1+q^2)\), \(|R_q|\le62/5\). At the two core endpoints,
\[
R(1)=\frac7{30},\qquad R(-1)=\frac{73}{30}.
\]
For \(1\le q\le65/64\),
\[
R(q)\ge\frac7{30}-\frac{62}{5}\frac1{64}
=\frac{19}{480}.
\]
The left extra interval has a larger lower bound. Combining with (2.2),
\[
\boxed{
R(q)\ge\frac{19}{480}>0
\quad\text{for }|q|\le65/64.
}
\tag{2.5}
\]
This is a purely hand-checkable positivity proof.

## 3. Embedded compact state cylinder and its normal coordinates

Let the outer interval be \(|q|\le65/64\), and the inner parameter interval be
\[
|q|<129/128.
\]
Both contain the solution's core interval \([-1,1]\).

The map \(U\) in (1.4) is injective on the outer interval times the circle. Indeed, \(R>0\), so equal states determine the same angle modulo \(2\pi\), and their third components give the same \(s\). The expression for \(R\) then determines \(c\) whenever \(s\ne0\), because its only \(c\)-dependent term is \((11/10)s(c-1)\). If \(s=0\), the relevant angle interval lies strictly inside \((-\pi,\pi)\), so \(\theta=0\) is the unique possibility. Thus both \(s,c\), and hence \(\theta\), are determined.

The derivatives \(U_\theta\) and \(U_\psi\) are independent. If \(c\ne0\), the third component of \(U_\theta\) is nonzero. If \(c=0\), (1.3) gives \(R'=-B\ne0\).

An analytic, nowhere-zero transverse normal is
\[
N(\theta,\psi)=\bigl(-c\,e^{i\psi},R'(\theta)\bigr).
\]
Use
\[
\mathcal G(q,\psi,n)=U(q,\psi)+nN(q,\psi).
\tag{3.1}
\]
At \(n=0\), its Jacobian determinant with respect to \((q,\psi,n)\) is
\[
\frac{2}{1+q^2}R\bigl((R')^2+c^2\bigr)>0.
\tag{3.2}
\]
The compact embedding and (3.2) give a uniform small tubular neighborhood on which these are single-valued analytic coordinates.

All functions in (3.1), except for the circular parameterization, are rational functions of \(q\) with rational coefficients. The circle can equivalently be represented by real variables \(e_1,e_2\) satisfying \(e_1^2+e_2^2=1\); the map is rational in \(q,n,e_1,e_2\).

## 4. Six explicit rational equations for the flux

For \(\lambda=-1,0,1\), define rational functions
\[
S_\lambda(q)=(A(q)-\lambda R(q))^2+B(q)^2,\qquad
C_\lambda(q)=c(q)-\lambda s(q).
\tag{4.1}
\]
The unknowns are a flux vector \(f=(f_1,f_2,f_3)\) and three scalar auxiliary variables \(q_{-1},q_0,q_1\). Impose
\[
\boxed{
\begin{aligned}
(f_1-\lambda u_1)^2+(f_2-\lambda u_2)^2
 &= S_\lambda(q_\lambda),\\
f_3-\lambda u_3 &= C_\lambda(q_\lambda),
\end{aligned}
\qquad\lambda=-1,0,1.
}
\tag{4.2}
\]
Multiplying by powers of \(1+q_\lambda^2\) turns these into six polynomial equations with rational coefficients. No elimination to a single enormous polynomial is necessary.

On the cylinder \(u=U(\theta,\psi)\), the prescribed solution is
\[
f=\mathcal F(\theta,\psi),\qquad q_{-1}=q_0=q_1=q.
\tag{4.3}
\]

### 4.1 Exact noncharacteristic determinant

First use auxiliary angle variables \(\theta_\lambda\), and set
\[
D_\lambda=(A-\lambda R)(A'-\lambda R')+BB'.
\]
Order the six equation rows by \(\lambda=-1,0,1\), with the radial equation first and the third-component equation second in each pair. Order the unknown columns as
\[
(f_1,f_2,f_3,\theta_{-1},\theta_0,\theta_1).
\]
At \(\psi=0\), the radial equation's row has first three entries
\[
(2(A-\lambda R),2B,0)
\]
and its \(\theta_\lambda\) entry is \(-2D_\lambda\). The third-component equation's row has first entries \((0,0,1)\) and \(\theta_\lambda\) entry \(s+\lambda c\).

Direct expansion gives
\[
\det J_6
=-16BR\,[AA'c^2+AR'sc+A'Rsc+BB'c^2+RR's^2].
\]
The bracket equals
\[
(cA+sR)(cA'+sR')+c^2BB'
=-sB(cA+sR)+c^2BB'=-BR,
\]
using (1.3). Therefore
\[
\boxed{\det J_6=16B^2R^2>0.}
\tag{4.4}
\]
No division by \(c\), \(D_\lambda\), or any radius derivative occurs. In particular, monotonicity of the three projected image radii is unnecessary.

Changing each auxiliary angle to \(q_\lambda\) multiplies the corresponding column by \(2/(1+q^2)\). Thus
\[
\boxed{
\det D_{(f,q_{-1},q_0,q_1)}(4.2)
=\frac{128B^2R^2}{(1+q^2)^3}>0.
}
\tag{4.5}
\]
Rotations of the first two components have determinant 1, so this formula holds for every \(\psi\).

### 4.2 A fixed common branch

The ordinary analytic implicit function theorem now supplies a unique analytic branch near (4.3). Compactness of the inner closed \(q\)-interval and periodicity give a common state tube.

One can make the choice fixed without an unspecified parameter family. Let \(Y_0(q)=(A(q),B(q),c(q),q,q,q)\) in the rotating frame, and let \(J_0(q)\) be the reference six-dimensional Jacobian from (4.5). For each integer \(m\ge20\), put \(\delta_m=2^{-m}\) and use the state normal width \(\delta_m^2\). Choose the least \(m\) for which:

1. (3.1) is injective with nonsingular Jacobian on the closed inner parameter cylinder and \(|n|\le\delta_m^2\);
2. the three auxiliary coordinates stay in the outer interval whenever \(|Y-Y_0|\le\delta_m\);
3. the fixed-Jacobian Newton map
   \[
   Y\longmapsto Y-J_0(q)^{-1}\mathcal Q(q,n,Y)
   \]
   has derivative norm at most \(1/2\) on that ball and its displacement at \(Y_0\) is at most \(\delta_m/4\).

Here \(\mathcal Q\) is exactly the six residuals (4.2), expressed in the rotating frame. Such integers exist: the reference Jacobian is uniformly invertible, the coefficients are analytic on a compact parameter neighborhood, residuals vanish when \(n=0\), and \(|n|\le\delta_m^2\) shrinks faster than the root ball. The tubular condition follows from the compact embedding. These rules fix one integer and one open state domain once and for all.

The Newton map is a contraction on the specified common ball. Thus local branches agree, and the resulting flux \(F_{\rm alg}\) is single-valued and analytic throughout the fixed domain. The auxiliary roots are analytic functions there as well.

## 5. Exact constant spectrum

Write \(y_\lambda=F_{\rm alg}(u)-\lambda u\). Differentiate the two equations in (4.2). Eliminating \(Dq_\lambda\) gives the row vector
\[
\ell_\lambda(u)
=S_\lambda'(q_\lambda)e_z^T
-2C_\lambda'(q_\lambda)(y_{\lambda,1},y_{\lambda,2},0)
\tag{5.1}
\]
with
\[
\ell_\lambda(u)(DF_{\rm alg}(u)-\lambda I)=0.
\tag{5.2}
\]
Primes in this section denote \(q\)-derivatives.

Let \(L\) have these three rows in the order \(-1,0,1\). With the row order of (4.4), direct elimination yields
\[
\det J_6=-\det L.
\]
Hence \(L\) is invertible on the implicit-function branch. Therefore
\[
\boxed{
L\,DF_{\rm alg}=\operatorname{diag}(-1,0,1)L.
}
\tag{5.3}
\]
The flux is conservative by construction, has the exact constant simple spectrum \(-1,0,1\), and has the smooth positive symmetrizer \(L^TL\).

## 6. Why the flux is algebraic analytic

The state parameterization, its local inverse, and the equations (4.2) are rational or algebraic with rational coefficients. The fixed branch is specified by semialgebraic neighborhood conditions and uniqueness. Its graph is semialgebraic, while the implicit function theorem makes the branch real analytic. Thus \(F_{\rm alg}\) is a Nash map: each component is algebraic over the rational functions in the state variables.

This does not mean that the components of \(F_{\rm alg}\) are polynomials. The auxiliary-variable formulation (4.2) is a convenient exact description of the algebraic branch.

## 7. Exact bounded solution and blow-up

Let
\[
\tau=1-t,\qquad
\theta=\arctan(x/\tau),\qquad
\psi=-\frac12\log(\tau^2+x^2),
\]
and define
\[
u_{\rm alg}(t,x)=U(\theta,\psi).
\tag{7.1}
\]
Equations (1.3) give, with
\[
V_1=c\partial_\theta-s\partial_\psi,\qquad
V_2=s\partial_\theta+c\partial_\psi,
\]
the exact relation
\[
d\mathcal F(V_1)=-dU(V_2).
\]
Since
\[
u_x=\frac c\tau\,dU(V_1),\qquad
u_t=\frac c\tau\,dU(V_2),
\]
the conservation law
\[
u_t+\partial_xF_{\rm alg}(u)=0
\]
holds identically.

All states lie in the fixed compact cylinder with \(|q|\le1\), strictly inside the fixed state domain. At \(\theta=0\),
\[
R(0)=2,\qquad R'(0)=0.
\]
Therefore
\[
u(t,0)=(2\cos(-\log\tau),2\sin(-\log\tau),0),
\]
\[
\boxed{u_x(t,0)=(0,0,\tau^{-1}),\qquad |u_x(t,0)|=\frac1{1-t}.}
\tag{7.2}
\]
At the same point \(|u_t(t,0)|=2/(1-t)\).
The initial datum
\[
U\left(\arctan x,-\frac12\log(1+x^2)\right)
\]
has bounded derivatives of all orders and lies in every \(H^s_{\rm ul}\).

The same small-gradient exterior lemma and finite-propagation gluing used in the preceding examples applies to this fixed flux. After choosing one sufficiently large cutoff scale once from this flux's own coefficient bounds and translating the background \(U(0,0)=(2,0,0)\), it gives one fixed \(C_c^\infty\) datum, a compact state range, and the same finite-point blow-up (7.2). A numerical cutoff scale from the other example is not transferred to this different flux.

## 8. Verification and retained scope

The new script verify_nash_counterexample.py checks the exact profile identities, the six-dimensional determinant, auxiliary elimination and the left eigenframe, the rational parameterization, the elementary bound constants, and the center derivatives.

A prior degree-eight search also succeeded. Its record consists of verify_algebraic_profile.py, algebraic_profile_certificate.json, and check_algebraic_certificate.py. The last file uses only Python's standard-library Fraction arithmetic to check each complete Sturm chain, its endpoint variations, and denominator positivity. That larger certificate is an exploratory record, not a dependency of the present degree-two proof.

This example retains an annular open state domain and an oscillatory terminal state. It has no globally single-valued strictly convex entropy pair on a neighborhood of its full state range. To see this, average any such pair over rotations. The averaged entropy has the form \(h(r,z)\) and still has positive definite Hessian, so \(h_r/r>0\). The averaged entropy flux is rotation-invariant. Along any complete state circle on the prescribed cylinder, however, entropy compatibility gives
\[
\partial_\psi Q_{\rm entropy}
=D\eta\,\partial_\psi F_{\rm alg}
=-B(\theta)h_r,
\]
which is nonzero because \(B>0\). This contradicts rotation invariance. This argument excludes a global entropy pair; it does not by itself exclude a Hessian-positive function whose compatible entropy-flux one-form is closed but not globally exact.
