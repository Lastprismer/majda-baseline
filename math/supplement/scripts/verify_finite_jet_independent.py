#!/usr/bin/env python3
"""Independent audit of the published finite jet; no solver or higher-order search.

Uses compact homogeneous formulas and a sparse, truncated six-permutation
determinant, independent of the source script's expanded SymPy determinant.
"""
from itertools import permutations, product
from pathlib import Path
import sympy as s

x,y,z=s.symbols('x y z', real=True)
p=(x,y,z); R=s.Rational
S=x*x+z*z; P=x*x*z*z; Y=y*y; D=x*x-z*z
h=(S+Y)/2-S*Y/4+P/2
h+=R(3,16)*S*(Y*Y-2*S*Y+4*P)
h+=x*y*z*D*(R(9,5)*S+R(3,4)*Y)
h+=(R(79,80)*Y*S**3-R(7,40)*P*S**2+R(9,8)*Y**2*S**2
    -R(411,40)*P*Y*S-R(5,32)*Y**3*S+R(13,5)*P**2-R(9,4)*P*Y**2)
g=-D/2+x*y*z+D*Y/2+x*y*z*(S/2-Y)
g+=D*(S*Y-Y*Y-P)/2
g+=x*y*z*(Y**2-2*S*Y-R(31,20)*S**2+R(28,5)*P)
g+=D*(-R(37,40)*Y*S**2+R(44,5)*P*Y+R(3,10)*P*S
       -R(3,2)*Y**2*S+Y**3/2)

# Check that the independently entered compact formulas equal the explicit data.
source=Path(__file__).with_name('verify_irreducible_entropy_frontier.py').read_text()
definitions=source.split('\nH, G =')[0]
env={}
exec(compile(definitions,'finite_jet_data_only','exec'),env)
assert s.expand(h-env['h'])==0 and s.expand(g-env['g'])==0

H=s.hessian(h,p); G=s.hessian(g,p); origin={q:0 for q in p}
assert H.subs(origin)==s.eye(3)
assert G.subs(origin)==s.diag(-1,0,1)
assert all(s.diff(h,*ijk).subs(origin)==0 for ijk in product(p,repeat=3))
assert s.Poly(g,*p).homogeneous_order() is None  # g has several homogeneous parts
g3=sum(co*x**a*y**b*z**c for (a,b,c),co in s.Poly(g,*p).terms() if a+b+c==3)
assert s.expand(g3-x*y*z)==0

def mul(a,b,cutoff=7):
    out={}
    for aa,ca in a.items():
        for ab,cb in b.items():
            alpha=tuple(ai+bi for ai,bi in zip(aa,ab))
            if sum(alpha)<=cutoff:
                out[alpha]=out.get(alpha,0)+ca*cb
    return {alpha:co for alpha,co in out.items() if co}

def sparse_det_jet(M):
    entries=[[dict(s.Poly(M[i,j],*p).terms()) for j in range(3)] for i in range(3)]
    out={}
    for perm in permutations(range(3)):
        inv=sum(perm[i]>perm[j] for i in range(3) for j in range(i+1,3))
        term={(0,0,0):(-1)**inv}
        for i in range(3):
            term=mul(term,entries[i][perm[i]])
        for alpha,co in term.items():
            out[alpha]=out.get(alpha,0)+co
    return {alpha:s.factor(co) for alpha,co in out.items() if co}

print('PASS: independent compact formulas match expanded source data.')
print('PASS: H(0)=I, G(0)=diag(-1,0,1), h_3=0, g_3=xyz.')
for lam in (-1,0,1):
    jet=sparse_det_jet(G-lam*H)
    assert jet and all(sum(alpha)==7 for alpha in jet)
    leading=sum(co*x**alpha[0]*y**alpha[1]*z**alpha[2] for alpha,co in jet.items())
    print(f'lambda={lam}: all degrees <=6 vanish; degree-7 residual = {s.factor(leading)}')

# At u=grad h(p), H(0)=I and D^3h(0)=0 give D^2F_i(0)[e_j,e_k]=g_ijk(0).
lams=(-1,0,1)
for i in range(3):
    j,k=[j for j in range(3) if j!=i]
    assert s.diff(g,p[i],p[j],p[k]).subs(origin)==1
cyclic=[]
for i,j,k in ((0,1,2),(1,2,0),(2,0,1)):
    cyclic.append(R(lams[i]-lams[j],(lams[k]-lams[i])*(lams[k]-lams[j])))
assert cyclic==[-R(1,2),-R(1,2),-2]
print(f'PASS: b_i(0)=1; cyclic transverse brackets = {cyclic}.')
print('PASS: finite-jet compatibility only; nonzero degree-7 residuals rule out exact constant spectrum for these polynomials.')
