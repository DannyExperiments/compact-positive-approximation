from fractions import Fraction as Q
from random import Random

def extend(block,length):
    a,b,*tail=block
    return tuple(block)+((a+b)/2,)*(length-len(block))
sizes=range(1,19)
starts={n:sum(k+2 for k in range(1,n)) for n in sizes}
total=sum(n+2 for n in sizes)
r=Random(3643)
rtests=0
extests=0
for _ in range(40):
    z=tuple(Q(r.randrange(-12,13),r.randrange(1,9)) for _ in range(24))
    for n in sizes:
        X=[Q(0)]*total
        i=starts[n]
        X[i:i+n+2]=[2**n*v for v in z[:n+2]]
        image=[Q(0)]*len(z)
        for m in sizes:
            j=starts[m]
            v=extend(X[j:j+m+2],len(z))
            assert (any(v)) == (m==n and any(z[:n+2]))
            extests+=1
            for i,u in enumerate(v):
                image[i]+=u*Q(1,2**m)
        assert tuple(image)==extend(z[:n+2],len(z))
        rtests+=1
print(f'{rtests} finite composite checks, {extests} block checks passed')
