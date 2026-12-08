---
type: notatka
tags: [studia, matematyka-finansowa, stopa-efektywna]
project: ["[[Matematyka finansowa]]"]
people: []
created: 2026-11-02
---
# Efektywna i równoważna stopa procentowa
Część [[Matematyka finansowa]]. Pozwala porównać oferty o różnej kapitalizacji.

Kolory w tej notatce: **niebieski** = co to jest, **turkusowy** = jak zrobić zadanie, **zielony** = wzór do użycia, **fioletowy** = przykład z liczbami, **pomarańczowy** = pułapka. Ramki ze znakiem minus (zwinięte) to dodatki, kliknij, żeby rozwinąć.

> [!info] Co jest czym
> - `r` - stopa **procentowa** (odsetki dolicza się na końcu okresu)
> - `d` - stopa **dyskontowa** (odsetki z góry, na początku okresu). Wzory z `d` mają ujemny wykładnik.
> - `m` - ile razy w roku jest kapitalizacja
> - `delta` - intensywność oprocentowania (kapitalizacja ciągła)
> - `ref` - **efektywna stopa**: o ile procent wzrośnie kapitał w ciągu **jednego roku**. To jej szukasz w zadaniach.
> - Stopa **nominalna** to ta z oferty ("6% w skali roku"). Efektywna to rzeczywista. Różnią się, gdy kapitalizacja jest częstsza niż raz w roku.

> [!tip] Jak zrobić zadanie (3 kroki)
> 1. Co jest podane: zwykła stopa `r`, stopa dyskontowa `d` czy `delta`?
> 2. Jak często kapitalizacja: `m` razy w roku, raz na `m` lat (np. dwuletnia) czy ciągła?
> 3. Weź wzór z zielonej ramki, podstaw. Stopy zapisuj jako ułamki (5% = 0,05).

> [!success] WZORY: efektywna stopa procentowa ref
> | Co dano | Wzór na ref |
> |---|---|
> | `r`, kapitalizacja `m` razy w roku | `(1 + r/m)^m - 1` |
> | `d`, kapitalizacja `m` razy w roku | `(1 - d/m)^(-m) - 1` |
> | `r`, kapitalizacja co `m` lat (dwuletnia: m = 2) | `(1 + m*r)^(1/m) - 1` |
> | `delta`, kapitalizacja ciągła | `EXP(delta) - 1` |
> | kapitalizacja raz w roku | `ref = r` |

> [!example] Przykłady z liczbami
> | Zadanie | Podstawienie | Wynik |
> |---|---|---|
> | nominalna 5%, kapitalizacja miesięczna | `(1 + 0,05/12)^12 - 1` | 5,12% |
> | ciągła, delta = 4,5% | `EXP(0,045) - 1` | 4,60% |
> | nominalna **dyskontowa** 5%, kapitalizacja kwartalna | `(1 - 0,05/4)^(-4) - 1` | 5,16% |
> | nominalna 6%, kapitalizacja dwuletnia | `(1 + 2*0,06)^(1/2) - 1` | 5,83% |

> [!info] Excel (polski): wpisz m i d w komórki i odwołuj się do nich
> Dla `m` w D40 i `d` w D41:
> - wzór `(1 - d/m)^(-m) - 1` to w Excelu `=(1-D41/D40)^(-D40)-1`
> - kapitalizacja ciągła: `=EXP(0,045)-1`
> - uwaga: `1-d/m` musi być w nawiasie, inaczej Excel liczy `d/m` osobno

> [!warning] Pułapki
> 1. Stopa dyskontowa `d` jest z góry: `(1 - d/m)^(-m)`, z minusem w nawiasie i minusem w wykładniku. Nie `(1 + d/m)^m`.
> 2. Nominalna 5% przy kapitalizacji kwartalnej to 1,25% za kwartał (`r/m`), nie 5%.
> 3. Kapitalizacja co `m` lat: `m` to liczba **lat**, jest w wykładniku `1/m`.
> 4. Efektywna jest zawsze roczna. Nominalna równa się efektywnej tylko przy kapitalizacji raz w roku.
> 5. Częstsza kapitalizacja daje wyższą efektywną niż nominalna.

> [!success]- Dodatkowe wzory (rozwiń): dyskontowa, proste, równoważna, odwrotnie
> **Efektywna stopa dyskontowa def**
> | Dane | def |
> |---|---|
> | `d`, `m` razy w roku | `1 - (1 - d/m)^m` |
> | `d`, co `m` lat | `1 - (1 - m*d)^(1/m)` |
> | `r`, `m` razy w roku | `1 - (1 + r/m)^(-m)` |
> | raz w roku | `def = d` |
>
> **Efektywna ref z `d` co `m` lat:** `(1 - m*d)^(-1/m) - 1`
>
> **Oprocentowanie proste (stopa w n-tym okresie):** `ref(n) = r/(1 + (n-1)*r)`, `def(n) = d/(1 - (n-1)*d)`
>
> **Stopa równoważna (r na d i odwrotnie)**
> | | r z d | d z r |
> |---|---|---|
> | proste (okres n) | `d/(1 - n*d)` | `r/(1 + n*r)` |
> | złożone, kapitalizacja roczna | `d/(1 - d)` | `r/(1 + r)` |
>
> **Odwrotnie (z efektywnej):**
> - nominalna r: `m*((1 + ref)^(1/m) - 1)`
> - nominalna d: `m*(1 - (1 - def)^(1/m))`
> - delta: `LN(1 + ref)`
>
> Przykłady: proste r = 10%, 3. rok: `0,10/(1 + 2*0,10)` = 8,33%. Efektywna 4,8%, kapitalizacja kwartalna, nominalna: `4*((1,048)^(1/4) - 1)` = 4,72%. Przy r = 10% (roczna kapitalizacja) równoważna d = `0,10/1,10` = 9,09%.

> [!info]- Typy zadań z zajęć 3 (rozwiń)
> - Efektywna stopa dla różnych kapitalizacji, także dyskontowych i 2-, 3-letnich (zad. 1)
> - Równoważna intensywność oprocentowania (zad. 2)
> - Nominalna stopa przy efektywnej 4,8% i kapitalizacji kwartalnej (zad. 3)
> - Czy dwie oferty są równoważne: półroczna 9% vs miesięczna 1,5% (zad. 4)
> - Ranking banków, także z kapitalizacją ciągłą (zad. 5)
> - Wybór najlepszego banku z kapitalizacją z dołu i z góry (zad. 6)
> - Zmiana kapitalizacji kwartalnej na półroczną lub miesięcznej na kwartalną, nowa stopa (zad. 7, 8)

> [!question] Do uzupełnienia
> - Stopa nominalna i realna (inflacja): wzoru brak w materiałach
> - Przeciętna stopa procentowa: zobacz [[Przeciętna stopa procentowa]]

> [!abstract] ŚCIĄGA: efektywna i równoważna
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

## Zobacz też
[[Procent złożony]], [[Wzory do kolokwium]]
