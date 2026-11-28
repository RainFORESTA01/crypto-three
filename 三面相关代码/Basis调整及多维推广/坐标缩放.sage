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