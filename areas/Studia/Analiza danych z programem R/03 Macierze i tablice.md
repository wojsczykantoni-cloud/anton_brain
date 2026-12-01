---
tags: [studia, R]
---
# Macierze i tablice
Wroc do [[00 R - spis]].

## Tworzenie
```r
cbind(a, b)    # kolumnami
rbind(a, b)    # wierszami
matrix(1:12, nrow = 3, ncol = 4)                # wypelnia kolumnami
matrix(1:12, nrow = 3, ncol = 4, byrow = TRUE)  # wierszami
diag(3)  diag(c(4,3,2,1))
dim(m)  nrow(m)  ncol(m)
```

## Adres [wiersz, kolumna]
```r
m[2, 3]   m[2, ]   m[, 3]   m[2, c(1,3,4)]   m[-3, -2]
m[2, 4] <- 0
m[m >= 4]                         # wektor, czytany kolumnami
m[m < 10 & m > 0] <- 99           # liczby BEZ cudzyslowu
```

## Dzialania
```r
A + B   A - B
A * B       # element po elemencie
A %*% B     # mnozenie macierzowe (wiersze x kolumny)
t(B)  det(A)  solve(A)  sum(B)
apply(B, 2, sum)    # 1 = wiersze, 2 = kolumny
apply(B, 1, mean)
```

## Tablica (array): [wiersz, kolumna, warstwa]
```r
tab <- array(1:24, dim = c(3, 4, 2))
tab[2, 3, 1]   tab[, , 1]   tab[-1, , ]
apply(tab, 3, sum)    # 3 = warstwy
```
