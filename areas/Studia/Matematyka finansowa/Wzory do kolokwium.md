---
type: notatka
tags: [studia, matematyka-finansowa, wzory, kolokwium]
project: ["[[Matematyka finansowa]]"]
people: []
created: 2026-11-02
---
# Wzory do kolokwium
Podsumowanie wszystkich wzorów z [[Matematyka finansowa]]. Kolokwium: 4.11.2026, 4 krótkie zadania, wzory dozwolone.
Oznaczenia: K0 - kapitał początkowy, Kn - wartość końcowa, n - czas w latach, r - stopa procentowa, d - stopa dyskontowa, m - liczba kapitalizacji w roku, I = Kn - K0 - odsetki.

## 1. Rachunek czasu
Szczegóły: [[Rachunek czasu]]
| Reguła | N (liczba lat) |
|---|---|
| dokładna | dokładna liczba dni / rzeczywista liczba dni w roku |
| księgowa | dokładna liczba dni / 365 |
| przybliżona | przybliżona liczba dni / 365 |
| bankowa | dokładna liczba dni / 360 |
| zwykła | przybliżona liczba dni / 360 |

- Dokładna liczba dni = data końcowa - data początkowa (Excel: zwykłe odejmowanie).
- Przybliżona liczba dni = funkcja DNI.360.

## 2. Oprocentowanie proste
Szczegóły: [[Procent prosty]]
- z dołu: Kn = K0*(1 + n*r)
- z góry: Kn = K0*(1 - n*d)^(-1)
- r = (Kn - K0)/(n*K0)
- d = (Kn - K0)/(n*Kn)

## 3. Oprocentowanie złożone
Szczegóły: [[Procent złożony]] (w tym kapitalizacja ciągła)
| Kapitalizacja | z dołu | z góry |
|---|---|---|
| zgodna | Kn = K0*(1+r)^n | Kn = K0*(1-d)^(-n) |
| w podokresach | Kn = K0*(1+r/m)^(m*n) | Kn = K0*(1-d/m)^(-m*n) |
| w nadokresach | K(n/m) = K0*(1+m*r)^(n/m) | K(n/m) = K0*(1-m*d)^(-n/m) |
| ciągła | Kt = K0*e^(delta*t) | |

Przekształcenia:
- r = (Kn/K0)^(1/n) - 1
- r (podokresy) = m*((Kn/K0)^(1/(m*n)) - 1)
- d = 1 - (K0/Kn)^(1/n)
- n = LOG(Kn/K0; 1+r) (Excel), czyli log o podstawie (1+r) z Kn/K0
- K0 = Kn*(1+r)^(-n)

## 4. Stopa efektywna i równoważna
Szczegóły i przykłady: [[Efektywna i równoważna stopa procentowa]]. Efektywna = rzeczywista stopa roczna. Dyskontowa d jest z góry (ujemny wykładnik).

Efektywna stopa procentowa ref:
| Dane | ref |
|---|---|
| nominalna r, m razy w roku | (1 + r/m)^m - 1 |
| nominalna dyskontowa d, m razy w roku | (1 - d/m)^(-m) - 1 |
| nominalna r, co m lat (nadokresy) | (1 + m*r)^(1/m) - 1 |
| nominalna d, co m lat (nadokresy) | (1 - m*d)^(-1/m) - 1 |
| ciągła, delta | EXP(delta) - 1 |
| roczna kapitalizacja | ref = r, dla d: d/(1 - d) |

Efektywna stopa dyskontowa def:
- nominalna d, m razy w roku: def = 1 - (1 - d/m)^m
- nominalna d, nadokresy: def = 1 - (1 - m*d)^(1/m)
- roczna kapitalizacja: def = d
- z ref: def = ref/(1 + ref)

Proste (stopa w n-tym okresie): ref(n) = r/(1 + (n-1)*r), def(n) = d/(1 - (n-1)*d)

Równoważna: proste r = d/(1 - n*d), d = r/(1 + n*r). Złożone (roczna kap.) r = d/(1 - d), d = r/(1 + r).

Odwrotnie: r = m*((1 + ref)^(1/m) - 1), d = m*(1 - (1 - def)^(1/m)), delta = LN(1 + ref).

## 5. Renty
Szczegóły: [[Renty]]. R - rata, r - stopa za okres raty, n - liczba rat, W0 - wartość początkowa, Wn - wartość końcowa, d = r/(1+r).
| | z dołu | z góry |
|---|---|---|
| wartość końcowa Wn | R*((1+r)^n - 1)/r | R*(1+r)*((1+r)^n - 1)/r |
| wartość początkowa W0 | R*(1-(1+r)^(-n))/r | R*(1+r)*(1-(1+r)^(-n))/r |
| wieczysta, W0 | R/r | R*(1+r)/r = R/d |

Szukane:
- rata z W0 (z dołu): R = W0*r/(1-(1+r)^(-n))
- n z W0 (z dołu): n = -LN(1 - W0*r/R)/LN(1+r)
- n z Wn (z góry): n = LN(1 + Wn*r/(R*(1+r)))/LN(1+r)
- najwyższa rata renty wieczystej (z dołu): R = W0*r
- stan funduszu po n wypłatach: En = E*(1+r)^n - Wn renty

Renta uogólniona (rata różna od okresu stopy): r* = r/m (podokresy) lub m*r (nadokresy), potem
- rata rzadsza niż kapitalizacja: r_ef = (1+r*)^l - 1 (l - kapitalizacji w okresie raty)
- rata częstsza niż kapitalizacja: r_ef = (1+r*)^(1/l) - 1 (l - rat w okresie kapitalizacji)

Renta wieczysta z kapitału K: z dołu R = K*r_ef, z góry R = K*r_ef/(1+r_ef).
Renta bezterminowa cykliczna (co k lat): W0 = (P1*v + ... + Pk*v^k)/(1 - v^k), v = 1/(1+i).

## 6. Stopa nominalna i realna
Do uzupełnienia: wzoru nie było w materiałach (wpisz z zajęć).

## 7. Pułapki i kolejność działań
1. Najpierw okres: daty na n (reguła z polecenia), potem sprawdź jednostkę stopy (rok, półrocze, miesiąc).
2. Z dołu (r) czy z góry (d)? To inny wzór.
3. Kapitalizacja częstsza niż roczna: m w wykładniku, r/m w nawiasie.
4. Zmiana stopy lub wpłata w trakcie: licz etapami, wartość końcowa etapu to kapitał początkowy następnego.
5. Szukasz r: Kn/K0; szukasz d: K0/Kn (odwrotnie). Potem pierwiastek.
6. Odsetki skumulowane = Kn - suma wpłat. Wypłata pomniejsza kapitał w momencie wypłaty.
7. Stopa jako ułamek (3,5% = 0,035). Zaokrąglaj dopiero na końcu.
8. Renta: stopa musi być za okres raty. Wypłaty na koniec okresu to renta z dołu, z góry = wzór z dołu * (1+r).
9. Stan funduszu = E*(1+r)^n - Wn renty, nie E - n*R.

PDF do wydruku: "Wzory - Matematyka finansowa.pdf" (wrzuć obok tej notatki).
