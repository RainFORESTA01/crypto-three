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
print("\n")

u = vector(ZZ, [1] * n + [C * t[j] for j in range(d)])
print(u)
print("\n")

h = 1

Erows = []
for i in range(n):
    Erows.append(list(RA[i]) + [0])
Erows.append(list(u) + [h])

E = Matrix(ZZ, Erows)
print(E)
print("\n")

Ered = E.LLL()
print(Ered)



for row in Ered:
    if abs(row[n + d]) != h:
        continue
    if any(row[n + j] != 0 for j in range(d)):
        continue
    if all(v in [1, -1] for v in row[:n]):
        for sign in [1, -1]:
            x = []
            for i in range(n):
                x.append((1 - sign*row[i]) // 2)
            ok = True
            for j in range(d):
                s = sum(A[j, i] * x[i] for i in range(n))
                if s != t[j]:
                    ok = False
            if ok:
                print("候选行:", row)
                print("x =", x)
                for j in range(d):
                    print("等式", j + 1, ": 左边", s, "右边", t[j])
