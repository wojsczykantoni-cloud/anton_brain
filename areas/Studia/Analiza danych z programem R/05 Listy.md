---
tags: [studia, R]
---
# Listy
Wroc do [[00 R - spis]].

```r
klient <- list(imie = "Marta", wiek = 34,
               zakupy = c(120, 85, 240), miasto = "Gdansk")
str(klient)
klient$wiek              # zawartosc
klient[["wiek"]]         # zawartosc
klient[2]                # lista z 1 elementem (class "list")
klient[[2]]              # sama wartosc (class "numeric")
klient$zakupy[3]         # element wektora w liscie
mean(klient$zakupy)
klient$miasto <- "Krakow"      # zmiana
klient$zakupy[4] <- 60
klient$email <- "a@b.pl"       # dodanie
klient$wiek <- NULL            # usuniecie
names(klient)
lapply(klient, class)
```
- Elementy listy czytasz przez liste: `produkt$ceny_hist`, nie samo `ceny_hist`.
- Wartosci tekstowe pisz dokladnie jak w poleceniu (np. `"Gdansk"`).
