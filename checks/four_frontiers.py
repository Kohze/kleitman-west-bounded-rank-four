"""Small independent checks on whole diagrams and triangular stacks."""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import json

if not __debug__:
    raise SystemExit("Enable assertions")


def parts(total,cap,strict=0):
    if not total:
        yield ()
    for v in range(min(total,cap),0,-1):
        for row in parts(total-v,v-strict,strict):
            yield (v,)+row


def edge_gain(k,words):
    assert len(set(words))==len(words)
    assert all(x[-1]>k for x in words)
    lines=Counter(L for x in words for L in combinations(x,3))
    return (k-3)*sum(x[-2]<=k for x in words)+sum(t*(t-1)//2 for t in lines.values())


def graphs():
    checks=0
    for q in range(1,10):
        for row in parts(q,q):
            k=q+6
            words=[]
            score=volume=0
            for i,width in enumerate(row):
                for j in range(width):
                    x,z=1+i,k+1+j
                    words.extend((x,u,v,z) for u,v in combinations(range(x+1,z),2))
                    w=k-1+j-i
                    volume+=w*(w-1)//2
                    score+=2*(i+j)*w*(w-1)
            assert len(words)==volume
            assert 2*edge_gain(k,words)-4*(k-3)*volume==score
            checks+=1
    return checks


@lru_cache(None)
def layers(q):
    return tuple(tuple((i,i+t) for i,v in enumerate(row) for t in range(v))
                 for row in parts(q,q,1))


def ideals(q,last=None,j=0):
    if not q:
        yield ()
    for size in range(1,1+min(q,len(last) if last is not None else q)):
        for layer in layers(size):
            if last is not None and not set(layer).issubset(last):
                continue
            for ext in ideals(q-size,set(layer),j+1):
                yield tuple((i,a,j) for i,a in layer)+ext


def trial(T,B):
    blocks=set(T)
    assert len(T)==len(blocks)
    score=volume=0
    todo=set()
    g=10**9
    for i,a,j in T:
        assert i<=a and (i==0 or (i-1,a,j) in blocks)
        assert i==a or (i,a-1,j) in blocks
        assert j==0 or (i,a,j-1) in blocks
        score+=(2*i+3*a+3*j)*(B+j-a)
        volume+=B+j-a
        after={(i,a+1,j),(i,a,j+1)}
        if i<a:
            after.add((i+1,a,j))
        if not after&blocks:
            g=min(g,i+a+2*j)
        todo.update(after-blocks)
    c=max(i+2*a+j for i,a,j in todo if (not i or (i-1,a,j) in blocks)
          and (i==a or (i,a-1,j) in blocks) and (not j or (i,a,j-1) in blocks))
    return volume,score,c,g


def actual(T):
    k=len(T)+6
    B=k-2
    x=[(1+i,2+a,v,k+1+j) for i,a,j in T for v in range(3+a,k+1+j)]
    V,S,c,g=trial(T,B)
    assert len(x)==V and 2*edge_gain(k,x)-(3*B-3)*V==S
    return 1


def value(A,B,t):
    V,S,c,g=A
    return S-B*abs(t)+t*t+2*t*(c if t>=0 else g)


def minadv(A,lo,hi,B):
    a=B//2
    i,j=lo[0]-A[0],hi[0]-A[0]
    assert a+max(abs(i),abs(j))<B
    def gap(t):
        v=value(A,B,t)
        return value(lo,B,t-i)-v,value(hi,B,t-j)-v
    result=10**50
    breaks=sorted({-a,a,0,i,j})
    for left,right in zip(breaks,breaks[1:]):
        p,q=gap(left)
        r,s=gap(right)
        result=min(result,max(p,q),max(r,s))
        if (p-q)*(r-s)<0:
            t=left+(q-p)*(right-left)//((r-s)-(p-q))
            result=min(result,max(gap(t)),max(gap(t+1)))
    return result


def compare():
    table=[]
    for q in range(2,23):
        B=8*q*q+1
        L=trial(tuple((0,i,0) for i in range(q)),B)
        R=trial(tuple((0,0,j) for j in range(q)),B)
        count=off=tie=miss=examples=0
        below=10**50
        for T in ideals(q):
            count+=1
            if q<=9:
                examples+=actual(T)
            A=trial(T,B)
            g=minadv(A,L,R,B)
            if A==L or A==R:
                assert g==0
            else:
                below=min(below,g)
                tie+=int(g==0)
                miss+=int(g<0)
            if any(i for i,a,j in T):
                off+=1
        table.append(dict(q=q,B=B,ideals=count,offPlane=off,ties=tie,strictLoss=miss,
                          leastGain=below if count>2 else None,direct=examples))
    return table


if __name__=="__main__":
    report=dict(graphs=graphs(),table=compare())
    dest=Path(__file__).resolve().parents[1]/"evidence"/"four-frontiers-22.json"
    if dest.exists():
        assert json.loads(dest.read_bytes())==report
    else:
        dest.write_text(json.dumps(report,indent=2)+"\n",encoding="ascii")
    print(report["graphs"],sum(x["direct"] for x in report["table"]))
    print(sum(x["ideals"] for x in report["table"]),sum(x["offPlane"] for x in report["table"]))
    print(report["table"][-1])
