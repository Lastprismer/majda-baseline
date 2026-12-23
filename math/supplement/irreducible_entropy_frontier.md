# The irreducible convex-entropy frontier: a compatible eighth-order Hessian-pencil jet

Date: 2026-12-05.

## 1. Question, proved result, and stopping point

The explicit model in `convex_entropy_nonrich_global_model.md` disproves the implication “positive-Hessian entropy plus three distinct constant speeds forces richness.” However, that model retains one Riemann-invariant characteristic family. The stronger question considered here is whether a conservative three-component system with a positive-Hessian entropy and three distinct constant speeds can have **all three transverse characteristic couplings nonzero at the same state**.

This note does not construct such an exact constant-spectrum system and does not prove it impossible. It proves a useful finite-order fact:

> There are explicitly specified real polynomials h,g of degree eight with D²h(0)=I, D²g(0)=diag(−1,0,1), and all three transverse conservative couplings b₁=b₂=b₃=1 at the origin, such that
> \[
> \det D^2(g+h)=O(|p|^7),\qquad
> \det D^2g=O(|p|^7),\qquad
> \det D^2(g-h)=O(|p|^7).
> \]
> Each determinant has a nonzero term of degree seven, so none is claimed to vanish identically.

In other words, all three constant-spectrum equations and all their derivatives through total order six hold at the base point. The positive-Hessian condition is satisfied on an actual neighborhood. Thus there is no contradiction in these finite prolongations that forces any b_i to vanish. The first nontrivial three-family compatibility conditions arise at potential degree six; they can be satisfied. Further compatibility at potential degree eight can also be satisfied by choosing previously free seventh-order coefficients.

The remaining obstacle is genuinely differential: construct an all-order compatible formal solution and prove convergence, or find a later compatibility identity that forbids these irreducible jets. Straightness of the three Hessian-null line families and the pointwise entropy relation alone do not settle that obstacle. We stop after this exact finite-order result rather than continuing mechanical degree-by-degree searches.

## 2. The Hessian-pencil formulation

Let p=(x,y,z), let H=D²h and G=D²g, and assume H>0. The Legendre change

\[
u=\nabla h(p),\qquad F(u)=\nabla g(p(u))
\tag{2.1}
\]

is locally invertible and constructs a conservative system with strictly convex entropy

\[
\eta(u)=p\cdot u-h(p),\qquad
q(u)=p\cdot\nabla g(p)-g(p).
\tag{2.2}
\]

The flux Jacobian is \(DF=GH^{-1}\), similar to the symmetric matrix \(H^{-1/2}GH^{-1/2}\). Its spectrum is exactly (−1,0,1) if and only if

\[
\boxed{
\det(G+H)=0,\qquad\det G=0,\qquad\det(G-H)=0.}
\tag{2.3}
\]

Indeed, the determinant of G−λH is cubic with nonzero leading coefficient, and (2.3) supplies the three distinct roots. Thus the local existence question is the overdetermined system of three scalar second-order Monge–Ampère equations (2.3) for two potentials h,g, with the open inequality H>0.

For an exact solution, H±G are positive semidefinite of rank two: this follows by congruence from I±H⁻¹/²GH⁻¹/². Their null curves, as well as the null curves of G, are straight up to reparameterization. These facts supply geometry but do not by themselves show that any pairwise characteristic distribution is involutive.

## 3. The third-order freedom permits three nonzero couplings

Normalize at the origin

\[
H(0)=I,\qquad G(0)=\Lambda=\operatorname{diag}(\lambda_1,\lambda_2,\lambda_3),
\qquad(\lambda_1,\lambda_2,\lambda_3)=(-1,0,1).
\]

Write C=D³h(0), D=D³g(0). First derivatives of the three spectral equations imply

\[
D_{iik}=\lambda_i C_{iik}\qquad\text{for all }i,k.
\tag{3.1}
\]

The completely mixed entries a=C₁₂₃ and b=D₁₂₃ remain free at this order. In the conservative u coordinates of (2.1), whose right eigenvectors at the origin are the standard basis,

\[
\ell_iD^2F(r_j,r_k)=D_{ijk}-\lambda_i C_{ijk},
\qquad \{i,j,k\}=\{1,2,3\}.
\]

Thus the three couplings are

\[
\boxed{b_i=b-\lambda_i a.}
\tag{3.2}
\]

Choosing a=0,b=1 gives b₁=b₂=b₃=1 while the entropy Hessian at the origin is I. The entropy compatibility identity is then simply 1−2+1=0; positivity does not exclude this triple.

For completeness, the transverse bracket coefficient in any simple-spectrum conservative system is

\[
\ell_i[r_j,r_k]
=\frac{\lambda_j-\lambda_k}
{(\lambda_k-\lambda_i)(\lambda_j-\lambda_i)}
\ell_iD^2F(r_j,r_k),
\quad i,j,k\text{ distinct}.
\tag{3.3}
\]

This follows by differentiating the eigenvector equations and using the symmetry of D²F. For b_i=1 and the cyclic choices (i,j,k)=(1,2,3),(2,3,1),(3,1,2), the coefficients are respectively

\[
-\tfrac12,\qquad-2,\qquad-\tfrac12.
\tag{3.4}
\]

All three rank-two characteristic distributions therefore fail involutivity at the base point.

## 4. Fourth order and the first genuine compatibility

With only C₁₂₃=a and D₁₂₃=b nonzero among the cubic tensors, differentiating the spectral equations a second time gives, for i≠k and j the remaining index,

\[
G^{(4)}_{iikk}-\lambda_i H^{(4)}_{iikk}
=\frac{2(b-\lambda_i a)^2}{\lambda_j-\lambda_i}.
\tag{4.1}
\]

The equation with i and k exchanged involves the same two fourth-order unknowns. Since λ_i≠λ_k, the pair always has a unique solution. Positivity places no additional sign condition on these fourth derivatives because H(0)=I and positivity is open.

For a=0,b=1, a particularly simple choice is

\[
H^{(4)}_{1122}=-1,\quad H^{(4)}_{1133}=2,\quad
H^{(4)}_{2233}=-1,
\]

\[
G^{(4)}_{1122}=2,\quad G^{(4)}_{1133}=0,\quad
G^{(4)}_{2233}=-2,
\tag{4.2}
\]

with all other fourth-order entries zero. Here H⁽⁴⁾ and G⁽⁴⁾ mean D⁴h(0), D⁴g(0), not fourth derivatives of the Hessian matrices.

There is a simple way to see where a genuine three-family constraint first appears. Suppose all potential terms below degree d have been chosen. Let h_α,g_α be the ordinary coefficients of a degree-d monomial p^α. In equation i, the new coefficient multiplying p^(α−2e_i), when α_i≥2, is

\[
\alpha_i(\alpha_i-1)
\prod_{j\ne i}(\lambda_j-\lambda_i)
(g_\alpha-\lambda_i h_\alpha).
\tag{4.3}
\]

The remaining contribution is already known from the lower-degree terms. If only one or two entries of α are at least two, there are at most two equations for the two unknown coefficients. Two equations are independent because the speeds differ. The first possibility of three equations for the same pair occurs at d=6, α=(2,2,2).

Keeping the fourth-order choice (4.2), let k₃₁₁,k₁₃₁,k₁₁₃ denote the free coefficients of x³yz,xy³z,xyz³ in the fifth-degree part of h. The first compatibility is exactly

\[
\boxed{k_{113}-2k_{131}+k_{311}=0.}
\tag{4.4}
\]

It can be satisfied by taking these coefficients to be zero. For that choice, h₆ contains −3x²y²z²/4 and the coefficient of x²y²z² in g₆ is zero. Thus the first nontrivial compatibility does not force any b_i to vanish.

The equations at degree seven also solve for the choices below. At degree eight, leave the coefficients k₅₁₁,k₁₅₁,k₁₁₅ of x⁵yz,xy⁵z,xyz⁵ in h₇ free, with the other preceding free coefficients set as in Section 5. There are six multiindices with all entries at least two. Their normalized compatibility conditions are:

| Multiindex | Compatibility expression |
|---|---:|
| (4,2,2) | 5k₅₁₁−9 |
| (3,3,2) | 0 |
| (3,2,3) | 0 |
| (2,4,2) | −10k₁₅₁ |
| (2,3,3) | 0 |
| (2,2,4) | 5k₁₁₅+9 |

Choosing

\[
k_{511}=9/5,\qquad k_{151}=0,\qquad k_{115}=-9/5
\tag{4.5}
\]

satisfies all six. In particular, an incompatibility encountered by setting every free coefficient to zero at every step would be an artifact of that choice, not a geometric impossibility theorem.

## 5. Complete explicit eighth-order polynomials

The following compact notation specifies the polynomials without any implicit coefficient choices:

\[
\sigma=x^2+z^2,\quad \pi=x^2z^2,\quad \omega=y^2,
\quad\delta=x^2-z^2,\quad\tau=xyz.
\]

Let \(h=\sum_{d=2}^8h_d\) and \(g=\sum_{d=2}^8g_d\), where each subscript is its total degree. Set

\[
\begin{aligned}
h_2&=(\sigma+\omega)/2,& h_3&=0,\\
h_4&=\pi/2-\sigma\omega/4,& h_5&=0,\\
h_6&=\frac3{16}\sigma(\omega^2-2\sigma\omega+4\pi),\\
h_7&=\tau\delta\left(\frac95\sigma+\frac34\omega\right),\\
h_8&=\frac{79}{80}\omega\sigma^3-\frac7{40}\pi\sigma^2
+\frac98\omega^2\sigma^2-\frac{411}{40}\pi\omega\sigma
-\frac5{32}\omega^3\sigma+\frac{13}5\pi^2-\frac94\pi\omega^2.
\end{aligned}
\tag{5.1}
\]

Set

\[
\begin{aligned}
g_2&=-\delta/2,& g_3&=\tau,\\
g_4&=\delta\omega/2,&
g_5&=\frac\tau2(\sigma-2\omega),\\
g_6&=\frac\delta2(\sigma\omega-\omega^2-\pi),\\
g_7&=\tau\left(\omega^2-2\sigma\omega-\frac{31}{20}\sigma^2+\frac{28}5\pi\right),\\
g_8&=\delta\left(-\frac{37}{40}\omega\sigma^2+\frac{44}5\pi\omega
+\frac3{10}\pi\sigma-\frac32\omega^2\sigma+\frac12\omega^3\right).
\end{aligned}
\tag{5.2}
\]

Every coefficient is rational. Direct expansion proves

\[
[p^\alpha]\det D^2(g-\lambda h)=0
\quad\text{for }|\alpha|\le6,\quad\lambda\in\{-1,0,1\}.
\tag{5.3}
\]

For each λ the least nonzero total degree of the residual determinant is exactly seven. The accompanying verification script contains the fully expanded forms as well as independent checks of the compact forms (5.1)–(5.2). It uses no solver or search to reconstruct missing coefficients.

Because D²h(0)=I, there is a neighborhood on which D²h>0. Hence (2.1)–(2.2) applied to these finite polynomials actually produces an analytic strictly hyperbolic conservative system with a strictly convex entropy and with all three characteristic distributions nonintegrable near the origin. **Its characteristic speeds are not exactly constant.** The speeds equal −1,0,1 up to errors O(|p|⁷); since u=p+O(|p|³), the same statement holds with |u| in place of |p|. This follows from (5.3), simple separated eigenvalues, and the nonzero derivative with respect to λ of the characteristic determinant at each root.

Thus the example is a finite-order obstruction to a low-order rigidity argument, not a solution of the exact constant-spectrum problem. No solution evolution or singularity claim is attached to this polynomial jet.

## 6. A rational rank-two candidate for the next step

A separate concrete candidate, proposed during the exploration, is

\[
\boxed{
g_{\mathrm{rat}}(x,y,z)=
\frac{-x^2+2xyz+z^2}{2(1+y^2)}.}
\tag{6.1}
\]

Its Hessian determinant vanishes identically. Its (x,z) principal minor is −1/(1+y²), which never vanishes; hence its Hessian has rank two and signature (−,+,0) on all of R³. A global nonzero kernel vector is

\[
\left(\frac{z+xy}{1+y^2},\ 1,\ \frac{-x+yz}{1+y^2}\right)^T.
\]

One way to understand the rank-two property is to regard it as a quadratic form in (x,z): its coefficient matrix has inverse

\[
\begin{pmatrix}-1&y\\y&1\end{pmatrix},
\]

which is affine in y. The corresponding partial Legendre transform is affine in y, giving the rank-two identity. It is also verified directly in the script.

The fifth-degree part of (6.1) differs from the particular choice g₅ in (5.2). That difference is not a reason to reject it: choose the free fifth-degree part of h to be

\[
h_5=\tfrac12(x^3yz-xyz^3).
\tag{6.2}
\]

It satisfies (4.4), and a compatible sixth-degree term is

\[
\begin{aligned}
h_6={}&\tfrac18x^4y^2+\tfrac14x^4z^2+\tfrac3{16}x^2y^4
-\tfrac94x^2y^2z^2+\tfrac14x^2z^4\\
&+\tfrac3{16}y^4z^2+\tfrac18y^2z^4.
\end{aligned}
\tag{6.3}
\]

With h₂,h₄ unchanged and g taken through degree six from (6.1), all three determinant equations hold through total degree four. The second check is included so that the rational candidate is not incorrectly discarded because of a previous choice of free jet coefficients.

This candidate would reduce the remaining exact construction to finding h with D²h>0 and

\[
\det D^2(h+g_{\mathrm{rat}})=0,
\qquad
\det D^2(h-g_{\mathrm{rat}})=0.
\tag{6.4}
\]

These are still two nonlinear second-order equations for one function of three variables. Compatibility and analytic local existence have not been proved. No further formal-order search for this candidate was undertaken in this round.

## 7. Exact limitations and research value

The eighth-order result establishes that positivity, three nonzero interactions, and the tested spectral compatibility conditions are mutually consistent. A proof that a convex-entropy constant-spectrum system must retain a Riemann invariant would have to use a later or more global consequence than these conditions. In particular, it cannot be obtained simply by repeating the first entropy compatibility identity or the second derivative of the eigenvalue equations.

Three distinct tasks remain:

1. **Formal integrability.** Determine whether the nonlinear system (2.3), with this irreducible initial jet, admits extension to every order. The monomial rule (4.3) exhibits the compatibility equations that must be controlled; satisfying one finite collection does not control the later ones.
2. **Analytic realization.** Even an all-order formal solution is not automatically convergent. A suitable involutive normal form, Cartan–Kähler analysis, majorant estimate, or exact construction would be needed. Ordinary Cauchy–Kovalevskaya cannot be invoked without addressing the overdetermined compatibility.
3. **Dynamics.** Even an exact irreducible convex-entropy example would not by itself imply bounded-state gradient blow-up. One would still need a dynamical estimate or a fixed singular solution with the required compact-state property.

This is a reason to keep the irreducible convex-entropy question as a serious research direction, but not to claim that an exact counterexample or classification is close to completion. The present stopping point is an explicitly reproducible finite-order conclusion and one rational candidate, not a new regularity or singularity theorem.

## 8. Reproduction

Run once:

```bash
python3 scripts/verify_irreducible_entropy_frontier.py
```

The script checks all determinant coefficients of degrees zero through six, verifies that degree seven is actually nonzero for each of the three residuals, checks the base Hessians and third derivatives, checks b₁=b₂=b₃=1, verifies the compact polynomial forms, and checks the separate rational candidate and its sixth-order companion. All checks use exact rational arithmetic in SymPy. It does not assert convergence of a formal series or vanishing of the residual determinants.
