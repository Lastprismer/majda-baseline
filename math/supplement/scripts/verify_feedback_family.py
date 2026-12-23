"""Exact audit of the whole definite Example 6.17 Hessian-pencil family.

This checks identities; the continuation proof is in feedback_frontier.md.
"""
import sympy as sp

x, y, z = sp.symbols("x y z", positive=True)
a, b = sp.symbols("a b", positive=True)
s = sp.symbols("s", real=True, nonzero=True)
v, X, Y = sp.symbols("v X Y", real=True)

h = ((a+b)*x*(sp.log(x)-1) + (a+b)*y*(sp.log(y)-1)
     - a*x*sp.log(z) - b*y*sp.log(z))
g = s*(x-y)*sp.log(z)
R = sp.Matrix([[0, x, 1], [y, 0, 1], [z, z, 0]])
Hh, Hg = sp.hessian(h, (x,y,z)), sp.hessian(g, (x,y,z))
assert sp.simplify(R.T*Hh*R-sp.diag(a*(x+y),b*(x+y),(a+b)*(x+y)/(x*y))) == sp.zeros(3)
assert sp.simplify(R.T*Hg*R-sp.diag(-s*(x+y),s*(x+y),0)) == sp.zeros(3)

u = sp.Matrix([b*sp.log(X)-a*sp.log(Y)+a*v,
               -b*sp.log(X)+a*sp.log(Y)+b*v,
               -sp.exp(v)*(a/Y+b/X)])
F = sp.Matrix([s*(sp.log(X)+sp.log(Y)-v),
               -s*(sp.log(X)+sp.log(Y)-v),
               s*sp.exp(v)*(1/Y-1/X)])
J = u.jacobian((v,X,Y))
harm = X*Y/(X+Y)
mu, nu = s/b, -s/a
M = sp.Matrix([[0,0,0],[-mu*harm,mu,0],[-nu*harm,0,nu]])
assert sp.simplify(J*M-F.jacobian((v,X,Y))) == sp.zeros(3)

assert sp.simplify(sp.Matrix([[0,b,a]])*M-sp.Matrix([[0,s,-s]])) == sp.zeros(1,3)
assert sp.simplify((sp.Matrix([x,y,z]).dot(sp.Matrix([sp.diff(h,q) for q in (x,y,z)]))-h)
                   -(b*x+a*y)) == 0
assert sp.simplify(sp.Matrix([x,y,z]).dot(sp.Matrix([sp.diff(g,q) for q in (x,y,z)]))-g
                   -s*(x-y)) == 0
print("Verified: definite beta family, constant generalized spectrum, exact semilinear conjugacy, entropy pair.")
