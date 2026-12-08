---
type: notatka
tags: [studia, matematyka-finansowa, przecietna-stopa]
project: ["[[Matematyka finansowa]]"]
people: []
created: 2026-12-08
---
# Przeciętna stopa procentowa
Część [[Matematyka finansowa]]. Co zrobić, gdy w czasie lokaty stopa się zmienia i trzeba ją opisać jedną liczbą.

Kolory: **niebieski** = co to jest, **turkusowy** = jak zrobić zadanie, **zielony** = wzór do użycia, **fioletowy** = przykład z liczbami, **pomarańczowy** = pułapka, **żółty** = jeszcze nie z wykładu.

> [!info] Co to jest
> **Przeciętna stopa** to jedna stała stopa, która daje **ten sam kapitał końcowy** co kilka kolejnych odcinków z różnymi stopami. Liczy się ją przez porównanie kapitałów końcowych: ze stałą stopą i ze stopami zmiennymi.
> - `r_sr` - przeciętna stopa
> - `r_i` - stopa na i-tym odcinku, `n_i` - długość tego odcinka
> - `N` - cały czas (suma wszystkich `n_i`)

> [!tip] Jak zrobić zadanie (4 kroki)
> 1. Policz długości odcinków i sprawdź, że dają cały czas `N` (np. 1 + 1 + 0,75 + 0,75 = 3,5 roku). Brakujący odcinek to "reszta" = `N` minus pozostałe.
> 2. Zamień każdą stopę na stopę za okres kapitalizacji (roczna dzielona przez `m`) i długość odcinka na liczbę okresów (lata razy `m`).
> 3. Zapisz równanie: czynnik wzrostu ze stałą stopą = iloczyn czynników z poszczególnych odcinków.
> 4. Wyciągnij szukaną: podziel przez znane czynniki, weź pierwiastek o stopniu równym liczbie okresów, odejmij 1 i (dla stopy rocznej nominalnej) pomnóż przez `m`.

> [!success] WZORY: przeciętna stopa
> | Kapitalizacja | Przeciętna stopa |
> |---|---|
> | prosta | `r_sr = (r1*n1 + r2*n2 + ...)/N` (średnia ważona długością odcinków) |
> | złożona z dołu | `(1+r_sr)^N = (1+r1)^n1 * (1+r2)^n2 * ...`, czyli `r_sr = (...)^(1/N) - 1` |
> | złożona z góry | `d_sr = 1 - ((1-d1)^n1 * (1-d2)^n2 * ...)^(1/N)` |
> | w podokresach (`m` razy w roku) | `(1+r_sr/m)^(m*N) = (1+r1/m)^(m*n1) * (1+r2/m)^(m*n2) * ...` |
> | ciągła | `delta_sr = (delta1*n1 + delta2*n2 + ...)/N`, gdzie `delta_i = LN(1 + r_i)`, gdy podano stopy procentowe |
>
> Przeciętna kwartalna stopa przy czterech kwartałach o stopach `r1..r4`: `N = 4`, każde `n_i = 1`.

> [!example] Przykład 1: stopy kwartalne 4%, 6%, 5%, 6% (zestaw "Przeciętna stopa", zad. 2)
> | Kapitalizacja | Wzór | Wynik |
> |---|---|---|
> | prosta | `(0,04+0,06+0,05+0,06)/4` | 5,25% |
> | złożona z dołu | `(1,04*1,06*1,05*1,06)^(1/4) - 1` | 5,247% |
> | złożona z góry | `1 - (0,96*0,94*0,95*0,94)^(1/4)` | 5,254% |

> [!example] Przykład 2: zmienne stopy w roku, kapitalizacja kwartalna (zad. 3 próbnego kolokwium, równanie)
> Przeciętna kwartalna stopa przy 3,5 roku (14 kwartałów) wynosi 2,5%. Rok 1: `r1` szukana, rok 2: 8%, następne 3 kwartały: 9%, reszta (3 kwartały): 11%.
>
> `(1+0,025)^14 = (1+r1/4)^4 * 1,02^4 * 1,0225^3 * 1,0275^3`
>
> Potem: podziel L (`1,025^14`) przez trzy znane czynniki, weź `^(1/4)`, odejmij 1, pomnóż przez 4. Wynik sprawdź z kluczem zestawu.

> [!warning] Pułapki
> 1. Stopa roczna przy kapitalizacji kwartalnej to `r/4` za kwartał, a odcinek 0,75 roku to 3 kwartały. Nie wolno wstawić 0,75 jako wykładnika przy stopie rocznej.
> 2. Czynniki mnoży się, nie dodaje (poza kapitalizacją prostą, tam jest średnia ważona).
> 3. Stopa kwartalna do pierwiastka stopnia liczby **kwartałów**, nie lat.
> 4. Przy kapitalizacji ciągłej stopy procentowe najpierw zamień na `delta_i = LN(1 + r_i)`.
> 5. Szukana stopa roczna nominalna: na końcu pomnóż stopę kwartalną przez 4.

> [!info]- Zestaw "Przeciętna stopa", zad. 3: konto 800 zł, 4 lata (rozwiń)
> Odcinki: 0,5 roku (1,1%), 10 miesięcy = 10/12 roku (1%), 1 rok i 7 miesięcy = 19/12 roku (0,9%), reszta = 4 minus suma = 13/12 roku (1,1%).
> | Kapitalizacja | Przeciętna stopa | Stan konta po 4 latach |
> |---|---|---|
> | prosta | 1% | 832 zł |
> | złożona miesięczna | 1% | 832,63 zł |
> | ciągła | `delta_sr` = 0,00995 | 832,48 zł |

> [!question] Inflacja z tej samej zasady (wyprowadzone, jeszcze nie z wykładu)
> Zadanie 7 próbnego kolokwium to to samo składanie czynników (wzory do potwierdzenia z wykładem):
> - stopa za dłuższy okres z przeciętnej krótszego: `(1 + i)^k - 1` (np. miesięczna na kwartalną: `k = 3`)
> - roczna z czterech kwartałów: `(1+i1)(1+i2)(1+i3)(1+i4) - 1`
> - przeciętna kwartalna: `((1+i1)(1+i2)(1+i3)(1+i4))^(1/4) - 1`
>
> Stopa realna (inflacja a stopa nominalna): wzoru brak w materiałach.

## Zobacz też
[[Procent złożony]], [[Efektywna i równoważna stopa procentowa]], [[Wzory do kolokwium]]
