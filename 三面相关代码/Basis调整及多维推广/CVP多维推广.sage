A = matrix(ZZ, [[68, 43, 85, 53, 111],
                [1, 2, 3, 4, 5]])
t = vector(ZZ, [121, 5])
n = 5
d = 2
C = 4

RA = Matrix(ZZ, n, n + d)
for i in range(n):
    RA[i, i] = 2
    for j in range(d):
        RA[i, n + j] = C * A[j, i]
print(RA)

u = vector(ZZ, [1] * n + [C * t[j] for j in range(d)])
print(u)


from sage.modules.free_module_integer import IntegerLattice

Bred = RA.LLL()
L = IntegerLattice(Bred)
p = L.approximate_closest_vector(u, algorithm="nearest_plane")
w = p - u

x = []
for i in range(n):
    x.append((w[i] + 1) // 2)
print("x =", x)

for j in range(d):
    s = sum(A[j, i] * x[i] for i in range(n))
    print("等式", j + 1, ": 左边", s, "右边", t[j])
