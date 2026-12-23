# An open infinite-dimensional family of analytic cylinder profiles

Research record, 2026-12-05.

This note proves that the bounded-state finite-point blow-up construction is not confined to the single profile \(e^{-\theta}\). It yields an open neighborhood in an infinite-dimensional space of analytic profile functions.

The openness asserted here concerns the profile construction below. It is not openness under arbitrary perturbations of the PDE flux or of the initial data, and is not a theorem about generic blow-up in the class of all linearly degenerate systems.

## 1. Profile class and formulas

Fix
\[
b=7/4,\qquad I=[-b,b],\qquad J=[-\pi/2,\pi/2].
\]
Let \(B\) be real analytic on an open neighborhood of \(I\). The reference profile is
\[
B_0(\theta)=e^{-\theta}.
\]
For such \(B\), define
\[
a(\theta)=\int_0^\theta
\sin q\,[B''(q)-B(q)]\,dq,
\tag{1.1}
\]
\[
\boxed{
R(\theta)=-B'(\theta)+\sin\theta\,a(\theta),\qquad
A(\theta)=\cos\theta\,a(\theta).
}
\tag{1.2}
\]
These are real analytic. At the reference profile,
\[
a=0,\qquad R=e^{-\theta},\qquad A=0.
\tag{1.3}
\]

Identify the first two components of \(\mathbb R^3\) with \(\mathbb C\). Define a state cylinder and its proposed flux trace by
\[
U_B(\theta,\psi)
=\left(R(\theta)e^{i\psi},\ \sin\theta\right),
\tag{1.4}
\]
\[
\mathcal F_B(\theta,\psi)
=\left((A(\theta)+iB(\theta))e^{i\psi},\ \cos\theta\right).
\tag{1.5}
\]
The signs use the angular variable \(\psi=-\log|\tau+ix|\). For \(B=B_0\), this is the complex conjugate of the first two components of the previously displayed explicit solution. The real linear reflection of the second component leaves the spectrum unchanged.

## 2. Exact differential identities

Write \(s=\sin\theta\), \(c=\cos\theta\). From
\[
a'=s(B''-B),\qquad R=-B'+sa,\qquad A=ca,
\]
one gets
\[
cA'+sB
=-sc\,a+c^2a'+sB
=-sR',
\]
\[
cB'-sA=c(B'-sa)=-cR.
\tag{2.1}
\]
Let
\[
V_1=c\,\partial_\theta-s\,\partial_\psi,\qquad
V_2=s\,\partial_\theta+c\,\partial_\psi.
\]
The complex component of (2.1), together with
\[
c\,\partial_\theta(\cos\theta)
=-s\,\partial_\theta(\sin\theta),
\]
proves the exact identity
\[
\boxed{d\mathcal F_B(V_1)=-dU_B(V_2).}
\tag{2.2}
\]
This holds for every analytic \(B\); it is not an approximation or a perturbative PDE residual estimate.

## 3. Conditions preserved in a profile neighborhood

Equip these analytic functions with the \(C^3(I)\) norm. The maps
\[
B\longmapsto a,\quad B\longmapsto R,\quad B\longmapsto A
\]
are continuous into at least \(C^1(I)\). The stronger \(C^3\) norm leaves room to control the derivatives used in defining the surface normals and their neighborhoods.

At \(B=B_0\), both \(B\) and \(R\) are positive, and
\[
R'=-e^{-\theta}<0.
\]
By compactness of \(I\), there is \(\eta_1>0\) such that
\[
\|B-B_0\|_{C^3(I)}<\eta_1
\]
implies
\[
B>0,\qquad R>0,\qquad R'<0
\quad\text{throughout }I,
\tag{3.1}
\]
with each inequality separated uniformly from zero.

Consequently \(U_B\) embeds \(I\times\mathbb S^1\): the positive complex radius determines \(\theta\) uniquely because \(R\) is strictly decreasing, and then determines the circular angle. Its tangent derivatives are independent. The tubular coordinates
\[
G_B(\theta,\psi,n)
=\left(R(\theta)e^{i\psi},\ \sin\theta+n\right)
\tag{3.2}
\]
have Jacobian determinant \(R'R\ne0\), hence give single-valued analytic coordinates near this cylinder.

## 4. The three projected image surfaces

For \(\lambda\in\{-1,0,1\}\), set
\[
\rho_\lambda(\theta)
=\sqrt{(A(\theta)-\lambda R(\theta))^2+B(\theta)^2},
\]
\[
C_\lambda(\theta)=\cos\theta-\lambda\sin\theta.
\tag{4.1}
\]
Then
\[
\mathcal F_B-\lambda U_B
=\left((A-\lambda R+iB)e^{i\psi},\ C_\lambda\right)
\]
has positive planar radius \(\rho_\lambda\).

At \(B_0\),
\[
\rho_\lambda(\theta)=\sqrt{1+\lambda^2}\,e^{-\theta},\qquad
\rho_\lambda'=-\sqrt{1+\lambda^2}\,e^{-\theta}<0.
\tag{4.2}
\]
The maps \(B\mapsto\rho_\lambda\) are continuous into \(C^1(I)\). Shrinking the same \(C^3\) neighborhood if necessary gives
\[
\rho_\lambda>0,\qquad \rho_\lambda'<0
\quad\text{on }I,\quad \lambda=-1,0,1.
\tag{4.3}
\]

Thus each \(\rho_\lambda\) has a single-valued analytic inverse \(T_\lambda\) on its image interval. On the corresponding radial annular region, define the analytic hypersurface function
\[
\boxed{
\Psi_\lambda^B(y)
=y_3-C_\lambda\!\left(T_\lambda(|y_\perp|)\right).
}
\tag{4.4}
\]
It satisfies
\[
\Psi_\lambda^B(\mathcal F_B(\theta,\psi)-\lambda U_B(\theta,\psi))=0.
\]
Its normal is nonzero because its derivative with respect to \(y_3\) is 1.

## 5. Independence of normals and conservative completion

Let \(L_B(\theta,\psi)\) have rows
\[
D\Psi_\lambda^B
\left(\mathcal F_B(\theta,\psi)-\lambda U_B(\theta,\psi)\right),
\quad\lambda=-1,0,1.
\]
In the cylindrical orthogonal frame, the reference rows are
\[
\ell_\lambda^0=
\left(
\frac{\lambda(s+\lambda c)}{(1+\lambda^2)r},
-\frac{s+\lambda c}{(1+\lambda^2)r},
1
\right),\qquad r=e^{-\theta}.
\tag{5.1}
\]
Their determinant is
\[
\det L_{B_0}=\frac1{2r^2}>0.
\tag{5.2}
\]

The rows for general \(B\) depend continuously on the profile and its derivatives: differentiating (4.4) gives a radial coefficient
\[
-\frac{C_\lambda'(\theta)}{\rho_\lambda'(\theta)},
\]
times the unit vector in the direction \(A-\lambda R+iB\), and a third component equal to 1. Positivity of \(\rho_\lambda\), nonvanishing of \(\rho_\lambda'\), and the \(C^3\) bounds make this dependence uniform on the compact cylinder.

Hence there is \(\eta_2>0\) such that
\[
\|B-B_0\|_{C^3(I)}<\eta_2
\]
implies
\[
\det L_B(\theta,\psi)\ge\frac14 e^{-2b}>0
\quad(\theta\in I,\ \psi\in\mathbb S^1).
\tag{5.3}
\]
Take one positive \(\eta\) small enough for all preceding properties.

There is also a stronger exact determinant identity. Put
\[
D_\lambda=(A-\lambda R)(A'-\lambda R')+BB'
=\rho_\lambda\rho_\lambda'.
\]
The normal rows are
\[
\ell_\lambda=
\left(
\frac{(s+\lambda c)(A-\lambda R)}{D_\lambda},
\frac{(s+\lambda c)B}{D_\lambda},1
\right).
\]
Multiplying each row by \(D_\lambda\), expanding the determinant, and using the two identities (2.1) gives
\[
\boxed{
\det L_B
=-\frac{2B^2R^2}{D_{-1}D_0D_1}.
}
\tag{5.3a}
\]
For clarity, the numerator before using (2.1) is
\[
2BR\,[AA'c^2+AR'sc+A'Rsc+BB'c^2+RR's^2].
\]
The bracket equals
\[
(cA+sR)(cA'+sR')+c^2BB'
=-sB(cA+sR)+c^2BB'=-BR.
\]
This derivation makes no division by \(c\), so it remains valid at \(\theta=\pm\pi/2\). Consequently positivity of \(B,R\) and nonvanishing of the three radius derivatives already force the normals to be independent; a separate small-perturbation estimate on the determinant is unnecessary.

For any one fixed admissible profile \(B\), solve the three scalar equations
\[
\Psi_\lambda^B(F_B(u)-\lambda u)=0,\qquad \lambda=-1,0,1,
\tag{5.4}
\]
with the branch specified by
\[
F_B(U_B(\theta,\psi))=\mathcal F_B(\theta,\psi).
\]
The finite-dimensional analytic implicit function theorem applies because of (5.3). A uniform tubular neighborhood of the compact subcylinder \(J\times\mathbb S^1\) can be chosen. The branch is single-valued: in coordinates (3.2), rotation equivariance reduces the implicit equations to the two parameters \((\theta,n)\), and the uniformly invertible reference Jacobian provides a common local uniqueness neighborhood; on overlaps the branches agree.

Differentiating (5.4) gives
\[
L_B(u)\,DF_B(u)
=\operatorname{diag}(-1,0,1)L_B(u).
\tag{5.5}
\]
Thus \(F_B\) is a genuine analytic conservative flux, defined on an open neighborhood \(\Omega_B\) of the compact state cylinder, with constant simple spectrum \(-1,0,1\). It has the smooth symmetrizer \(L_B^TL_B\).

No Cauchy–Kowalevski theorem is required.

## 6. Exact bounded-state blow-up for every admissible profile

Let
\[
\tau=1-t,\qquad
\theta(t,x)=\arctan(x/\tau),\qquad
\psi(t,x)=-\tfrac12\log(\tau^2+x^2),
\]
and define
\[
u_B(t,x)=U_B(\theta(t,x),\psi(t,x)).
\tag{6.1}
\]
Direct differentiation yields
\[
u_{B,x}=\frac{\cos\theta}{\tau}\,dU_B(V_1),\qquad
u_{B,t}=\frac{\cos\theta}{\tau}\,dU_B(V_2).
\]
Equation (2.2) therefore proves exactly
\[
u_{B,t}+\partial_xF_B(u_B)=0.
\tag{6.2}
\]
Its full state range lies in the fixed compact set
\[
K_B=U_B(J\times\mathbb S^1)\Subset\Omega_B.
\]

At \(x=0\), \(\theta=0\), \(\psi=-\log\tau\), and \(\psi_x=0\). Hence
\[
\boxed{
|u_{B,x}(t,0)|
=\frac{\sqrt{R'(0)^2+1}}{1-t}.
}
\tag{6.3}
\]
Since \(a(0)=0\) and \(R'(0)=-B''(0)\), the coefficient can also be written
\[
\sqrt{B''(0)^2+1}>0.
\]
The circle radius \(R(0)>0\), so the terminal behavior remains oscillatory.

The fixed initial datum
\[
u_B(0,x)
=U_B\left(\arctan x,-\tfrac12\log(1+x^2)\right)
\tag{6.4}
\]
has bounded derivatives of every order. This follows because the profile derivatives are bounded on a compact neighborhood of \(J\), the angular variable occurs through periodic smooth functions, and the positive-order derivatives of \(\arctan x\) and \(\log(1+x^2)\) are bounded. Thus the datum lies in every uniformly local Sobolev space.

The previously proved localization lemma applies to each fixed \(F_B\). Keeping (6.4) on a large fixed central interval, cutting off its \(\theta,\psi\) parameters to the same background state in the tails, and using small-gradient auxiliary solutions gives one fixed compactly supported smooth perturbation of \(U_B(0,0)\). After translating that background, the datum belongs to \(C_c^\infty\). Finite propagation leaves (6.3) unchanged.

## 7. Exact meaning of the family result

There is an open \(C^3(I)\) neighborhood of \(e^{-\theta}\), inside the infinite-dimensional class of functions analytic on a neighborhood of \(I\), such that every profile in it produces a bounded-state finite-point blow-up example by the explicit formulas above.

The PDE and datum are fixed once one profile is fixed. The family result is additional to, and not a replacement for, the single fixed example.

This proves robustness under the specified analytic profile variations. It does not show:

- an open set of blow-up-producing fluxes in the space of all constant-spectrum fluxes;
- blow-up stability under arbitrary initial-data perturbations;
- genericity or typicality in a defined Baire-category or measure-theoretic sense;
- a convex-state-domain, global-entropy, or terminal-continuity version.

In particular, the informal word “typically” in a conjectural discussion cannot be converted into a genericity theorem or its negation without separately specifying the ambient class and topology.
