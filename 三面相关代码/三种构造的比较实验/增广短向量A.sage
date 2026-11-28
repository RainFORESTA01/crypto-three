a=[68,43,85,53,111]
M=121
n=5
C=4
R=Matrix(ZZ,n,n+1)
for i in range(n):
    R[i,i]=2
    R[i,n]=C*a[i]
print(R)

u=vector(ZZ,[1]*n+[C*M])
print(u)


S=Matrix(ZZ,R.rows()+[u])
print(S)

Sred=S.LLL(0.99)
print(Sred)


row = Sred[0]
print(row)

x = []
for i in range(n):
    x.append((1 - row[i]) // 2)
print(x)

total = 0
for i in range(n):
    total = total + a[i] * x[i]
print(total)
