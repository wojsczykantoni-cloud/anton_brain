---
type: notatka
tags: [studia, matematyka-finansowa, wzory, kolokwium]
project: ["[[Matematyka finansowa]]"]
people: []
created: 2026-11-02
---
# Wzory do kolokwium
Baza wszystkich wzorów z [[Matematyka finansowa]]. Na górze mapa, z czego korzystać, niżej wzory w sekcjach 1 do 8 i pułapki. Szczegóły i przykłady są w notatkach tematycznych.

Kolory: **zielony** = wzory, **turkusowy** = jak ruszyć, **pomarańczowy** = pułapki, **żółty** = do potwierdzenia.

Oznaczenia: `K0` - kapitał początkowy, `Kn` - wartość końcowa, `n` - czas w latach, `r` - stopa procentowa (z dołu), `d` - stopa dyskontowa (z góry), `m` - liczba kapitalizacji w roku, `I = Kn - K0` - odsetki.

> [!tip] MAPA: z czego korzystać
> | W treści zadania | Sekcja |
> |---|---|
> | daty, liczba dni, reguły liczenia czasu | 1 |
> | odsetki proste | 2 |
> | kapitał po `n` latach, jaka stopa, po ilu latach (procent złożony) | 3 |
> | efektywna, nominalna, równoważna stopa, kapitalizacja ciągła | 4 |
> | zmienne stopy w czasie, przeciętna stopa | 5 |
> | stałe wpłaty lub wypłaty, fundusz, renta, wieczysta | 6 |
> | weksel, dyskonto, wartość dziś kwoty płatnej później | 7 |
> | inflacja, stopa realna | 8 |
>
> **Próbne kolokwium:** zad. 1 (sekcje 2 i 3), zad. 2 (3), zad. 3 (5), zad. 4 (4), zad. 5 i 6 (6), zad. 7 (8, w razie potrzeby 5).

> [!tip] Jak ruszyć z zadaniem (3 pytania)
> 1. **Co dano, czego szukam?** Wypisz dane. `n` i `R` nie bywają jednocześnie dane.
> 2. **Jaki to typ?** Znajdź słowa w mapie wyżej. Szukane `n` siedzi w wykładniku, użyj `LN`.
> 3. **Czy jednostki się zgadzają?** Stopa miesięczna oznacza `n` w miesiącach (8 lat = 96).

> [!success] 1. Rachunek czasu ([[Rachunek czasu]])
> | Reguła | N (liczba lat) |
> |---|---|
> | dokładna | dokładna liczba dni / rzeczywista liczba dni w roku |
> | księgowa | dokładna liczba dni / 365 |
> | przybliżona | przybliżona liczba dni / 365 |
> | bankowa | dokładna liczba dni / 360 |
> | zwykła | przybliżona liczba dni / 360 |
>
> Dokładna liczba dni = data końcowa - data początkowa. Przybliżona = funkcja `DNI.360`.

> [!success] 2. Oprocentowanie proste ([[Procent prosty]])
> | | z dołu | z góry |
> |---|---|---|
> | `Kn` | `K0*(1 + n*r)` | `K0*(1 - n*d)^(-1)` |
> | stopa | `r = (Kn - K0)/(n*K0)` | `d = (Kn - K0)/(n*Kn)` |

> [!success] 3. Oprocentowanie złożone ([[Procent złożony]])
> | Kapitalizacja | z dołu | z góry |
> |---|---|---|
> | zgodna (roczna) | `K0*(1+r)^n` | `K0*(1-d)^(-n)` |
> | w podokresach (`m` razy w roku) | `K0*(1+r/m)^(m*n)` | `K0*(1-d/m)^(-m*n)` |
> | w nadokresach | `K0*(1+m*r)^(n/m)` | `K0*(1-m*d)^(-n/m)` |
> | ciągła | `K0*e^(delta*t)` | |
>
> Przekształcenia:
> - `r = (Kn/K0)^(1/n) - 1`
> - `r` (podokresy) `= m*((Kn/K0)^(1/(m*n)) - 1)`
> - `d = 1 - (K0/Kn)^(1/n)`
> - `n = LOG(Kn/K0; 1+r)` w Excelu
> - `K0 = Kn*(1+r)^(-n)`

> [!success] 4. Efektywna stopa procentowa ([[Efektywna i równoważna stopa procentowa]])
> Efektywna `ref` = rzeczywista stopa roczna. `d` jest z góry, więc wykładnik jest ujemny.
>
> | Co dano | `ref` |
> |---|---|
> | `r`, `m` razy w roku | `(1 + r/m)^m - 1` |
> | `d`, `m` razy w roku | `(1 - d/m)^(-m) - 1` |
> | `r`, co `m` lat (nadokresy) | `(1 + m*r)^(1/m) - 1` |
> | `d`, co `m` lat (nadokresy) | `(1 - m*d)^(-1/m) - 1` |
> | ciągła, `delta` | `EXP(delta) - 1` |
> | roczna kapitalizacja | `ref = r`, dla `d`: `d/(1 - d)` |
>
> Efektywna dyskontowa `def`: `1 - (1 - d/m)^m` (podokresy), `1 - (1 - m*d)^(1/m)` (nadokresy), `def = ref/(1 + ref)`.
>
> Proste (stopa w n-tym okresie): `ref(n) = r/(1 + (n-1)*r)`, `def(n) = d/(1 - (n-1)*d)`.
>
> Równoważna: proste `r = d/(1 - n*d)`, `d = r/(1 + n*r)`. Złożone `r = d/(1 - d)`, `d = r/(1 + r)`.
>
> Odwrotnie: nominalna `r = m*((1 + ref)^(1/m) - 1)`, `d = m*(1 - (1 - def)^(1/m))`, `delta = LN(1 + ref)`.

> [!success] 5. Przeciętna stopa procentowa ([[Przeciętna stopa procentowa]])
> Jedna stała stopa dająca ten sam kapitał końcowy co odcinki ze stopami `r_i` o długościach `n_i` (suma = `N`).
>
> | Kapitalizacja | Przeciętna stopa |
> |---|---|
> | prosta | `r_sr = (r1*n1 + r2*n2 + ...)/N` |
> | złożona z dołu | `r_sr = ((1+r1)^n1 * (1+r2)^n2 * ...)^(1/N) - 1` |
> | złożona z góry | `d_sr = 1 - ((1-d1)^n1 * (1-d2)^n2 * ...)^(1/N)` |
> | w podokresach | `(1+r_sr/m)^(m*N) = (1+r1/m)^(m*n1) * (1+r2/m)^(m*n2) * ...` |
> | ciągła | `delta_sr = (delta1*n1 + delta2*n2 + ...)/N`, `delta_i = LN(1 + r_i)` |
>
> **Lewa strona = wzór "złożona z dołu" `(1+r_sr)^N`**, prawa = iloczyn `(1+r_j)^n_j`. Jednostka czasu = ta, w której jest "przeciętna" (kwartalna: `N` i `n_j` w kwartałach, stopy `r/4`).
> Przykład zad. 3 próbnego: `(1+0,025)^14 = (1+r1/4)^4 * 1,02^4 * 1,0225^3 * 1,0275^3`.
>
> Kroki: jednostka czasu, długości odcinków w tej jednostce, stopy za jednostkę (`r/m`), równanie czynników, wyciągnij szukaną.

> [!success] 6. Renty ([[Renty]])
> `R` - rata, `r` - stopa za okres raty, `n` - liczba rat. Z góry = wzór z dołu razy `(1+r)`.
>
> | | z dołu | z góry |
> |---|---|---|
> | `Wn` | `R*((1+r)^n - 1)/r` | `R*(1+r)*((1+r)^n - 1)/r` |
> | `W0` | `R*(1-(1+r)^(-n))/r` | `R*(1+r)*(1-(1+r)^(-n))/r` |
> | wieczysta `W0` | `R/r` | `R*(1+r)/r` |
>
> Szukane:
> - rata z `W0` (z dołu): `R = W0*r/(1-(1+r)^(-n))`
> - `n` z `W0` (z dołu): `n = -LN(1 - W0*r/R)/LN(1+r)`
> - `n` z `Wn` (z góry): `n = LN(1 + Wn*r/(R*(1+r)))/LN(1+r)`
> - najwyższa rata renty wieczystej (z dołu): `R = W0*r`
> - stan funduszu po `n` wypłatach: `En = E*(1+r)^n - Wn renty`, gdzie `E` to kwota na funduszu na starcie (np. 50000 zł), `En` to stan po `n` wypłatach
> - w zadaniach o racie i liczbie rat ta sama kwota startowa jest w tabeli jako `W0` (np. `W0 = E = 50000`)
>
> Renta uogólniona (rata różna od okresu stopy): `r* = r/m` (lub `m*r`), potem rata rzadsza: `r_ef = (1+r*)^l - 1`, rata częstsza: `r_ef = (1+r*)^(1/l) - 1`.
>
> Ciąg płatności dowolnych `P_t` w chwili `t`: złożone `W0 = suma P_t*(1+r)^(-t)`, `Wn = suma P_t*(1+r)^(n-t)`; proste `W0 = suma P_t/(1 + t*r)`.

> [!success] 7. Dyskonto ([[Dyskonto]])
> | Co | Wzór |
> |---|---|
> | wartość dziś, złożone / proste | `K0 = Kn*(1+r)^(-n)` / `K0 = Kn/(1 + n*r)` |
> | dyskonto matematyczne | `Dm = Kn - K0` |
> | weksel (dyskonto handlowe) | `K0 = Kn*(1 - n*d)`, `D = Kn*n*d`, `d = D/(Kn*n)` |
> | stopa przychodów banku | `r = d/(1 - n*d)` |
> | weksel z odsetkami prostymi | `Kn = K*(1 + n*r)`, potem `K0 = Kn*(1 - n*d)` |
> | dyskonto matematyczne proste | `D = Kn*n*r/(1 + n*r)` |
> | dyskonto handlowe: funkcja dyskonta | `d_H(n) = 1 - n*d` (`K0 = Kn*d_H(n)`) |
> | dyskonto złożone z góry | `K0 = Kn*(1 - d)^n` |

> [!success] 8. Inflacja i stopa realna (z wykładu)
> `r` - stopa nominalna, `i` - inflacja, `r_i` - stopa realna.
>
> | Co | Wzór |
> |---|---|
> | Fisher | `1 + r = (1 + i)*(1 + r_i)` |
> | stopa realna | `r_i = (r - i)/(1 + i)` |
> | inflacja z nominalnej i realnej | `i = (r - r_i)/(1 + r_i)` |
> | inflacja za kwartał z **przeciętnej miesięcznej** `i` (kwartał = 3 miesiące o tej samej inflacji `i`) | `(1+i)^3 - 1` |
> | inflacja za `m` okresów (np. kwartał z 3 miesięcy, rok z 4 kwartałów) | `i(m) = (1+i1)*(1+i2)*...*(1+im) - 1` |
> | przeciętna inflacja za okres | `i_sr = ((1+i1)*(1+i2)*...*(1+im))^(1/m) - 1` |
>
> Zad. 7 próbnego: 7a `1,012^3 - 1`, 7b iloczyn czterech czynników kwartalnych minus 1 (IV kw.: `q4 = 1,02^3`), 7c `(q1*q2*q3*1,054)^(1/4) - 1` (`q_k` = czynnik kwartalny z miesięcznej `(1+i)^3`). Tak samo jak przeciętna stopa: czynniki się mnoży.

> [!warning] 9. Pułapki i kolejność działań
> 1. Najpierw okres: daty na `n` (reguła z polecenia), potem sprawdź jednostkę stopy (rok, półrocze, miesiąc).
> 2. Z dołu (`r`) czy z góry (`d`)? To inny wzór.
> 3. Kapitalizacja częstsza niż roczna: `m` w wykładniku, `r/m` w nawiasie.
> 4. Zmiana stopy lub wpłata w trakcie: licz etapami, wartość końcowa etapu to kapitał początkowy następnego.
> 5. Szukasz `r`: `Kn/K0`. Szukasz `d`: `K0/Kn` (odwrotnie). Potem pierwiastek.
> 6. Odsetki skumulowane = `Kn` - suma wpłat. Wypłata pomniejsza kapitał w momencie wypłaty.
> 7. Stopa jako ułamek (3,5% = 0,035). Zaokrąglaj dopiero na końcu.
> 8. Renta: stopa musi być za okres raty. Wypłaty na koniec okresu to renta z dołu.
> 9. Stan funduszu = `E*(1+r)^n - Wn renty`, nie `E - n*R`.
> 10. Stopa dyskontowa `d`: `(1 - d/m)^(-m)`, minus w nawiasie i minus w wykładniku.
> 11. Przeciętna stopa: stopa roczna przy kapitalizacji kwartalnej to `r/4` za kwartał, a 0,75 roku to 3 kwartały.
> 12. Dyskonto handlowe `Kn*(1 - n*d)` i matematyczne `Kn/(1 + n*r)` to dwa różne wzory.

PDF do wydruku: "Wzory - Matematyka finansowa.pdf" (wrzuć obok tej notatki, nie zawiera jeszcze rent, przeciętnej stopy i dyskonta).

## ŚCIĄGA: wszystkie wzory, temat → wzór

> [!abstract] ŚCIĄGA: 1. Czas
> | Temat | Wzór |
> |---|---|
> | Rachunek czasu: dokładna | dni / rzeczywista liczba dni w roku |
> | księgowa | dni / 365 |
> | przybliżona | DNI.360 / 365 |
> | bankowa | dni / 360 |
> | zwykła | DNI.360 / 360 |

> [!abstract] ŚCIĄGA: 2. Proste
> | Temat | Wzór |
> |---|---|
> | Prosty z dołu: kapitał | `Kn = K0*(1 + n*r)` |
> | Prosty z dołu: stopa | `r = (Kn - K0)/(n*K0)` |
> | Prosty z góry: kapitał | `Kn = K0/(1 - n*d)` |
> | Prosty z góry: stopa | `d = (Kn - K0)/(n*Kn)` |

> [!abstract] ŚCIĄGA: 3. Złożone
> | Temat | Wzór |
> |---|---|
> | Złożony z dołu, roczna | `Kn = K0*(1+r)^n` |
> | Złożony z dołu, podokresy | `Kn = K0*(1+r/m)^(m*n)` |
> | Złożony z dołu, nadokresy | `Kn = K0*(1+m*r)^(n/m)` |
> | Złożony z góry, roczna | `Kn = K0*(1-d)^(-n)` |
> | Złożony z góry, podokresy | `Kn = K0*(1-d/m)^(-m*n)` |
> | Złożony z góry, nadokresy | `Kn = K0*(1-m*d)^(-n/m)` |
> | Ciągła | `Kn = K0*EXP(delta*n)` |
> | Stopa z kapitałów | `r = (Kn/K0)^(1/n) - 1`; podokresy `r = m*((Kn/K0)^(1/(m*n)) - 1)`; `d = 1 - (K0/Kn)^(1/n)` |
> | Czas | `n = LN(Kn/K0)/LN(1+r)`, Excel `LOG(Kn/K0; 1+r)` |
> | Wartość dziś | `K0 = Kn*(1+r)^(-n)` |

> [!abstract] ŚCIĄGA: 4. Efektywna
> | Temat | Wzór |
> |---|---|
> | Efektywna z r, m razy w roku | `ref = (1 + r/m)^m - 1` |
> | Efektywna z d, m razy w roku | `ref = (1 - d/m)^(-m) - 1` |
> | Efektywna z r, nadokresy | `ref = (1 + m*r)^(1/m) - 1` |
> | Efektywna z d, nadokresy | `ref = (1 - m*d)^(-1/m) - 1` |
> | Efektywna ciągła | `ref = EXP(delta) - 1` |
> | Efektywna dyskontowa | `def = 1 - (1 - d/m)^m`, nadokresy `1 - (1 - m*d)^(1/m)`, `def = ref/(1+ref)` |
> | Równoważna prosta | `r = d/(1 - n*d)`, `d = r/(1 + n*r)` |
> | Równoważna złożona | `r = d/(1 - d)`, `d = r/(1 + r)` |
> | Nominalna z efektywnej | `r = m*((1+ref)^(1/m) - 1)`, `delta = LN(1+ref)` |

> [!abstract] ŚCIĄGA: 5. Przeciętna stopa
> | Temat | Wzór |
> |---|---|
> | Przeciętna prosta | `r_sr = (r1*n1 + r2*n2 + ...)/N` |
> | Przeciętna złożona z dołu | `(1+r_sr)^N = (1+r1)^n1 * (1+r2)^n2 * ...` |
> | Przeciętna z góry | `d_sr = 1 - ((1-d1)^n1 * (1-d2)^n2 * ...)^(1/N)` |
> | Przeciętna podokresy | `(1+r_sr/m)^(m*N) = (1+r1/m)^(m*n1) * (1+r2/m)^(m*n2) * ...` |
> | Przeciętna ciągła | `delta_sr = (delta1*n1 + delta2*n2 + ...)/N`, `delta_j = LN(1+r_j)` |
> | Zasada przeciętnej kwartalnej | jednostka = kwartał, `N` i `n_j` w kwartałach, stopy `r/4` |

> [!abstract] ŚCIĄGA: 6. Renty
> | Temat | Wzór |
> |---|---|
> | Renta z dołu, wartość końcowa | `Wn = R*((1+r)^n - 1)/r` |
> | Renta z góry, wartość końcowa | `Wn = R*(1+r)*((1+r)^n - 1)/r` |
> | Renta z dołu, wartość bieżąca | `W0 = R*(1 - (1+r)^(-n))/r` |
> | Renta z góry, wartość bieżąca | `W0 = R*(1+r)*(1 - (1+r)^(-n))/r` |
> | Wieczysta z dołu / z góry | `W0 = R/r` / `W0 = R*(1+r)/r` |
> | Rata z W0 (z dołu) | `R = W0*r/(1 - (1+r)^(-n))` |
> | Liczba rat z W0 (z dołu) | `n = -LN(1 - W0*r/R)/LN(1+r)` |
> | Liczba rat z Wn (z góry) | `n = LN(1 + Wn*r/(R*(1+r)))/LN(1+r)` |
> | Stan funduszu po n wypłatach | `En = E*(1+r)^n - Wn renty` (E = kwota startowa = W0) |
> | Renta uogólniona | `r* = r/m` (lub `m*r`), rzadsza rata `r_ef = (1+r*)^l - 1`, częstsza `r_ef = (1+r*)^(1/l) - 1` |

> [!abstract] ŚCIĄGA: 7. Dyskonto
> | Temat | Wzór |
> |---|---|
> | Wartość dziś, złożone | `K0 = Kn*(1+r)^(-n)` |
> | Wartość dziś, proste | `K0 = Kn/(1 + n*r)` |
> | Dyskonto matematyczne | `Dm = Kn - K0`, proste `D = Kn*n*r/(1 + n*r)` |
> | Dyskonto handlowe (weksel) | `K0 = Kn*(1 - n*d)`, `D = Kn*n*d`, `d_H(n) = 1 - n*d` |
> | Dyskonto złożone z góry | `K0 = Kn*(1 - d)^n` |
> | Stopa przychodów banku | `r = d/(1 - n*d)` |
> | Weksel z odsetkami | `Kn = K*(1 + n*r)`, potem `K0 = Kn*(1 - n*d)` |

> [!abstract] ŚCIĄGA: 8. Inflacja
> | Temat | Wzór |
> |---|---|
> | Fisher | `1 + r = (1+i)*(1+r_i)` |
> | Stopa realna | `r_i = (r - i)/(1 + i)` |
> | Inflacja | `i = (r - r_i)/(1 + r_i)` |
> | Inflacja za kwartał z przeciętnej miesięcznej `i` | `(1+i)^3 - 1` (3 miesiące o tej samej inflacji) |
> | Inflacja za m okresów | `i(m) = (1+i1)*(1+i2)*...*(1+im) - 1` |
> | Przeciętna inflacja | `i_sr = ((1+i1)*(1+i2)*...*(1+im))^(1/m) - 1` |
