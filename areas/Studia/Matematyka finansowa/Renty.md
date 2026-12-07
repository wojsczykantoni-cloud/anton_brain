---
type: notatka
tags: [studia, matematyka-finansowa, renty]
project: ["[[Matematyka finansowa]]"]
people: []
created: 2026-12-07
---
# Renty
Część [[Matematyka finansowa]]. Renta to seria stałych płatności R co okres. **Z dołu** = rata na końcu okresu, **z góry** = na początku. Wzór z góry = wzór z dołu * (1+r).

Oznaczenia: R - rata, r - stopa za okres raty, n - liczba rat, W0 - wartość początkowa, Wn - wartość końcowa, E - kapitał funduszu, d = r/(1+r).

## 1. Wzory podstawowe
| | z dołu | z góry |
|---|---|---|
| wartość końcowa Wn | R*((1+r)^n - 1)/r | R*(1+r)*((1+r)^n - 1)/r |
| wartość początkowa W0 | R*(1-(1+r)^(-n))/r | R*(1+r)*(1-(1+r)^(-n))/r |
| wieczysta, W0 | R/r | R*(1+r)/r = R/d |

## 2. Szukana wielkość
| Szukane | Wzór |
|---|---|
| rata z W0 (z dołu) | R = W0*r/(1-(1+r)^(-n)) |
| rata z Wn (z dołu) | R = Wn*r/((1+r)^n - 1) |
| liczba rat z W0 (z dołu) | n = -LN(1 - W0*r/R)/LN(1+r) |
| liczba rat z Wn (z dołu) | n = LN(1 + Wn*r/R)/LN(1+r) |
| liczba rat z Wn (z góry) | n = LN(1 + Wn*r/(R*(1+r)))/LN(1+r) |
| najwyższa rata renty wieczystej (z dołu) | R = W0*r |

Dla renty z góry rata z Wn lub W0 to wynik wzoru z dołu podzielony przez (1+r).

## 3. Stan funduszu emerytalnego po n wypłatach
En = E*(1+r)^n - Wn renty

Wn renty bierzemy z dołu (wypłaty na koniec okresu) albo z góry (na początku).

## 4. Renta uogólniona (okres raty różny od okresu stopy)
Wzory z punktu 1 działają tylko, gdy stopa jest za okres raty. W przeciwnym razie:
1. Uzgodnij stopę z okresem kapitalizacji: r* = r/m (podokresy) lub r* = m*r (nadokresy).
2. Przelicz na okres raty:

| Sytuacja | Stopa za okres raty | l |
|---|---|---|
| okres raty = okres kapitalizacji | r* | - |
| rata rzadsza niż kapitalizacja | r_ef = (1+r*)^l - 1 | liczba okresów kapitalizacji w okresie raty |
| rata częstsza niż kapitalizacja | r_ef = (1+r*)^(1/l) - 1 | liczba rat w okresie kapitalizacji |

3. Zwykły wzór renty z r_ef, n liczone w okresach raty.

Przykłady:
- rata półroczna z dołu, kapitalizacja roczna 7%: r_ef = 1,07^(1/2) - 1
- rata półroczna z góry, kapitalizacja kwartalna 8%: r* = 0,02, r_ef = 1,02^2 - 1
- rata półroczna, kapitalizacja miesięczna 7,5%: r* = 0,075/12, r_ef = (1+r*)^6 - 1
- rata roczna, kapitalizacja miesięczna: r_ef = (1+r*)^12 - 1

## 5. Renta wieczysta z zgromadzonego kapitału K
Stopę r_ef policz za okres raty (punkt 4).
- z dołu: R = K*r_ef
- z góry: R = K*r_ef/(1+r_ef)

Przykład (zestaw 7, zad. 9): K = 254247,16, r kwartalna = 1,125%. Rata roczna z dołu 11635,64, z góry 11126,44. Kwartalna z dołu 2860,28, z góry 2828,46. Miesięczna z dołu 949,87, z góry 946,34.

## 6. Renta bezterminowa z płatnościami cyklicznymi (co k lat)
W0 = (P1*v + P2*v^2 + ... + Pk*v^k)/(1 - v^k), gdzie v = 1/(1+i), Pt - płatność na końcu roku t cyklu.

Przykład: płatności 1, 3, 5, 7 na końcu lat 1-4, powtarzane co 4 lata, i = 5%: W0 = 77,56 (odpowiedź D).

## 7. Zadania dwuetapowe
Najpierw policz kapitał docelowy, potem ratę, która go zbuduje.

Przykład (zestaw 7, zad. 8): opłaty 1200 zł z góry przez 6 semestrów, r = 2,75% za półrocze. Kapitał na początek studiów: 6735,10. Wkłady roczne z dołu przez 5 lat przy stopie (1,0275)^2 - 1: 1204,95.

## 8. Excel (polski, średniki)
- Wn: `=FV(r;n;-R;0;typ)`, typ 0 = z dołu, 1 = z góry
- rata: `=PMT(r;n;-W0)`
- liczba rat (z góry, z Wn): `=NPER(r;-R;0;Wn;1)`
- liczba rat (z dołu, z W0): `=NPER(r;R;-W0)`
- stan funduszu: `=FV(0,005;48;1000;-50000)` daje 9426,63

## 9. Przykłady z wynikami
| Zadanie | Wynik |
|---|---|
| R=400 z góry, r=1,5%, Wn=20000: ile wpłat | n = 37,16 (37 wpłat daje 19887,95, 38 daje 20592,27) |
| E=50000, r=0,5%, 48 wypłat po 1000 z dołu: stan funduszu | 9426,63 |
| ten sam fundusz, wypłaty przez 120 miesięcy: rata | 555,10 |
| ten sam fundusz, R=1000: liczba miesięcy | 57,68 |
| 3000 zł rocznie z dołu, 5 lat, 5,6% | Wn = 16776,74 |
| 200 zł rocznie, 4 lata, 7%: z dołu / z góry | 887,99 / 950,15 |
| 4000 zł rocznie z góry, 30 lat, 10% | Wn = 723773,70 |
| 100000 zł, r = 1,55% kwartalnie, wieczysta z dołu | R = 1550 |

## 10. Pułapki
1. Okres stopy musi pasować do okresu raty (rata miesięczna, stopa miesięczna). Jeśli nie, renta uogólniona (punkt 4).
2. Z góry to dodatkowy czynnik (1+r), nie inny wykładnik.
3. Wypłaty na koniec miesiąca to renta z dołu.
4. Stan funduszu = E*(1+r)^n - Wn renty. Nie E - n*R.
5. Przy n ułamkowym sprawdź sąsiednie liczby całkowite.
6. W zadaniach dwuetapowych kapitał z etapu 1 jest wartością docelową etapu 2.

## Typy zadań
Zestaw "Renty":
- Równoważność kapitałów, procent złożony z góry, d = 0,2 (zad. 1)
- Ciąg płatności dowolnych, procent prosty i złożony (zad. 2, 3; tabela płatności nie wklejona)
- Wartość przyszła wkładów z dołu i z góry (zad. 4, 5, 6)
- Liczba wpłat do kapitału docelowego (zad. 7)
- Fundusz emerytalny: stan po k wypłatach, rata, liczba rat (zad. 8)
- Najwyższa rata renty wieczystej (zad. 9)

Zestaw 7:
- Rata półroczna z dołu, kapitalizacja roczna (zad. 1)
- Liczba wpłat, rata miesięczna z góry, kapitalizacja roczna (zad. 2)
- Wpłata roczna z góry, kapitalizacja kwartalna, kiedy przekroczy kwotę (zad. 3)
- Wpłata półroczna z góry, kapitalizacja kwartalna (zad. 4)
- Cena na raty, kapitalizacja miesięczna i roczna (zad. 5)
- Wartość przyszła i teraźniejsza wkładów z góry, cztery warianty (zad. 6)
- Renta bezterminowa z płatnościami co 4 lata (zad. 7)
- Opłaty za studia i wkłady roczne z dołu (zad. 8)
- Renty wieczyste z kapitału, roczna, kwartalna, miesięczna (zad. 9)

## Zobacz też
[[Procent złożony]], [[Efektywna i równoważna stopa procentowa]], [[Wzory do kolokwium]]
