from mpmath import mp, mpf, mpc, sqrt, pi, log, exp, euler, zeta, diff, kleinj
mp.dps=80
def kron(a,d):
    # Kronecker symbol (-d/a) for prime d = 3 mod 4: equals Legendre (a/d)
    a%=d
    if a==0: return 0
    return 1 if pow(a,(d-1)//2,d)==1 else -1
def L(s,d): return d**(-s)*sum(kron(a,d)*zeta(s,mpf(a)/d) for a in range(1,d))
def eta(tau):
    q=exp(2j*pi*tau)
    prod=mpc(1)
    for n in range(1,400):
        prod*=1-q**n
    return exp(2j*pi*tau/24)*prod
for d in [3,7,11,19,43,67,163]:
    tau=(1+sqrt(-d))/2
    tau=mpc(mpf(1)/2, sqrt(d)/2)
    Delta=(2*pi)**12*eta(tau)**24
    covol=tau.imag
    x_arch=-log(pi)+log(covol*abs(Delta)**(mpf(1)/6))
    h=mpf(10)**-25; Lp=(L(1+h,d)-L(1-h,d))/(2*h); L1=(L(1+h,d)+L(1-h,d))/2; LL=Lp/L1
    rhs=euler+log(2*pi/sqrt(d))-LL
    print(d, mp.nstr(x_arch,20), mp.nstr(rhs,20), mp.nstr(x_arch-rhs,8))
