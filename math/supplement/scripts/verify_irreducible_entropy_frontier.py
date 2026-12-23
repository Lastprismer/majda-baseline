#!/usr/bin/env python3
"""Independent exact verification of an eighth-order positive Hessian-pencil jet.

This is a finite-jet calculation, NOT a construction with exactly constant spectrum.
Run: python3 scripts/verify_irreducible_entropy_frontier.py
"""
import sympy as s

x, y, z = s.symbols('x y z', real=True)
p = (x, y, z)
R = s.Rational

# Every coefficient below is explicitly specified; no solver or jet search is used.
h2 = (x**2+y**2+z**2)/2
h3 = 0
h4 = -x**2*y**2/4+x**2*z**2/2-y**2*z**2/4
h5 = 0
h6 = (-R(3,8)*x**4*y**2+R(3,4)*x**4*z**2+R(3,16)*x**2*y**4
      -R(3,4)*x**2*y**2*z**2+R(3,4)*x**2*z**4+R(3,16)*y**4*z**2
      -R(3,8)*y**2*z**4)
h7 = (R(9,5)*x**5*y*z+R(3,4)*x**3*y**3*z
      -R(3,4)*x*y**3*z**3-R(9,5)*x*y*z**5)
h8 = (R(79,80)*x**6*y**2-R(7,40)*x**6*z**2+R(9,8)*x**4*y**4
      -R(117,16)*x**4*y**2*z**2+R(9,4)*x**4*z**4-R(5,32)*x**2*y**6
      -R(117,16)*x**2*y**2*z**4-R(7,40)*x**2*z**6-R(5,32)*y**6*z**2
      +R(9,8)*y**4*z**4+R(79,80)*y**2*z**6)
g2 = (-x**2+z**2)/2
g3 = x*y*z
g4 = x**2*y**2/2-y**2*z**2/2
g5 = x**3*y*z/2-x*y**3*z+x*y*z**3/2
g6 = (x**4*y**2-x**4*z**2-x**2*y**4+x**2*z**4+y**4*z**2-y**2*z**4)/2
g7 = (-R(31,20)*x**5*y*z-2*x**3*y**3*z+R(5,2)*x**3*y*z**3
      +x*y**5*z-2*x*y**3*z**3-R(31,20)*x*y*z**5)
g8 = (-R(37,40)*x**6*y**2+R(3,10)*x**6*z**2-R(3,2)*x**4*y**4
      +R(63,8)*x**4*y**2*z**2+x**2*y**6/2-R(63,8)*x**2*y**2*z**4
      -R(3,10)*x**2*z**6-y**6*z**2/2+R(3,2)*y**4*z**4+R(37,40)*y**2*z**6)
h = sum([h2,h3,h4,h5,h6,h7,h8])
g = sum([g2,g3,g4,g5,g6,g7,g8])
H, G = s.hessian(h,p), s.hessian(g,p)
o = {x:0,y:0,z:0}
assert H.subs(o)==s.eye(3)
assert G.subs(o)==s.diag(-1,0,1)
assert all(s.diff(h,*ijk).subs(o)==0 for ijk in __import__('itertools').product(p,repeat=3))
assert s.diff(g,x,y,z).subs(o)==1
print('PASS: H(0)=I, G(0)=diag(-1,0,1), D3h(0)=0, and D123g(0)=1.')

lams=(-1,0,1)
for lam in lams:
    residual=s.Poly(s.expand((G-lam*H).det()),*p)
    low=[(alpha,co) for alpha,co in residual.terms() if sum(alpha)<=6]
    assert not low,(lam,low)
    mindeg=min(sum(alpha) for alpha,co in residual.terms())
    assert mindeg==7
    print(f'PASS: det(G-({lam})H) has least nonzero total degree 7.')

# The corresponding conservative local construction has all three b_i = 1 at 0.
for i,lam in enumerate(lams):
    j,k=[a for a in range(3) if a!=i]
    bi=s.diff(g,p[i],p[j],p[k]).subs(o)-lam*s.diff(h,p[i],p[j],p[k]).subs(o)
    assert bi==1
print('PASS: b_1=b_2=b_3=1 at the base point; all three transverse bracket coefficients are nonzero.')

# Check the compact factorizations printed in the report.
S=x*x+z*z; P=x*x*z*z; Y=y*y; D=x*x-z*z
assert s.expand(h6-R(3,16)*S*(Y**2-2*S*Y+4*P))==0
assert s.expand(h7-x*y*z*D*(R(9,5)*S+R(3,4)*Y))==0
assert s.expand(g7-x*y*z*(Y**2-2*S*Y-R(31,20)*S**2+R(28,5)*P))==0
assert s.expand(h8-(R(79,80)*Y*S**3-R(7,40)*P*S**2+R(9,8)*Y**2*S**2
                    -R(411,40)*P*Y*S-R(5,32)*Y**3*S+R(13,5)*P**2-R(9,4)*P*Y**2))==0
assert s.expand(g8-D*(-R(37,40)*Y*S**2+R(44,5)*P*Y+R(3,10)*P*S
                      -R(3,2)*Y**2*S+Y**3/2))==0
print('PASS: compact homogeneous-polynomial formulas.')

# A separate rational rank-two candidate proposed during the exploration.
gclosed=(-x*x+2*x*y*z+z*z)/(2*(1+y*y))
Gclosed=s.hessian(gclosed,p)
assert s.factor(Gclosed.det())==0
assert s.factor(Gclosed.extract([0,2],[0,2]).det()+1/(1+y*y))==0
kernel=s.Matrix([(z+x*y)/(1+y*y),1,(-x+y*z)/(1+y*y)])
assert all(s.factor(entry)==0 for entry in Gclosed*kernel)
# Its first six degrees are compatible with the following alternate h jet.
gc6=(-x*x+z*z)/2+x*y*z+(x*x*y*y-y*y*z*z)/2-x*y**3*z+(y**4*z*z-x*x*y**4)/2
hc6=(h2+h4+(x**3*y*z-x*y*z**3)/2+x**4*y**2/8+x**4*z**2/4
     +R(3,16)*x**2*y**4-R(9,4)*x**2*y**2*z**2+x**2*z**4/4
     +R(3,16)*y**4*z**2+y**2*z**4/8)
for lam in lams:
    residual=s.Poly(s.expand((s.hessian(gc6,p)-lam*s.hessian(hc6,p)).det()),*p)
    assert all(sum(alpha)>=5 for alpha,co in residual.terms())
print('PASS: rational g has globally rank-two Hessian, an exact kernel vector, and an alternate h companion through degree six.')
print('All finite-jet checks passed. No exact constant-spectrum solution or convergent formal series is claimed.')
