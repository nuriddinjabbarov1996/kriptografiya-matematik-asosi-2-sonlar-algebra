# 2-amaliy iş. 1-dastur: ehtimollar va sonlar nazariyasi
# SageMathCell: butun kodni bitta oynada bajaring (Evaluate)
from collections import Counter
set_random_seed(2026)               # natijani takrorlaş uçun

# 1. Tuğilgan kun paradoksi va xeş töqnaşuvi ehtimoli
def toqnashuv(k, n):                    # aniq formula
    p = 1
    for i in range(k):
        p *= (n - i) / n
    return 1 - p
print("P(23 kişi, 365 kun) =", toqnashuv(23, 365).n(digits=4))
for bit in [32, 64, 128, 256]:
    k50 = sqrt(2 * log(2) * 2^bit)      # P = 0.5 böladigan k
    print("%3d bitli xeş: P = 0.5 uçun k = 2^%.2f"
          % (bit, log(k50, 2).n()))

# 2. Binomial taqsimot: 100 bitda birlar soni
n = 100
p50 = binomial(n, 50) / 2^n
p60 = sum(binomial(n, k) for k in range(60, n + 1)) / 2^n
print("P(X = 50) =", p50.n(digits=4), "| P(X >= 60) =",
      p60.n(digits=4))

# 3. Tasodifiy bitlar ketma-ketligi va monobit testi
bitlar = [randint(0, 1) for _ in range(10000)]
s = sum(2*b - 1 for b in bitlar)        # +1/-1 yiğindisi
S_obs = abs(s) / sqrt(10000)        # S_obs < 2.576 bölsa ötdi
print("Birlar:", sum(bitlar), "| S_obs =", S_obs.n(digits=4))

# 4. Şennon entropiyasi va parol entropiyasi
def entropiya(matn):
    c, L = Counter(matn), len(matn)
    return -sum(v / L * log(v / L, 2) for v in c.values())
H = entropiya("kriptografiyaningmatematikasosi")
print("H(matn) =", H.n(digits=4), "bit/belgi")
print("8 belgili parol [A-Za-z0-9]:", log(62^8, 2).n(digits=4),
      "bit")

# 5. Böluvçilar, Eyler funksiyasi, elementning tartibi
print("360 ning böluvçilari soni:", len(divisors(360)),
      "| sigma(360) =", sigma(360), "| phi(360) =", euler_phi(360))
print("ord(2 mod 101) =", Mod(2, 101).multiplicative_order())

# 6. Kvadratik çegirmalar va Lejandr simvoli
p = 23
QR = sorted(set(x^2 % p for x in range(1, p)))
print("Z_23 dagi kvadratik çegirmalar:", QR)
print("(5/23) =", legendre_symbol(5, 23),
      "| (2/23) =", legendre_symbol(2, 23))
print("sqrt(10) mod 13 =", Mod(10, 13).sqrt(all=True))

# 7. Ferma testi, Karmaykl soni va Miller-Rabin testi
def miller_rabin(n, a):
    d, s = n - 1, 0
    while d % 2 == 0:
        d, s = d // 2, s + 1
    x = power_mod(a, d, n)
    if x in (1, n - 1):
        return True                     # "ehtimol tub"
    for _ in range(s - 1):
        x = x^2 % n
        if x == n - 1:
            return True
    return False                        # aniq murakkab
print("2^560 mod 561 =", power_mod(2, 560, 561),
      "| 561 =", factor(561))
print("Miller-Rabin(561, a=2):", miller_rabin(561, 2))

# 8. Uzluksiz kasr va munosib kasrlar
cf = continued_fraction(415/93)
print("415/93 =", cf, "| munosib kasrlar:",
      cf.convergents())
