a=[2904,2469,1709,1072,2557,2678,3831,1312,2131,1505,2642,3049,1555,3421,3948,2178,1801,2368,2980,3476,3967,2375,3424,3519]
M=19168
n=24
C=4
R=Matrix(ZZ,n,n+1)
for i in range(n):
    R[i,i]=2
    R[i,n]=C*a[i]
#print(R)

u=vector(ZZ,[1]*n+[C*M])
#print(u)


Bred=R.LLL(delta=0.90)
#print(Bred)


from sage.modules.free_module_integer import IntegerLattice

L=IntegerLattice(Bred)
p=L.approximate_closest_vector(u,algorithm="nearest_plane")
#print(p)
w=p-u
#print(w)


x=[]
for i in range(n):
    x.append((w[i]+1)//2)
print("x=")
print(x)

total=0
for i in range(n):
    total=total+a[i]*x[i]
print(total)

print(len(a))
print(len(x))
print(total,M)