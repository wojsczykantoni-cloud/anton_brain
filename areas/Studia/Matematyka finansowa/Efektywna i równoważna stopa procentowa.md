---
type: notatka
tags: [studia, matematyka-finansowa, stopa-efektywna]
project: ["[[Matematyka finansowa]]"]
people: []
created: 2026-11-02
---
# Efektywna i równoważna stopa procentowa
Część [[Matematyka finansowa]]. Pozwala porównać oferty o różnej kapitalizacji.

## 1. O co chodzi
- **Nominalna** (r lub d): stopa podana w ofercie, roczna, bez uwzględnienia kapitalizacji. Np. "6% w skali roku, kapitalizacja kwartalna".
- **Efektywna** (ref lub def): rzeczywista roczna stopa. To roczna stopa, która przy kapitalizacji raz w roku daje ten sam wynik co oferta. Pytanie "efektywna stopa" = ile % wzrośnie kapitał w ciągu **jednego roku**: ref = (kapitał po roku)/(kapitał na początku) - 1.
- **Równoważna**: inna stopa dająca ten sam wynik, np. stopa dyskontowa d zamiast procentowej r.
- Oznaczenia: r - stopa procentowa (odsetki z dołu), d - stopa dyskontowa (z góry), m - liczba kapitalizacji w roku, delta - intensywność oprocentowania, ref - efektywna stopa procentowa, def - efektywna stopa dyskontowa.

## 2. Jak wybrać wzór (3 kroki)
1. Co jest podane: stopa procentowa r, **dyskontowa d** czy delta?
2. Jak często kapitalizacja: m razy w roku (podokresy), raz na m lat (nadokresy, np. dwuletnia) albo ciągła?
3. Weź wzór z tabeli 3 i podstaw. Stopy zapisuj jako ułamki (5% = 0,05).

## 3. Efektywna stopa procentowa ref (najczęstsze zadanie)
| Dane | ref |
|---|---|
| nominalna r, kapitalizacja m razy w roku | (1 + r/m)^m - 1 |
| nominalna dyskontowa d, kapitalizacja m razy w roku | (1 - d/m)^(-m) - 1 |
| nominalna r, kapitalizacja co m lat (nadokresy) | (1 + m*r)^(1/m) - 1 |
| nominalna d, kapitalizacja co m lat (nadokresy) | (1 - m*d)^(-1/m) - 1 |
| kapitalizacja ciągła, delta | EXP(delta) - 1 |
| kapitalizacja roczna (zgodna) | ref = r, a dla d: ref = d/(1 - d) |

W nadokresach m to liczba **lat** w okresie kapitalizacji (kapitalizacja dwuletnia: m = 2).

## 4. Efektywna stopa dyskontowa def
| Dane | def |
|---|---|
| nominalna d, kapitalizacja m razy w roku | 1 - (1 - d/m)^m |
| nominalna d, nadokresy | 1 - (1 - m*d)^(1/m) |
| nominalna r, m razy w roku | def = ref/(1 + ref), czyli 1 - (1 + r/m)^(-m) |
| kapitalizacja roczna (zgodna) | def = d |

## 5. Oprocentowanie proste (stopa w n-tym okresie lokaty)
- ref(n) = r/(1 + (n-1)*r)
- def(n) = d/(1 - (n-1)*d)

## 6. Stopa równoważna (r i d wymieniamy między sobą)
| | r z d | d z r |
|---|---|---|
| procent prosty (okres n) | r = d/(1 - n*d) | d = r/(1 + n*r) |
| procent złożony, kapitalizacja roczna | r = d/(1 - d) | d = r/(1 + r) |

## 7. Odwrotnie (z efektywnej na inne)
- nominalna r z efektywnej: r = m*((1 + ref)^(1/m) - 1)
- nominalna d z efektywnej: d = m*(1 - (1 - def)^(1/m))
- intensywność z efektywnej: delta = LN(1 + ref)

## 8. Przykłady z liczbami
| Zadanie | Wzór | Wynik |
|---|---|---|
| nominalna 5%, kapitalizacja miesięczna | (1 + 0,05/12)^12 - 1 | 5,12% |
| kapitalizacja ciągła, delta = 4,5% | EXP(0,045) - 1 | 4,60% |
| nominalna dyskontowa 5%, kapitalizacja kwartalna | (1 - 0,05/4)^(-4) - 1 | 5,16% |
| nominalna 6%, kapitalizacja dwuletnia (m = 2) | (1 + 2*0,06)^(1/2) - 1 | 5,83% |
| proste, r = 10%, stopa w 3. roku | 0,10/(1 + 2*0,10) | 8,33% |
| efektywna 4,8%, kapitalizacja kwartalna: nominalna | 4*((1,048)^(1/4) - 1) | 4,72% |
| r = 10% (roczna kapitalizacja): d równoważna | 0,10/1,10 | 9,09% |

Excel (polski): `=(1+0,05/12)^12-1`, `=EXP(0,045)-1`, `=(1-0,05/4)^(-4)-1`, `=(1+2*0,06)^(1/2)-1`, `=LN(1,048)`.

## 9. Pułapki
1. Stopa dyskontowa d jest z góry. Wzór ma ujemny wykładnik: (1 - d/m)^(-m), nie (1 + d/m)^m.
2. Nominalna stopa 5% przy kapitalizacji kwartalnej to 1,25% za kwartał (r/m), nie 5%.
3. Nadokresy: m to liczba lat w okresie kapitalizacji, i to ono jest w wykładniku (1/m).
4. Efektywna jest zawsze roczna. Nominalna r jest równa efektywnej tylko przy kapitalizacji rocznej.
5. Kapitalizacja częstsza daje wyższą efektywną niż nominalna, rzadsza (nadokresy) niższą.

## 10. Typy zadań (zajęcia 3)
- Efektywna stopa dla różnych kapitalizacji, także dyskontowych i 2-, 3-letnich (zad. 1)
- Równoważna intensywność oprocentowania (zad. 2)
- Nominalna stopa przy efektywnej 4,8% i kapitalizacji kwartalnej (zad. 3)
- Czy dwie oferty są równoważne: półroczna 9% vs miesięczna 1,5% (zad. 4)
- Ranking banków, także z kapitalizacją ciągłą (zad. 5)
- Wybór najlepszego banku z kapitalizacją z dołu i z góry (zad. 6)
- Zmiana kapitalizacji kwartalnej na półroczną lub miesięcznej na kwartalną, nowa stopa (zad. 7, 8)

## Do uzupełnienia
- Stopa nominalna i realna (inflacja): wzoru brak w materiałach
- Przeciętna stopa procentowa: brak wzoru

## Zobacz też
[[Procent złożony]], [[Wzory do kolokwium]]
