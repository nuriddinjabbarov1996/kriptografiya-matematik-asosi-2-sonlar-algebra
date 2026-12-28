# 2-amaliy iş. 2-dastur: algebra va çekli maydonlar
# SageMathCell: butun kodni bitta oynada bajaring (Evaluate)

# 1. Z_p^* multiplikativ guruhi: tartiblar va Lagranj teoremasi
p = 23
Zp = Integers(p)
ord_ = {a: Zp(a).multiplicative_order() for a in range(1, p)}
print("Tartiblar töplami:", sorted(set(ord_.values())),
      "| divisors(22) =", divisors(p - 1))
gen = [a for a in ord_ if ord_[a] == p - 1]
print("Hosil qiluvçilar:", gen, "| soni =", len(gen),
      "= phi(22) =", euler_phi(p - 1))

# 2. Z_26 halqasi: teskarilanuvçi elementlar va nol böluvçilar
U = [a for a in range(26) if gcd(a, 26) == 1]
Z0 = [a for a in range(1, 26) if gcd(a, 26) > 1]
print("|Z_26^*| =", len(U), "| affin kalitlar:", len(U) * 26)
print("Nol böluvçilar:", Z0)

# 3. Siklik guruh va uning qism guruhlari
C12 = CyclicPermutationGroup(12)
print("C12 qism guruhlari tartiblari:",
      sorted(H.order() for H in C12.subgroups()))

# 4. Simmetrik guruh va örin almaştiriş şifri
S5 = SymmetricGroup(5)
k = S5([(1, 3, 5), (2, 4)])             # şifrlaş kaliti
print("|S5| =", S5.order(), "| k =", k, "| ord(k) =", k.order(),
      "| k^(-1) =", k^-1)
def almashtirish(matn, sigma):          # 5 belgili bloklar
    bloklar = [matn[i:i + 5] for i in range(0, len(matn), 5)]
    return "".join("".join(b[sigma(j + 1) - 1] for j in range(5))
                   for b in bloklar)
c = almashtirish("SAGEMATHUZ", k)
print("Şifrmatn:", c, "| tiklangan:", almashtirish(c, k^-1))

# 5. GF(p) va GF(p^n) maydonlarini quriş
F9.<a> = GF(3^2)
print("GF(9):", F9.list())
print("modul:", F9.modulus(), "| hosil qiluvçi:",
      F9.multiplicative_generator())

# 6. GF(2^4): primitiv köphad, darajalar va logarifmlar jadvali
P.<t> = PolynomialRing(GF(2))
f = t^4 + t + 1
print("f keltirilmaydi:", f.is_irreducible(), "| primitiv:",
      f.is_primitive())
F16.<g> = GF(2^4, modulus=f)
jadval = {i: (g^i).to_integer() for i in range(15)}
print("g^i:", list(jadval.values()))
x, y = F16.from_integer(9), F16.from_integer(13)
print("9 * 13 =", (x * y).to_integer(), "| log_g(9) =", x.log(g),
      "| log_g(13) =", y.log(g))

# 7. Keltirilmaydigan köphadlar soni: formula va sanaş
for n in range(1, 7):
    formula = sum(moebius(d) * 2^(n // d)
                  for d in divisors(n)) / n
    sanoq = len([h for h in P.polynomials(of_degree=n)
                 if h.is_irreducible()])
    print("n =", n, "| formula:", formula, "| sanoq:", sanoq)

# 8. Frobenius akslantirişi, minimal köphad va qism maydonlar
z = F16.from_integer(11)
w = F16.from_integer(6)
print("(z + w)^2 == z^2 + w^2:", (z + w)^2 == z^2 + w^2)
print("minpoly(z) =", z.minpoly())
F64 = GF(2^6, 'b')
print("GF(64) qism maydonlari:",
      [K.order() for K, _ in F64.subfields()])
