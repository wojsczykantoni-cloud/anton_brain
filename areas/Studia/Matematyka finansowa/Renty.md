---
type: notatka
tags: [studia, matematyka-finansowa, renty]
project: ["[[Matematyka finansowa]]"]
people: []
created: 2026-12-07
---
# Renty
Część [[Matematyka finansowa]]. Renta to seria stałych płatności `R` co okres.

Kolory: **niebieski** = co to jest, **turkusowy** = jak zrobić zadanie, **zielony** = wzór do użycia, **fioletowy** = przykład z liczbami, **pomarańczowy** = pułapka. Ramki ze znakiem minus (zwinięte) to dodatki spoza próbnego kolokwium, kliknij, żeby rozwinąć.

> [!info] Co jest czym
> - **z dołu** = rata na końcu okresu (np. wypłata na koniec miesiąca)
> - **z góry** = rata na początku okresu (np. wpłata z góry). Wzór z góry = wzór z dołu razy `(1+r)`.
> - `R` - rata, `r` - stopa za okres raty, `n` - liczba rat
> - `W0` - wartość początkowa (ile warta jest renta dziś), `Wn` - wartość końcowa (ile zbierzesz po ostatniej racie)
> - `E` - kapitał funduszu

> [!tip] Jak zrobić zadanie (4 kroki)
> 1. Z dołu czy z góry? (wpłaty z góry, wypłaty zwykle na koniec okresu = z dołu)
> 2. Stopa musi być za okres raty (rata miesięczna = stopa miesięczna). Jeśli nie, zobacz ramkę "Renta uogólniona" na dole.
> 3. Co szukasz: `Wn` (ile uzbieram), `W0` (ile kapitału), `R` (jaka rata) czy `n` (ile rat)?
> 4. Weź wzór z zielonej ramki.

> [!tip] Z treści zadania do wzoru (znajdź swoje zdanie w tabeli)
> | W treści jest | Szukam | Wzór |
> |---|---|---|
> | "przez ile miesięcy wpłacać z góry, aby zgromadzić" | `n` | przekształcony `Wn` z góry: `n = LN(1 + Wn*r/(R*(1+r)))/LN(1+r)` |
> | "jaki kapitał zgromadzimy z wpłat" | `Wn` | tabela `Wn` (z dołu lub z góry) |
> | "stan funduszu po k wypłatach" | `En` | `En = E*(1+r)^n - Wn renty` |
> | "jaką stałą rentę można wypłacać przez X lat" | `R` | `R = W0*r/(1-(1+r)^(-n))` |
> | "przez ile miesięcy można pobierać rentę" | `n` | `n = -LN(1 - W0*r/R)/LN(1+r)` |
>
> Gdy szukane `n` siedzi w wykładniku, wyciągasz je logarytmem `LN`. `n` nigdy nie jest daną, nie wpisuj go do arkusza.

> [!tip] Rozpisane krok po kroku: szukam n, wpłaty z góry (zad. 5 z próbnego kolokwium)
> 1. Dane: `R = 400`, `r = 0,015`, `Wn = 20000` (kapitał, który chcę zgromadzić). Szukane: `n`.
> 2. Wzór na `Wn` z góry: `Wn = R*(1+r)*((1+r)^n - 1)/r`
> 3. Wyciągnij `(1+r)^n`: pomnóż przez `r`, podziel przez `R*(1+r)`, dodaj 1. Wychodzi `(1+r)^n = 1 + Wn*r/(R*(1+r))`
> 4. Liczby: `Wn*r = 20000*0,015 = 300`, `R*(1+r) = 400*1,015 = 406`, `300/406 = 0,7389`, więc `(1+r)^n = 1,7389`
> 5. Logarytm: `n = LN(1,7389)/LN(1,015) = 37,16`
>
> W Excelu każdy krok w osobnej komórce, na końcu `=LN(1,7389)/LN(1,015)`.

> [!success] WZORY: wartość końcowa i początkowa
> | | z dołu | z góry |
> |---|---|---|
> | `Wn` | `R*((1+r)^n - 1)/r` | `R*(1+r)*((1+r)^n - 1)/r` |
> | `W0` | `R*(1-(1+r)^(-n))/r` | `R*(1+r)*(1-(1+r)^(-n))/r` |

> [!success] WZORY: szukana rata i liczba rat
> | Szukane | Wzór |
> |---|---|
> | rata z `W0` (z dołu) | `R = W0*r/(1-(1+r)^(-n))` |
> | rata z `Wn` (z dołu) | `R = Wn*r/((1+r)^n - 1)` |
> | liczba rat z `W0` (z dołu) | `n = -LN(1 - W0*r/R)/LN(1+r)` |
> | liczba rat z `Wn` (z dołu) | `n = LN(1 + Wn*r/R)/LN(1+r)` |
> | liczba rat z `Wn` (z góry) | `n = LN(1 + Wn*r/(R*(1+r)))/LN(1+r)` |
>
> Dla renty z góry rata z `Wn` lub `W0` to wynik wzoru z dołu podzielony przez `(1+r)`.

> [!success] WZÓR: stan funduszu emerytalnego po n wypłatach
> `En = E*(1+r)^n - Wn renty`
>
> `E` - kwota, którą masz na funduszu na starcie (np. 50000 zł). `En` - ile zostanie na funduszu po `n` wypłatach. `E*(1+r)^n` - tyle urosłaby cała kwota bez wypłat. `Wn renty` - wartość końcowa wypłacanych rat.
>
> `Wn renty` bierzesz z dołu (wypłaty na koniec okresu) albo z góry (na początku).

> [!example] Przykłady z liczbami (to zad. 5 i 6 z próbnego kolokwium)
> | Zadanie | Podstawienie | Wynik |
> |---|---|---|
> | wpłaty z góry 400 zł, 1,5% miesięcznie, cel 20000 zł: ile wpłat | `n = LN(1 + 20000*0,015/(400*1,015))/LN(1,015)` | 37,16 (37 wpłat daje 19887,95, za mało; 38 daje 20592,27) |
> | fundusz 50000 zł, 0,5% miesięcznie, po 48 wypłatach po 1000 zł | `50000*1,005^48 - 1000*(1,005^48 - 1)/0,005` | 9426,63 |
> | ten sam fundusz, wypłaty przez 120 miesięcy: rata | `50000*0,005/(1 - 1,005^(-120))` | 555,10 |
> | ten sam fundusz, rata 1000 zł: liczba miesięcy | `-LN(1 - 50000*0,005/1000)/LN(1,005)` | 57,68 |
> | 3000 zł rocznie z dołu, 5 lat, 5,6% | `3000*((1,056)^5 - 1)/0,056` | 16776,74 |
> | 200 zł rocznie, 4 lata, 7%: z dołu / z góry | wzór z dołu / razy 1,07 | 887,99 / 950,15 |

> [!warning] Pułapki
> 1. Stopa musi być za okres raty. Rata miesięczna wymaga stopy miesięcznej.
> 2. Z góry to dodatkowy czynnik `(1+r)`, nie inny wykładnik.
> 3. Wypłaty na koniec miesiąca to renta **z dołu**.
> 4. Stan funduszu to `E*(1+r)^n - Wn renty`. Nie `E - n*R`.
> 5. Przy `n` ułamkowym sprawdź sąsiednie liczby całkowite, tak jak 37 i 38 wpłat wyżej.

> [!info] Excel (polski, średniki)
> - `Wn`: `=FV(r;n;-R;0;typ)`, typ 0 = z dołu, 1 = z góry
> - rata: `=PMT(r;n;-W0)`
> - liczba rat z góry z `Wn`: `=NPER(r;-R;0;Wn;1)`
> - liczba rat z dołu z `W0`: `=NPER(r;R;-W0)`
> - stan funduszu: `=FV(0,005;48;1000;-50000)` daje 9426,63

> [!success]- Dodatki spoza próbnego kolokwium (rozwiń): renta uogólniona, wieczysta, cykliczna
> **Renta uogólniona** (okres raty różny od okresu stopy):
> 1. Uzgodnij stopę z okresem kapitalizacji: `r* = r/m` (podokresy) lub `r* = m*r` (nadokresy).
> 2. Przelicz na okres raty:
>
> | Sytuacja | Stopa za okres raty | `l` |
> |---|---|---|
> | rata = okres kapitalizacji | `r*` | - |
> | rata rzadsza niż kapitalizacja | `r_ef = (1+r*)^l - 1` | liczba kapitalizacji w okresie raty |
> | rata częstsza niż kapitalizacja | `r_ef = (1+r*)^(1/l) - 1` | liczba rat w okresie kapitalizacji |
>
> 3. Zwykły wzór renty z `r_ef`, `n` w okresach raty.
>
> **Renta wieczysta:** z dołu `W0 = R/r`, z góry `W0 = R*(1+r)/r`. Najwyższa rata z kapitału `K`: z dołu `R = K*r_ef`, z góry `R = K*r_ef/(1+r_ef)`.
>
> **Renta bezterminowa z płatnościami co k lat:** `W0 = (P1*v + P2*v^2 + ... + Pk*v^k)/(1 - v^k)`, `v = 1/(1+i)`. Np. płatności 1, 3, 5, 7 na końcu lat 1 do 4 i co 4 lata, i = 5%: 77,56.
>
> **Zadanie dwuetapowe:** najpierw kapitał docelowy, potem rata, która go zbuduje (opłaty 1200 zł z góry przez 6 semestrów przy 2,75% za półrocze: 6735,10, potem wkład roczny 1204,95).

> [!info]- Typy zadań z zestawów (rozwiń)
> **Zestaw "Renty":** równoważność kapitałów (zad. 1), ciągi płatności dowolnych (zad. 2, 3, tabela niewklejona), wartość przyszła wkładów (zad. 4, 5, 6), liczba wpłat (zad. 7), fundusz emerytalny (zad. 8), renta wieczysta (zad. 9).
>
> **Zestaw 7:** rata półroczna przy kapitalizacji rocznej (zad. 1), liczba wpłat (zad. 2, 3), rata przy kapitalizacji kwartalnej (zad. 4), cena na raty (zad. 5), wartość przyszła i teraźniejsza wkładów z góry (zad. 6), renta co 4 lata (zad. 7), opłaty za studia (zad. 8), renty wieczyste z kapitału (zad. 9).

> [!abstract] ŚCIĄGA: renty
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

## Zobacz też
[[Procent złożony]], [[Efektywna i równoważna stopa procentowa]], [[Wzory do kolokwium]]
