a=[68,43,85,53,111]
M=121
n=5
C=4
R=Matrix(ZZ,n,n+1)
for i in range(n):
    R[i,i]=2
    R[i,n]=C*a[i]
#print(R)

u=vector(ZZ,[1]*n+[C*M])
#print(u)

h=8

Erows=[]
for i in range(n):
    Erows.append(list(R[i])+[0])
Erows.append(list(u)+[h])

E=Matrix(ZZ,Erows)
print(E)

Ered=E.LLL()
print(Ered)


for row in Ered:
    if abs(row[n + 1]) != h:
        continue
    if row[n] != 0:
        continue
    if all(v in [1, -1] for v in row[:n]):
        for sign in [1, -1]:
            x = []
            for i in range(n):
                x.append((1 - sign*row[i]) // 2)
            total = sum(a[i]*x[i] for i in range(n))
            if total == M:
                print("候选行:", row)
                print("x =", x)
                print("total =", total)
