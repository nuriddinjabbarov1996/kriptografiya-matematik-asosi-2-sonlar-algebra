# Topşiriqni bajariş namunasi: N = 0 varianti (2-amaliy iş)
# Talaba öz işida N örniga jurnaldagi tartib raqamini yozadi
N = 0
set_random_seed(N)                      # tajribani takrorlaş uçun

# 1-topşiriq. Tuğilgan kun paradoksi
k = 20 + N
def toqnashuv(k, n):                    # aniq formula
    p = 1
    for i in range(k):
        p *= (n - i) / n
    return 1 - p
aniq = toqnashuv(k, 365)
taqribiy = 1 - exp(-k*(k - 1) / (2*365))
T = 10000                               # tajribadagi guruhlar soni
bor = 0
for _ in range(T):
    kunlar = [randint(1, 365) for _ in range(k)]
    if len(set(kunlar)) < k:            # kamida bitta takror bor
        bor += 1
print("1) k =", k, "| juftliklar soni =", binomial(k, 2))
print("   aniq:", aniq.n(digits=4), "| taqribiy:",
      taqribiy.n(digits=4), "| tajriba:", (bor/T).n(digits=4))

# 2-topşiriq. Kvadratik çegirmalar
p = nth_prime(25 + N)
QR = sorted(set(x^2 % p for x in range(1, p)))
a = 5 + N                 # birinçi çegirma (töliq kvadrat emas)
while legendre_symbol(a, p) != 1 or is_square(a):
    a += 1
print("2) p =", p, "| çegirmalar soni =", len(QR),
      "= (p - 1)/2:", len(QR) == (p - 1)/2)
print("   a =", a, "| a^((p-1)/2) mod p =",
      power_mod(a, (p - 1)//2, p),
      "| ildizlar:", Mod(a, p).sqrt(all=True))

# 3-topşiriq. Z_q^* guruhi va örin almaştiriş şifri
q = nth_prime(15 + N)
tartib = {x: Mod(x, q).multiplicative_order() for x in range(1, q)}
gen = [x for x in tartib if tartib[x] == q - 1]
print("3) q =", q, "| tartiblar:", sorted(set(tartib.values())))
print("   Lagranj teoremasi:",
      all((q - 1) % d == 0 for d in tartib.values()),
      "| hosil qiluvçilar soni:", len(gen), "| eng kiçigi:", gen[0])
S6 = SymmetricGroup(6)
kalit = S6([(1, 4, 2), (3, 6)])
def almashtirish(matn, s):              # 6 belgili bloklar
    bloklar = [matn[i:i + 6] for i in range(0, len(matn), 6)]
    return "".join("".join(b[s(j + 1) - 1] for j in range(6))
                   for b in bloklar)
ism = "SAGEMATH"
matn = ism + "X" * (-len(ism) % 6)      # oxirgi blokni töldiriş
c = almashtirish(matn, kalit)
print("   ord(kalit) =", kalit.order(), "|", matn, "->", c, "->",
      almashtirish(c, kalit^-1))

# 4-topşiriq. GF(2^5) maydonida logarifmlar jadvali
P.<t> = PolynomialRing(GF(2))
f = t^5 + t^2 + 1
F.<g> = GF(2^5, modulus=f)
daraja = [(g^i).to_integer() for i in range(31)]
print("4) g^i, i = 0...15: ", daraja[:16])
print("   g^i, i = 16...30:", daraja[16:])
u = F.from_integer((N + 6) % 31 + 1)
v = F.from_integer((3*N + 16) % 31 + 1)
i = daraja.index(u.to_integer())
j = daraja.index(v.to_integer())
print("   u =", u.to_integer(), "= g^%d" % i,
      "| v =", v.to_integer(), "= g^%d" % j)
print("   jadval: g^%d =" % ((i + j) % 31), daraja[(i + j) % 31],
      "| töğridan-töğri:", (u * v).to_integer())
