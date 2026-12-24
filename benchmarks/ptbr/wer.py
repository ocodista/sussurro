import sys,re,unicodedata
def norm(s):
    s=s.lower(); s=re.sub(r"[^\w\s]"," ",s); return s.split()
def wer(r,h):
    r,h=norm(r),norm(h); d=list(range(len(h)+1))
    for i in range(1,len(r)+1):
        p=d[:]; d[0]=i
        for j in range(1,len(h)+1):
            d[j]=min(p[j]+1,d[j-1]+1,p[j-1]+(r[i-1]!=h[j-1]))
    return d[-1]/len(r)
print("%.3f"%wer(sys.argv[1],sys.argv[2]))
