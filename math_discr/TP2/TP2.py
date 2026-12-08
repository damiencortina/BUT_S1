import sys
from math import *

# === Question 1 === #
def dernierChiffre(n):
    if(n<0):
        return abs(n)%10
    return n%10

#print(dernierChiffre(1))
#print(dernierChiffre(-4))
#print(dernierChiffre(-12))
#print(dernierChiffre(-128482819))
#print(dernierChiffre(1232421))

# === Question 2 === #
def deuxDerniersChiffres(n):
    mod = 100
    if(n<0):
        return abs(n)%mod
    return n%mod

#print(deuxDerniersChiffres(1))
#print(deuxDerniersChiffres(12))
#print(deuxDerniersChiffres(134223))
#print(deuxDerniersChiffres(-23231))
#print(deuxDerniersChiffres(-1))

# === Question 3 === #
def derniersChiffres(n, nbre):
    if(nbre<1):
        return
    mod = 10**nbre
    if(n<0):
        return abs(n)%mod
    return n%mod

#print(derniersChiffres(1,3))
#print(derniersChiffres(12,3))
#print(derniersChiffres(134223,3))
#print(derniersChiffres(-23231,3))
#print(derniersChiffres(-1,3))
#print(derniersChiffres(2**3542,1000))

# === Question 4 === #
def nombreChiffres(n):
    nbre = 0
    n=abs(n)
    if n == 0:
        return 1
    while(n>0):
        n//=10
        nbre+=1
    return nbre

#print(nombreChiffres(12))
#print(nombreChiffres(1263847284742))
#print(nombreChiffres(7**12423))

# === Question 5 === #
def premierChiffre(n):
    n = abs(n)
    while(n>=10):
        n//=10
    return n

#print(premierChiffre(4312342))
#print(premierChiffre(-4312342))
#print(premierChiffre(1))
#print(premierChiffre(-1))
#print(premierChiffre(0))

# === Question 6 === #
def premiersChiffres(n,nbre):
    if(nbre < 1):
        return
    n = abs(n)
    while(n>=10**nbre):
        n//=10
    return n

#print(premiersChiffres(4312342,3))
#print(premiersChiffres(-4312342,4))
#print(premiersChiffres(1,3))
#print(premiersChiffres(-1,1))
#print(premiersChiffres(0,2))


# === Question 7 === #
def chiffres(n,debut,fin):
    if(fin<debut):
        return
    if(fin>nombreChiffres(n)):
        fin = nombreChiffres(n)-1
        print(debut)
        print(fin)
    n = premiersChiffres(n, fin)
    n = derniersChiffres(n, fin-debut+1)
    return n

#print(chiffres(4312342,2,4))
#print(chiffres(4312342,2,12))
#print(chiffres(456345234, 3, 6))
#print(chiffres(456345234, 7, 28))
#print(chiffres(456345234, 7, 9))


# === Partie 2 === #

# === Question 1 === #

def quotient(a,b):
    a, b = abs(a), abs(b)
    if b == 0:
        print("error : div by 0")
        return
    q = 0
    while(a>=b):
        a -= b
        q+=1
    return q

#print(quotient(11,5))
#print(quotient(38,3))
#print(quotient(1,3))

def rest(a,b):
    a, b = abs(a), abs(b)
    if b == 0:
        print("error : div by 0")
        return
    while(a>=b):
        a -= b
    return a

#print(rest(11,5))
#print(rest(38,3))
#print(rest(1,3))

def div(a,b):
    a, b = abs(a), abs(b)
    if b == 0:
        print("error : div by 0")
        return
    q = 0
    while(a>=b):
        a -= b
        q+=1
    return q, a

#print(div(11,5))
#print(div(38,3))
#print(div(35,7))
#print(div(1,3))
#print(div(53,0))

#print(7**10000000%83) # lag > 1s

#print(rest(7**12,83)) # lag > 1s

# ---> Notre algo est TROP naïf

def quotient2(a,b):
    sys.set_int_max_str_digits(100000)
    size = len(str(a))
    q=0
    while(a>=b):
        p = 10**size
        while(a>=b*p):
            a-= b*p
            q+=p
        size-=1
    return q

#print(quotient2(15,3))
#print(quotient2(7**12,83))
#print(7**12//83)

def reste2(a,b):
    sys.set_int_max_str_digits(100000)
    size = len(str(a))
    while(a>=b):
        p = 10**size
        while(a>=b*p):
            a-= b*p
        size-=1
    return a

# print(reste2(7**10000, 83))

# L'algorythme est bien plus efficace

# Toute expression mathématique en informatique peut être exprimé en opérations plus simples, on peut ainsi redescendre jusqu'aux portes logiques

# BONUS : demander à une IA comment ça se fait qu'on n'est pas encore au niveau de la fonction pyhton de base (optimisation au niveau du binaire ?)



def div2(a,b):
    a, b = abs(a), abs(b)
    sys.set_int_max_str_digits(100000)
    size = len(str(a))
    q=0
    while(a>=b):
        p = 10**size
        while(a>=b*p):
            a-= b*p
            q+=p
        size-=1
    return q, a

#print(div2(7**10000, 83))
#print(div2(15,4))
#print(div2(15,5))
#print(div2(1,3))


def reste3(a,b):
    sys.set_int_max_str_digits(100000)
    size = len(str(a))
    p = 10**size
    while(a>=b):
        bp = b*p
        while(a>=bp):
            a-= bp
        size-=1
        p//=10
    return a

#print(reste2(7**100000, 83))
#print(reste3(7**100000, 83))

# Plus performant que la version précédente (on peut multiplier l'exposant de a par 10)


def quotientneg(a,b):
    q,r=div2(a,b)
    if(r==0):
        if(a>=0 and b>0):
            return q
        if(a<0 and b<0):
            return q
        if(a>=0 and b<0):
            return -q
        if(a<0 and b<0):
            return -q
    else:
        if(a>=0 and b>0):
            return q
        if(a<0 and b<0):
            return -q-1
        if(a>=0 and b<0):
            return -q
        if(a<0 and b<0):
            return q+1


def restneg(a,b):
    q,r=div2(a,b)
    if(r!=0):
        if(a>=0 and b>0):
            return r
        if(a<0 and b<0):
            return b-r
        if(a>=0 and b<0):
            return r
        if(a<0 and b<0):
            return -b-r
    else:
        return 0

def divneg(a,b):
    q,r=div2(a,b)
    if(r==0):
        if(a>=0 and b>0):
            return q,r
        if(a<0 and b<0):
            return q, b-r
        if(a>=0 and b<0):
            return -q, r
        if(a<0 and b>0):
            return -q, -b-r
    else:
        if(a>=0 and b>0):
            return q,r
        if(a<0 and b<0):
            return -q-1,r
        if(a>=0 and b<0):
            return -q,r
        if(a<0 and b>0):
            return q+1,r


print(divneg(59,7))
print(divneg(-59,7))
print(divneg(59,-7))
print(divneg(-59,-7))
print(divneg(56,7))
print(divneg(-56,7))
print(divneg(56,-7))
print(divneg(-56,-7))