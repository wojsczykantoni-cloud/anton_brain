---
tags: [studia, R]
---
# Ramki danych
Wroc do [[00 R - spis]].

## Tworzenie i nazwy
```r
pracownicy <- data.frame(imie = c("Anna","Piotr","Ewa","Tomasz"),
                         wiek = c(25,41,33,29),
                         pensja = c(4200,7100,5600,4800),
                         etat = c(TRUE,TRUE,FALSE,TRUE))
colnames(pracownicy)
names(pracownicy)[3] <- "wynagrodzenie"          # jedna nazwa
names(pracownicy) <- c("a","b","c","d")          # wszystkie
rownames(pracownicy) <- paste("Prac.", 1:nrow(pracownicy))
sapply(pracownicy, class)
```

## Wybieranie
```r
r$wiek   r[, "wiek"]   r[2, ]   r[2, 3]   r["Prac. 2", ]
r[c(5, 20), "Species"]       # konkretne wiersze, jedna kolumna
head(r, 3)  tail(r, 3)  dim(r)
```

## Filtrowanie (przecinek po warunku!)
```r
r[r$wiek > 30, ]
r[r$etat == TRUE & r$pensja > 4500, ]
r[r$wiek < 30 | r$pensja > 7000, ]
r[r$wiek > 30, "imie"]                          # tylko nazwy
mean(r[r$etat == TRUE, "pensja"])
subset(r, wiek > 30 & etat == TRUE)             # bez $ i bez przecinka
mean(subset(iris, Species == "setosa")$Petal.Length)
```

## Modyfikacja
```r
r$premia <- r$pensja * 0.1               # nowa kolumna
r$kod <- substr(r$imie, 1, 3)
r[2, "pensja"] <- 7500                   # zmiana wartosci
r$pensja[3] <- 5000
r <- r[, -3]                             # usun 3. kolumne (zapisz <-)
r$premia <- NULL                         # usun po nazwie
irysy <- iris                            # KOPIA, cwicz na kopii
r$wielkosc <- ifelse(r$a > 5 | r$b > 2, "duzy", "maly")
```
Zbior `iris`: Sepal = kielich, Petal = platek, 150 wierszy, 5 kolumn.
