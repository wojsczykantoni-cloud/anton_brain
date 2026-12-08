---
type: notatka
tags: [studia, matematyka-finansowa, przecietna-stopa]
project: ["[[Matematyka finansowa]]"]
people: []
created: 2026-12-08
---
# Przeciętna stopa procentowa
Część [[Matematyka finansowa]]. Co zrobić, gdy w czasie lokaty stopa się zmienia i trzeba ją opisać jedną liczbą.

Kolory: **niebieski** = co to jest, **turkusowy** = jak zrobić zadanie, **zielony** = wzór, **fioletowy** = przykład z liczbami, **pomarańczowy** = pułapka.

> [!info] Co to jest
> **Przeciętna stopa** to jedna stała stopa, która daje **ten sam kapitał końcowy** co kilka kolejnych odcinków z różnymi stopami.
> - `r_sr` - przeciętna stopa, `N` - cały czas (suma odcinków)
> - `r_j` - stopa na j-tym odcinku, `n_j` - długość tego odcinka
>
> Zasada jest zawsze ta sama: **lewa strona** = kapitał ze stałą stopą, **prawa strona** = kapitał ze stopami zmiennymi. Lewa i prawa muszą być policzone w **tej samej jednostce czasu**.

> [!success] WZORY (z wykładu, w tej kolejności)
> | Kapitalizacja | Przeciętna stopa |
> |---|---|
> | **prosta** | `r_sr = (r1*n1 + r2*n2 + ...)/N` (średnia ważona długością) |
> | **złożona z dołu** | `(1+r_sr)^N = (1+r1)^n1 * (1+r2)^n2 * ...`, czyli `r_sr = (iloczyn)^(1/N) - 1` |
> | **złożona z góry** (przeciętna dyskontowa) | `d_sr = 1 - ((1-d1)^n1 * (1-d2)^n2 * ...)^(1/N)` |
> | **podokresy** (`m` razy w roku) | `(1+r_sr/m)^(m*N) = (1+r1/m)^(m*n1) * (1+r2/m)^(m*n2) * ...` |
> | **ciągła** (przeciętna intensywność) | `delta_sr = (delta1*n1 + delta2*n2 + ...)/N`, a z procentów `delta_j = LN(1 + r_j)` |

> [!tip] Jak zrobić zadanie (4 kroki)
> 1. **Jednostka czasu.** Co jest "przeciętną"? Kwartalna: jednostka = **kwartał**. Roczna: jednostka = rok. Miesięczna: miesiąc.
> 2. **Odcinki.** Policz długość każdego odcinka **w tej jednostce** (1 rok = 4 kwartały). Brakujący = `N` minus reszta.
> 3. **Stopy.** Zamień każdą stopę na stopę **za jednostkę** (roczna 8% na kwartał: `8%/4 = 2%`).
> 4. **Równanie ze wzoru "złożona z dołu"**: lewa `(1+r_sr)^N`, prawa iloczyn `(1+r_j)^n_j`. Potem przekształć (dziel, pierwiastek, minus 1).

> [!example] Zad. 3 próbnego kolokwium: skąd bierze się KAŻDY element równania
> Treść: przeciętna **kwartalna** stopa dla **3,5 roku** wynosi 2,5%. Rok 1: `r1` (szukana, roczna). Rok 2: 8%. Następne 3 kwartały: 9%. Reszta: 11%.
>
> **Krok 1.** Jednostka = kwartał, bo przeciętna jest kwartalna.
> **Krok 2.** `N` = 3,5 roku = **14 kwartałów**. Odcinki: rok 1 = 4 kw., rok 2 = 4 kw., 9% = 3 kw., reszta = 14 - 4 - 4 - 3 = **3 kw.**
> **Krok 3.** Stopy za kwartał: `r1/4`, `8%/4 = 2%`, `9%/4 = 2,25%`, `11%/4 = 2,75%`.
> **Krok 4.** Wzór "złożona z dołu" `(1+r_sr)^N = (1+r1)^n1 * (1+r2)^n2 * ...` z tymi wartościami:
>
> | Element wzoru | Co to w zadaniu | Wpisujemy |
> |---|---|---|
> | `r_sr` | przeciętna stopa za kwartał | `0,025` |
> | `N` | 14 kwartałów | `^14` |
> | `(1+r1)^n1` | rok 1, 4 kwartały po `r1/4` | `(1+r1/4)^4` |
> | `(1+r2)^n2` | rok 2, 4 kwartały po 2% | `1,02^4` |
> | `(1+r3)^n3` | 3 kwartały po 2,25% | `1,0225^3` |
> | `(1+r4)^n4` | 3 kwartały po 2,75% | `1,0275^3` |
>
> **Równanie:** `(1+0,025)^14 = (1+r1/4)^4 * 1,02^4 * 1,0225^3 * 1,0275^3`
>
> Lewa strona `(1+0,025)^14` to po prostu wzór "złożona z dołu" `(1+r_sr)^N` dla stopy kwartalnej 2,5% i 14 kwartałów.
>
> **Rozwiązanie:** `(1+r1/4)^4 = 1,025^14 / (1,02^4 * 1,0225^3 * 1,0275^3)`, potem `^(1/4)`, `-1`, `*4`.
> Excel: `=4*(((1+0,025)^14/(1,02^4*1,0225^3*1,0275^3))^(1/4)-1)`
> Kontrola wyniku: ok. **12,01%** (klucz zestawu: 12,012%).

> [!example] Przykład 2: stopy kwartalne 4%, 6%, 5%, 6% (zestaw, zad. 2)
> Przeciętna **kwartalna**, `N = 4`, każde `n_j = 1`.
> | Kapitalizacja | Wzór | Wynik |
> |---|---|---|
> | prosta | `(0,04+0,06+0,05+0,06)/4` | 5,25% |
> | złożona z dołu | `(1,04*1,06*1,05*1,06)^(1/4) - 1` | 5,247% |
> | złożona z góry | `1 - (0,96*0,94*0,95*0,94)^(1/4)` | 5,254% |

> [!warning] Pułapki
> 1. **Jednostka czasu musi być ta sama po obu stronach.** Przeciętna kwartalna: wykładniki w kwartałach, stopy za kwartał.
> 2. Roczną stopę dziel przez `m` (4 dla kwartałów), a odcinek 0,75 roku to 3 kwartały, nie wykładnik 0,75.
> 3. Pierwiastek ma stopień = liczba okresów po stronie, którą wyciągasz (tu 4 kwartały roku 1, więc `^(1/4)`).
> 4. Czynniki się mnoży. Dodaje się tylko w kapitalizacji prostej (średnia ważona) i ciągłej (średnia ważona `delta`).
> 5. Szukana stopa roczna nominalna: na końcu pomnóż stopę za kwartał przez 4.
> 6. Wzór z wykładu "podokresy" z pierwiastkiem stopnia `N` w latach daje przeciętną **efektywną roczną**. Gdy zadanie pyta o przeciętną stopę za podokres (kwartalną, miesięczną), użyj wzoru "podokresy" z tabeli: `(1+r_sr/m)^(m*N) = ...`.

> [!info]- Zestaw "Przeciętna stopa", zad. 3: konto 800 zł, 4 lata (rozwiń)
> Odcinki: 0,5 roku (1,1%), 10 miesięcy (1%), 1 rok i 7 miesięcy (0,9%), reszta = 13/12 roku (1,1%). Kapitalizacja miesięczna, jednostka = miesiąc, `N` = 48.
> | Kapitalizacja | Przeciętna stopa | Stan konta po 4 latach |
> |---|---|---|
> | prosta | 1% | 832 zł |
> | złożona miesięczna | 1% | 832,63 zł |
> | ciągła | `delta_sr` = 0,00995 | 832,48 zł |
>
> Złożona miesięczna: `(1+r_sr/12)^48 = (1+0,011/12)^6 * (1+0,01/12)^10 * (1+0,009/12)^19 * (1+0,011/12)^13`, wynik nominalny 1% (zgodny z kluczem). Wzór z wykładu z pierwiastkiem stopnia 4 (lata) dałby efektywną roczną 1,0046%.

> [!info]- Inflacja jako ta sama zasada (zad. 7 próbnego)
> - stopa za dłuższy okres z krótszych: `i(m) = (1+i1)(1+i2)...(1+im) - 1`
> - przeciętna: `i_sr = ((1+i1)(1+i2)...(1+im))^(1/m) - 1`
> - Fisher: `1+r = (1+i)(1+r_i)`, `r_i = (r-i)/(1+i)`
> Pełny opis: sekcja 8 w [[Wzory do kolokwium]].

> [!abstract] ŚCIĄGA: przeciętna stopa i inflacja
> | Temat | Wzór |
> |---|---|
> | Przeciętna prosta | `r_sr = (r1*n1 + r2*n2 + ...)/N` |
> | Przeciętna złożona z dołu | `(1+r_sr)^N = (1+r1)^n1 * (1+r2)^n2 * ...` |
> | Przeciętna z góry | `d_sr = 1 - ((1-d1)^n1 * (1-d2)^n2 * ...)^(1/N)` |
> | Przeciętna podokresy | `(1+r_sr/m)^(m*N) = (1+r1/m)^(m*n1) * (1+r2/m)^(m*n2) * ...` |
> | Przeciętna ciągła | `delta_sr = (delta1*n1 + delta2*n2 + ...)/N`, `delta_j = LN(1+r_j)` |
> | Zasada przeciętnej kwartalnej | jednostka = kwartał, `N` i `n_j` w kwartałach, stopy `r/4` |
> | Fisher | `1 + r = (1+i)*(1+r_i)` |
> | Stopa realna | `r_i = (r - i)/(1 + i)` |
> | Inflacja | `i = (r - r_i)/(1 + r_i)` |
> | Inflacja za kwartał z przeciętnej miesięcznej `i` | `(1+i)^3 - 1` (3 miesiące o tej samej inflacji) |
> | Inflacja za m okresów | `i(m) = (1+i1)*(1+i2)*...*(1+im) - 1` |
> | Przeciętna inflacja | `i_sr = ((1+i1)*(1+i2)*...*(1+im))^(1/m) - 1` |

## Zobacz też
[[Procent złożony]], [[Efektywna i równoważna stopa procentowa]], [[Dyskonto]], [[Wzory do kolokwium]]
