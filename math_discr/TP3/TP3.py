import sys;

def reste2(a,b):
    sys.set_int_max_str_digits(100000)
    size = len(str(a))
    while(a>=b):
        p = 10**size
        while(a>=b*p):
            a-= b*p
        size-=1
    return a



def puissance(a,b,c):
    res=1
    for i in range(b):
        res = (res*a)%c
    return res

#print(puissance(7,15000000,83))


def puissance2(a,b,c):
    sys.set_int_max_str_digits(100000)
    sys.setrecursionlimit(10**1000)
    if b == 0:
        return 1
    if b % 2 == 0:
        p = puissance2(a,b//2,c)
        return (p*p)%c
    if b%2 == 1:
        p=puissance2(a,b//2,c)
        return (p*p*a)%c

print(puissance2(7,15000000,83))
print(puissance2(7,10**1000,83))