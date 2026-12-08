---
type: notatka
tags: [studia, matematyka-finansowa, dyskonto]
project: ["[[Matematyka finansowa]]"]
people: []
created: 2026-12-08
---
# Dyskonto
Część [[Matematyka finansowa]]. Dyskontowanie to liczenie, ile warta jest dziś kwota płatna w przyszłości (weksle, porównanie ofert).

Kolory: **niebieski** = co to jest, **turkusowy** = jak zrobić zadanie, **zielony** = wzór do użycia, **fioletowy** = przykład z liczbami, **pomarańczowy** = pułapka.

> [!info] Co jest czym
> - `Kn` - kwota płatna w przyszłości (np. nominał weksla), `K0` - jej wartość dziś
> - **Dyskonto** `D = Kn - K0` - o ile zmniejszamy kwotę
> - **Matematyczne**: liczone ze stopy procentowej `r`, `K0 = Kn/(1+r)^n`
> - **Handlowe** (weksle): liczone ze stopy dyskontowej `d`, bank odejmuje `Kn*n*d`
> - `n` - czas w latach (dla dni zwykle dni/360)

> [!tip] Jak zrobić zadanie
> 1. Jest stopa **procentowa** `r` ("stopa procentowa wynosi...") czy **dyskontowa** `d` ("bank stosuje stopę dyskontową", weksel)?
> 2. Sprowadź kwoty do tej samej daty (zwykle do dziś) i porównaj.
> 3. Stopa i `n` w tych samych jednostkach (stopa miesięczna, `n` w miesiącach).

> [!success] WZORY
> | Co | Wzór |
> |---|---|
> | wartość dziś, procent złożony | `K0 = Kn*(1+r)^(-n)` |
> | wartość dziś, procent prosty | `K0 = Kn/(1 + n*r)` |
> | dyskonto matematyczne | `Dm = Kn - K0` |
> | wartość dziś weksla (dyskonto handlowe) | `K0 = Kn*(1 - n*d)` |
> | dyskonto handlowe | `D = Kn*n*d`, `d = D/(Kn*n)` |
> | stopa przychodów banku (efektywna z `d`) | `r = d/(1 - n*d)` |
> | weksel z odsetkami prostymi, potem dyskontowany | `Kn = K*(1 + n*r)`, potem `K0 = Kn*(1 - n*d)` |
> | dyskonto matematyczne proste (z wykładu) | `D = Kn*n*r/(1 + n*r)` |
> | funkcja dyskonta handlowego | `d_H(n) = 1 - n*d`, czyli `K0 = Kn*d_H(n)` |
> | dyskonto złożone z góry | `K0 = Kn*(1 - d)^n` |

> [!example] Przykłady z liczbami (zestaw "Przeciętna stopa, dyskonto", zad. 4-10)
> | Zadanie | Podstawienie | Wynik |
> |---|---|---|
> | oferta 350 tys. teraz czy 357 tys. za 3 miesiące, 0,7% miesięcznie | `357/1,007^3` | 349,61 tys., czyli korzystniejsza oferta I (350 tys. teraz) |
> | weksel 15000 zł na 2 miesiące, `d` = 15%: stopa przychodów banku | `0,15/(1 - (2/12)*0,15)` | 15,38% |
> | dochód 55000 zł za 3 lata (po 1 roku produkcji, start za 2 lata), 10% | `55000/1,1^3` | 41322,31 |
> | mieszkanie warte 250 tys. za 4 lata, 20% | `250000/1,2^4` | 120563,27 |
> | dyskonto matematyczne 500 zł, 5 lat, 10%, procent prosty | `500 - 500/(1 + 5*0,1)` | 166,67 |
> | stopa dyskontowa, nominał 1000, wypłata 950, 30 dni | `(1000 - 950)/(1000*30/360)` | 0,6 (60%) |
> | weksel 3000 zł, 3 miesiące, procent prosty 16%, dyskonto 22% | `3000*(1 + 0,25*0,16) = 3120`, potem `3120*(1 - 0,25*0,22)` | 2948,40 |

> [!warning] Pułapki
> 1. Dyskonto handlowe (`d`) i matematyczne (`r`) to **dwa różne wzory**: `Kn*(1 - n*d)` kontra `Kn/(1 + n*r)`.
> 2. Zad. 8 w kluczu daje 166,67, czyli dyskonto matematyczne przy procencie **prostym**. Przy kapitalizacji złożonej: roczna 189,54, kwartalna 194,86, miesięczna 196,11. Potwierdź z wykładem, który wariant jest wymagany.
> 3. Weksel na 3 miesiące: `n = 3/12 = 0,25` roku.
> 4. Stopa przychodów banku jest wyższa niż `d`, bo bank dostaje odsetki od mniejszej kwoty.

> [!abstract] ŚCIĄGA: dyskonto
> | Temat | Wzór |
> |---|---|
> | Wartość dziś, złożone | `K0 = Kn*(1+r)^(-n)` |
> | Wartość dziś, proste | `K0 = Kn/(1 + n*r)` |
> | Dyskonto matematyczne | `Dm = Kn - K0`, proste `D = Kn*n*r/(1 + n*r)` |
> | Dyskonto handlowe (weksel) | `K0 = Kn*(1 - n*d)`, `D = Kn*n*d`, `d_H(n) = 1 - n*d` |
> | Dyskonto złożone z góry | `K0 = Kn*(1 - d)^n` |
> | Stopa przychodów banku | `r = d/(1 - n*d)` |
> | Weksel z odsetkami | `Kn = K*(1 + n*r)`, potem `K0 = Kn*(1 - n*d)` |

## Zobacz też
[[Procent prosty]], [[Procent złożony]], [[Efektywna i równoważna stopa procentowa]], [[Wzory do kolokwium]]
