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


Bred=R.LLL(delta=0.99)
print(Bred)


from sage.modules.free_module_integer import IntegerLattice

L=IntegerLattice(Bred)
p = L.closest_vector(u)
print("p=",p)
w=p-u
print(w)


x=[]
for i in range(n):
    x.append((w[i]+1)//2)
print("x=",x)

total=0
for i in range(n):
    total=total+a[i]*x[i]
print("total=",total)

