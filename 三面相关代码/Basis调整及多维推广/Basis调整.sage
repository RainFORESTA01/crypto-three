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
