# 2-amaliy iş. 5-dastur: ehtimolni tajribada tekşiriş
# SageMathCell: butun kodni bitta oynada bajaring (Evaluate)
set_random_seed(2026)                   # natijani takrorlaş uçun
takror = 100                            # har bir uzunlikdagi tajribalar

# 1. Xeş töqnaşuvi: birinçi takrorgaça neçta qiymat kerak
def birinchi_toqnashuv(bit):
    korilgan = set()
    while True:
        h = randint(0, 2^bit - 1)       # tasodifiy "xeş qiymat"
        if h in korilgan:
            return len(korilgan) + 1
        korilgan.add(h)

print("bit | örtaça | nazariy | eng kam | eng köp")
for bit in [12, 16, 20]:
    r = [birinchi_toqnashuv(bit) for _ in range(takror)]
    print("%3d | %8.1f | %7.1f | %7d | %8d"
          % (bit, sum(r)/takror, sqrt(pi * 2^bit / 2), min(r), max(r)))

# 2. Monobit testi: "1" çiqiş ehtimoli p bölgan manbalar
print()
print("   p | birlar | S_obs | P-qiymat | xulosa")
for p in [0.50, 0.51, 0.52, 0.55]:
    n = 40000
    birlar = sum(1 for _ in range(n) if random() < p)
    S_obs = abs(2*birlar - n) / sqrt(n).n()
    P_q = 1 - erf(S_obs / sqrt(2)).n()  # erfc(S_obs / sqrt(2))
    print("%.2f | %6d | %5.2f | %8.4f | %s" % (p, birlar, S_obs, P_q,
          "ötdi" if P_q >= 0.01 else "rad etiladi"))

# 3. Grafik: 365 kun uçun formula (çiziq) va tajriba (nuqtalar)
def P365(k):
    return 1 - prod((365 - i) / 365.0 for i in range(k))
def ulush(k, T=500):
    return sum(1 for _ in range(T)
               if len({randint(1, 365) for _ in range(k)}) < k) / T
chiziq = line([(k, P365(k)) for k in range(1, 61)], thickness=2)
nuqta = points([(k, ulush(k)) for k in range(5, 61, 5)],
               color="red", size=35, zorder=5)
yarim = line([(0, 0.5), (60, 0.5)], linestyle="--", color="gray")
show(chiziq + nuqta + yarim, figsize=[6, 3], frame=True,
     axes_labels=["guruhdagi kişilar soni, k", "ehtimol, P(k)"],
     axes_labels_size=1)
