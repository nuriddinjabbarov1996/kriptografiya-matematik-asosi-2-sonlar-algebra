# Individual topşiriqlar uçun şablon (2-amaliy iş)
# N - talabaning guruh jurnalidagi tartib raqami (özingiznikini yozing)
# Kodni SageMathCell yoki CoCalc web muhitida bajaring
# TODO qismlarini töldiring; töldirilgan namuna: 04_namuna_N0.sage

N = 1

# ---------------------------------------------------------------
# 1-topşiriq. Tuğilgan kun paradoksi
# ---------------------------------------------------------------
k = 20 + N                              # guruhdagi kişilar soni
print("1) k =", k, "| juftliklar soni =", binomial(k, 2))
# TODO: P(k, 365) ni aniq formula böyiça hisoblang.
# TODO: uni 1 - exp(-k*(k - 1)/(2*365)) taqribiy qiymati bilan
#       soliştiring.
# TODO: 10000 ta tasodifiy guruh hosil qilib, ehtimolni tajribada
#       baholang.

# ---------------------------------------------------------------
# 2-topşiriq. Kvadratik çegirmalar
# ---------------------------------------------------------------
p = nth_prime(25 + N)
a = 5 + N                 # birinçi çegirma (töliq kvadrat emas)
while legendre_symbol(a, p) != 1 or is_square(a):
    a += 1
print("2) p =", p, "| a =", a)
# TODO: p modul böyiça kvadratik çegirmalar röyxatini tuzing,
#       ular soni (p - 1)/2 ekanini tekşiring.
# TODO: Eyler mezonini tekşiring va sqrt(a) mod p ni toping.

# ---------------------------------------------------------------
# 3-topşiriq. Z_q^* guruhi va örin almaştiriş şifri
# ---------------------------------------------------------------
q = nth_prime(15 + N)
print("3) q =", q, "| divisors(q - 1) =", divisors(q - 1))
# TODO: har bir element tartibini toping, Lagranj teoremasini
#       tekşiring, hosil qiluvçilar sonini va eng kiçigini yozing.
# TODO: S6 guruhidan tartibi 6 ga teng kalit tanlab, ismingizni
#       6 belgili bloklar böyiça şifrlang va deşifrlang.

# ---------------------------------------------------------------
# 4-topşiriq. GF(2^5) maydonida logarifmlar jadvali
# ---------------------------------------------------------------
P.<t> = PolynomialRing(GF(2))
f = t^5 + t^2 + 1
F.<g> = GF(2^5, modulus=f)
u = F.from_integer((N + 6) % 31 + 1)
v = F.from_integer((3*N + 16) % 31 + 1)
print("4) f primitivmi?", f.is_primitive(), "| u =", u, "| v =", v)
# TODO: g^i (i = 0, ..., 30) jadvalini tuzing.
# TODO: u*v köpaytmani jadvaldagi logarifmlar yordamida va
#       töğridan-töğri hisoblab, natijalarni taqqoslang.
