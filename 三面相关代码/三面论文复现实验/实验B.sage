a=[68,43,85,53,111]
M=121
r=15
c=1111

s=[]
p=[]
for v in a:
    s.append(v % r)
    p.append(v // r)
m=M%r
p0=M//r

for k in range(6):

    B=Matrix(ZZ,6,8)
    for i in range(5):
        B[i,i]=2
        B[i,5]=c*s[i]
        B[i,6]=c*p[i]
    for i in range(5):
        B[5,i]=1
        B[5,5]=c*(k*r+m)
        B[5,6]=c*(p0-k)
        B[5,7]=1


    Bred=B.LLL()
    print(Bred)
    z=Bred[0]
    x=[]
    for i in range(5):
        x.append((1-z[7]*z[i])//2)

    total=0
    for i in range(5):
        total=total+a[i]*x[i]
    
    if total==M:
        print("k= ",k,"x= ",x,"total= ",total)
        break
