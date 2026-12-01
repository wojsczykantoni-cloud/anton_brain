---
tags: [studia, R]
---
# Bledy i pulapki
Wroc do [[00 R - spis]].

| Komunikat / objaw | Przyczyna | Co zrobic |
|---|---|---|
| `+` w konsoli | niedomkniety nawias lub cudzyslow | **Esc**, popraw, uruchom |
| `could not find function` | literowka w nazwie funkcji (`celling`) | sprawdz pisownie |
| `unused argument` | literowka w nazwie argumentu (`repalce`) | sprawdz pisownie |
| `object 'x' not found` | brak cudzyslowu lub element listy bez listy | `"tekst"`, `lista$element` |
| `NA` w factorze | wpisano kategorie spoza `levels` | uzyj dokladnie istniejacej |
| `cannot take a sample larger than the population` | za duzo elementow bez powtorzen | `replace = TRUE` |
| `figure margins too large` | za male okno wykresow | powieksz Plots, `dev.off()` |
| lista wspolnych zmiennych zasmiecona | stare zmienne z poprzednich sesji | `rm(list = ls())` |

## Bledy z probnego kolokwium (27/35)
1. Nie dokonczone polecenie: "same nazwy" (kolumna po przecinku), "z punktami" (`type = "b"`), "bez spacji" (`sep = ""`), "wyswietl ramke" (dopisz nazwe).
2. `M[M > 6] <- "0"` zamienia cala macierz na tekst. Liczby bez cudzyslowu.
3. `if (x %% 2)` bez `== 0`.
4. `table(ocena)`, a nie `table(ocena$factor)`. `$` tylko dla kolumn ramki i elementow listy.
5. `if` na kolumnie nie dziala, uzyj `ifelse`. W petli warunek dotyczy `i`.
6. Pisownia wartosci: `"Gdansk"` to nie `'gdansk'`.
