import math

# Penser à extraire tous les multiples de 2
def isprime(n):
    if(n<2):
        print("Apprend ton cours")
        return True
    if(n%2==0):
        return False
    k=2
    isPrime = True
    while ((k*k <= n) and isPrime):
        if(n%k==0):
            isPrime = False
        k+=2
    return isPrime

def isprime2(a):
    if (a < 2):
        print("Apprend ton cours")
        return True
    if (a % 2 == 0):
        return False
    k = 2
    isPrime = True
    sqrtA = math.sqrt(a)
    while ((k <= sqrtA) and isPrime):
        if(a%k==0):
            isPrime = False
        k+=1
    return isPrime

#print(isprime2(12))
#print(isprime2(7))
#print(isprime2(100))
#print(isprime2(21))
#print(isprime2(9))

#print(isprime(1697975441))
#print(isprime2(1697975441))

#print(isprime(5670079397483))
#print(isprime2(5670079397483))

def ithPrime(n):
    primeNumbers = []
    if(n == 1):
        return 2
    testedNumber = 3
    while (len(primeNumbers) < n):
        testedNumber += 1
        if(isprime(testedNumber)):
            primeNumbers.append(testedNumber)
    return testedNumber

#print(ithPrime(1))
#print(ithPrime(2))
#print(ithPrime(3))

def decompose(n):
    if(n < 2):
        print("Apprend ton cours")
    primeFactors = []
    d = 2
    while (n % 2 == 0):
        primeFactors.append(2)
        n //= 2
    if(n == 1):
        return primeFactors
    d+=1
    while (d <= math.sqrt(n)):
        while(n % d == 0):
            primeFactors.append(d)
            n //= d
        d+=2
    if(n>1):
        primeFactors.append(n)
    #while(d*d <= n):
    #    if n%d == 0:
    #        tab.append(d)
    #        n//=d
    #    else
    #        d+=2
    #tab.append(n)
    return primeFactors

print(decompose(100))
print(decompose(32))
print(decompose(5670079397483))
print(decompose(985427044114603))

#for n in range(1000000000000, 1000000000000+100):
#    print(decompose(n))


for n in range(1000000000000000, 1000000000000000+100):
    print(decompose(n))