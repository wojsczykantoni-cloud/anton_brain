---
tags: [studia, R]
---
# Podstawy i wektory
Wroc do [[00 R - spis]].

## Zmienne
```r
rm(list = ls())          # wyczysc pamiec (na poczatku skryptu)
dochody <- 5800
wydatki <- 1800 + 200
dochody - wydatki -> zostaje
ls()                     # lista zmiennych
rm(wydatki)              # usun jedna
```
- Nazwa nie moze zaczynac sie od cyfry ani `_`. R rozroznia wielkosc liter.

## Liczenie i zaokraglanie
```r
12^2; 12 %% 5; sqrt(16); abs(-3); choose(10, 2)
round(x, 3)   # do 3 miejsc
trunc(x)      # ucina
ceiling(x)    # w gore
floor(x)      # w dol
```

## Ciagi
```r
seq(1, 10, 2)                 # od, do, krok
seq(1, 9, length = 5)         # zadana liczba elementow
rep(c(1,2,3), 2)              # 1 2 3 1 2 3
rep(c(1,2,3), each = 2)       # 1 1 2 2 3 3
```

## Wybieranie z wektora
```r
x[2]  x[1:3]  x[c(1,4)]  x[-2]  x[-c(1,4)]  x[length(x)]
x[x > 5]                      # maskowanie
x[x > 4 & x < 10]             # & i, | lub
any(x < 0)  all(x > 2)
```

## Losowanie
```r
sample(1:12, 7)                                   # bez powtorzen
sample(1:6, 10, replace = TRUE)                   # z powtorzeniami
sample(c(1,2,3,4), 8, replace = TRUE, prob = c(0.3,0.2,0.4,0.1))
```
- Wiecej elementow niz pula + brak `replace = TRUE` = blad.
