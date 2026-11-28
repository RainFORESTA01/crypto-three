a=[2904,2469,1709,1072,2557,2678,3831,1312,2131,1505,2642,3049,1555,3421,3948,2178,1801,2368,2980,3476,3967,2375,3424,3519]
M=19168
n=24
C=16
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
#print(E)

Ered=E.LLL()
#print(Ered)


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
