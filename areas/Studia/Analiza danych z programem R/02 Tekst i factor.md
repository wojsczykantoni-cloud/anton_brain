---
tags: [studia, R]
---
# Tekst, klasy i factor
Wroc do [[00 R - spis]].

## Klasy
```r
class(x)  is.numeric(x)  is.character(x)  is.logical(x)
c(12, 5, "Adam")        # wszystko staje sie tekstem
```

## Tekst
```r
nchar(t)                        # liczba znakow (spacje tez)
substr(t, 5, 10)                # znaki od 5 do 10
sub("kota", "psa", t)           # pierwsze wystapienie
gsub("kota", "psa", t)          # wszystkie
paste("Ala", "Adam")            # ze spacja
paste("Wynik:", 25, sep = "")   # bez spacji
```

## Factor (kategorie)
```r
poziom <- factor(c(1,2,3,2,1,1,3), labels = c("maly","sredni","duzy"))
levels(poziom)      # lista kategorii
summary(poziom)     # ile razy kazda
as.numeric(poziom)  # z powrotem numery
poziom[7] <- "maly" # tylko istniejaca kategoria, inaczej NA
```
