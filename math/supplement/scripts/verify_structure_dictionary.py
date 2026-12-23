"""Exact checks for the constant-spectrum conservative structure dictionary.

This checks new algebraic identities and the main example's local diagnostic.
It does not replace the geometric/analytic proofs in literature_structure.md.
"""
import sympy as sp

li, lj, lk = sp.symbols('li lj lk')
coefficient = (li-lj)/(li-lk) + (li-lk)/(li-lj) - 2
assert sp.factor(coefficient-(lj-lk)**2/((li-lj)*(li-lk))) == 0

# At u_*=(1,0,0), the columns are the right eigenvectors dual to D psi.
speeds = [-1, 0, 1]
right = sp.Matrix([[1,-2,1],[-1,0,1],[0,1,0]])
left = right.inv()
A = right * sp.diag(*speeds) * left
assert A == sp.Matrix([[0,1,0],[1,0,2],[0,0,0]])

def hessian_frame_coefficients(j, k):
    out = []
    for lam in map(sp.Integer, speeds):
        p = sp.Matrix([-lam,-1])
        H = ((2*lam+1)*p*p.T/(1+lam*lam)**2
             -lam*sp.eye(2)/(1+lam*lam))
        scalar = -(speeds[j]-lam)*(speeds[k]-lam)
        scalar *= (right[:2,j].T*H*right[:2,k])[0]
        out.append(sp.factor(scalar))
    return sp.Matrix(out)

expected = {
    (0,1): sp.Matrix([0,0,-2]),
    (1,2): sp.Matrix([2,0,0]),
    (0,2): sp.Matrix([0,-1,0]),
    (0,0): sp.Matrix([0,-1,4]),
    (1,1): sp.Matrix([-1,0,-1]),
    (2,2): sp.Matrix([-4,-1,0]),
}
for pair, value in expected.items():
    actual = hessian_frame_coefficients(*pair)
    assert actual == value, (pair,actual,value)
    print(f'PASS B(r_{speeds[pair[0]]},r_{speeds[pair[1]]}): frame coefficients {list(actual)}')

for i,j,k,wanted in [(0,1,2,1),(1,2,0,-1),(0,2,1,-2)]:
    b = hessian_frame_coefficients(i,j)[k]
    bracket = sp.Rational(speeds[i]-speeds[j],
                         (speeds[k]-speeds[i])*(speeds[k]-speeds[j]))*b
    assert bracket == wanted
print('PASS: all three Frobenius obstructions are nonzero: 1, -1, -2.')
print('PASS: coefficient in the projected-wave source identity.')

# Verify the full source formula for arbitrary slopes at this non-rich state.
amplitudes = sp.symbols('a_minus a_zero a_plus')
qparts = [amplitudes[i]*right[:,i] for i in range(3)]
q = sum(qparts, sp.zeros(3,1))
projectors = [(A*A-A)/2, sp.eye(3)-A*A, (A*A+A)/2]

def B(v,w):
    vc, wc = left*v, left*w
    out = sp.zeros(3,1)
    for j in range(3):
        for k in range(3):
            out += vc[j]*wc[k]*right*hessian_frame_coefficients(j,k)
    return sp.simplify(out)

def DB_matrix(h):
    return sp.Matrix.hstack(*(B(h,sp.eye(3)[:,j]) for j in range(3)))

for i in range(3):
    h = (speeds[i]*sp.eye(3)-A)*q
    bh = DB_matrix(h)
    dP = [(A*bh+bh*A-bh)/2, -(A*bh+bh*A), (A*bh+bh*A+bh)/2][i]
    direct = dP*q-projectors[i]*B(q,q)
    formula = sp.zeros(3,1)
    for j in range(3):
        for k in range(j+1,3):
            if i not in (j,k):
                factor = sp.Rational((speeds[j]-speeds[k])**2,
                    (speeds[i]-speeds[j])*(speeds[i]-speeds[k]))
                formula += factor*projectors[i]*B(qparts[j],qparts[k])
    for j in range(3):
        for k in range(3):
            if j != i and k not in (i,j):
                factor=sp.Rational(speeds[i]-speeds[j],speeds[i]-speeds[k])
                formula += factor*projectors[k]*B(qparts[i],qparts[j])
    assert all(sp.expand(v)==0 for v in direct-formula), i
print('PASS: full three-family wave source formula for arbitrary center slopes.')
