---
tags: [studia, R]
---
# if, ifelse i petla for
Wroc do [[00 R - spis]].

## if (jedna wartosc)
```r
if (x < 10) {
  print("mniejsze")
} else if (x == 10) {
  print("rowne")
} else {
  print("wieksze")
}
```
- `else` w tej samej linii co zamykajace `}`.
- Parzystosc: `if (x %% 2 == 0)`. Bez `== 0` zle!

## ifelse (caly wektor lub kolumna)
```r
ifelse(y > 9, "duze", "male")
ifelse(y < 6, "niskie", ifelse(y <= 10, "srednie", "wysokie"))
df$opis <- ifelse(df$temp > 15, "cieplo", "chlodno")
```

## for
```r
for (i in c("a","b","c")) print(i)
for (i in 1:length(x)) print(x[i])

for (i in x) { if (i == "stop") break; print(i) }     # break konczy
for (i in x) { if (i <= 20) next; print(i) }          # next pomija

suma <- 0                       # licznik PRZED petla
for (i in 1:20) suma <- suma + i

iloczyn <- 1                    # dla iloczynu start = 1
for (i in 1:6) iloczyn <- iloczyn * i
```
- W warunku w petli uzywaj `i`, nie calego wektora.
