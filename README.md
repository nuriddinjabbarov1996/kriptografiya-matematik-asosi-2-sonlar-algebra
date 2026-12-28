# 2-amaliy iş: SageMath kutubxonasidan foydalanib ehtimollar nazariyasi, sonlar nazariyasi, abstrakt algebra va çekli maydonlarga oid amaliy könikmalarni hosil qiliş

**Fan:** Kriptografiyaning matematik asosi
**Muhit:** SageMath 10.10, brauzerda: SageMathCell yoki CoCalc. Kompyuterga heç narsa örnatilmaydi.

## Töplam tarkibi

| Fayl | Vazifasi |
|---|---|
| `sagecell_havolalar.html` | Dasturlarni SageMathCell'da bir bosişda oçadigan havolalar |
| `01_ehtimollar_sonlar_nazariyasi.sage` | Tuğilgan kun paradoksi, binomial taqsimot, monobit testi, entropiya, kvadratik çegirmalar, Miller–Rabin testi, uzluksiz kasrlar (8 bölim) |
| `02_algebra_chekli_maydonlar.sage` | Guruh, halqa, örin almaştiriş şifri, GF(9), GF(16), GF(64), keltirilmaydigan köphadlar (8 bölim) |
| `03_topshiriqlar_shablon.sage` | Individual topşiriqlar uçun şablon (TODO qismlarini talaba töldiradi) |
| `04_namuna_N0.sage` | Individual topşiriqning N = 0 uçun töliq bajarilgan namunasi |
| `05_tajriba.sage` | Xeş töqnaşuvi va monobit testini tajribada tekşiradi, grafik çizadi |
| `amaliy_mashgulot_2.ipynb` | 01 va 02 dasturlarining Jupyter bloknoti körinişi (CoCalc uçun) |

## Brauzerda işlatiş

1. Uşbu sahifada **Code → Download ZIP** bandi tanlanadi, yuklab olingan arxiv oçiladi.
2. Papkadagi `sagecell_havolalar.html` fayli ikki marta bosib, brauzerda oçiladi (internet kerak).
3. Kerakli dastur tugmasi bosiladi: SageMathCell yangi oynada oçilib, dasturni özi bajaradi.
4. Şablonda `N = 1` örniga öz variantingiz yoziladi va **Evaluate** tugmasi bosiladi.
5. Natija havolasi **Share → Permalink** orqali olinadi.

SageMathCell'da har bir **Evaluate** yangi seansda bajariladi, şuning uçun dastur bölaklarga bölinmaydi, bitta oynada töliq bajariladi.

## Asosiy natijalar

- P(23 kişi, 365 kun) = 0.5073; n bitli xeş uçun töqnaşuv k = 2^(n/2 + 0.24) qiymatda kutiladi
- P(X = 50) = 0.07959, P(X >= 60) = 0.02844; H(matn) = 3.600; sigma(360) = 1170, phi(360) = 96
- sqrt(10) mod 13 = [6, 7]; Miller-Rabin(561, a=2): False
- Z_23^* da 10 ta hosil qiluvçi; `SAGEMATHUZ` -> `GEMASHUZTA`; GF(16) da 9 * 13 = 15
- Keltirilmaydigan köphadlar soni (n = 1..6): 2, 1, 2, 3, 6, 9; GF(64) qism maydonlari: 2, 4, 8, 64

Tajribalardagi tasodifiy sonlar `set_random_seed()` bilan qayd etilgan, boşqa SageMath versiyasida ular farq qilişi mumkin.

## Xavfsizlik

Web muhitga haqiqiy parollar, maxfiy kalitlar va şaxsiy ma’lumotlar kiritilmaydi. `randint()` va `random()` kriptografik generator emas: bu kodlar faqat örganiş uçun möljallangan.
