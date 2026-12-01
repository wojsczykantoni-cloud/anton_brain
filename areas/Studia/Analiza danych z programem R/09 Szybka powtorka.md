---
tags: [studia, R, sciaga]
---
# Szybka powtorka (10-15 minut przed kolokwium)
Spis: [[00 R - spis]]. Bledy: [[08 Bledy i pulapki]].

## Checklista przed wyslaniem KAZDEGO zadania
- [ ] Zrobilem KAZDY punkt polecenia (wyswietlenie wyniku, kolor, typ wykresu, `sep`)
- [ ] Liczby bez cudzyslowu, tekst w cudzyslowie, pisownia jak w poleceniu
- [ ] Nawiasy domkniete (`+` w konsoli = Esc)
- [ ] Wynik zapisany przez `<-`, jesli ma zostac

## Wzory (jedna linijka na temat)
| Temat | Wzor |
|---|---|
| zaokraglanie | `round(x,n)` `trunc` `ceiling` `floor` |
| ciagi | `seq(od,do,krok)` `rep(x,n)` `rep(x,each=n)` |
| wektor | `x[n]` `x[-n]` `x[a:b]` `x[x>5 & x<9]` `any` `all` `length` |
| losowanie | `sample(1:30,5)` `sample(x,8,replace=TRUE,prob=c(...))` |
| tekst | `nchar` `substr(t,5,10)` `sub` `gsub` `paste(...,sep="")` |
| factor | `factor(x,labels=c(...))` `levels` `summary` |
| macierz | `cbind` `rbind` `matrix(...,byrow=TRUE)` `m[w,k]` `m[m>6]<-0` |
| dzialania | `*` element, `%*%` macierzowe, `t` `det` `solve` `apply(m,2,sum)` |
| tablica | `array(1:24,dim=c(2,3,4))` `[w,k,warstwa]` `apply(tab,3,sum)` |
| ramka | `data.frame(a=...,b=...)` `r$a` `r[w,k]` `r[warunek, ]` `subset(r,warunek)` |
| modyfikacja | `r$nowa <- ...` `names(r)[2] <- "x"` `r[,-3]` `r$k <- NULL` |
| lista | `list(a=..)` `$` `[[ ]]` `$nowy <-` `$a <- NULL` |
| warunki | `if(x%%2==0){...}else{...}` `ifelse(war,"a","b")` |
| petla | `for(i in x){ if(..) next; if(..) break; ... }`, licznik przed petla |
| wykresy | `plot(x,type="b",col=,main=,xlab=,ylab=)` `hist(x,breaks=)` `boxplot(x)` |
| kat. wykresy | `t <- table(wektor)`, `barplot(t)` `barplot(t,horiz=TRUE)` `pie(t,labels=...)` |

## Szybka runda (odpowiedzi na dole)
1. Jak zrobic `1 1 2 2 3 3`?
2. Jak wyswietlic elementy wektora `v` wieksze od 5 i mniejsze od 9?
3. Jak zamienic wszystkie "kota" na "psa" w `t`?
4. Czym rozni sie `A * B` od `A %*% B`?
5. Jak policzyc sumy kolumn macierzy `m`?
6. Jak zrobic z `m` wszystkie elementy > 6 rowne 0?
7. Jak wyswietlic same nazwy (kolumna `nazwa`) wierszy ramki `d`, gdzie `cena > 12`?
8. Jak dodac kolumne `opis` z "duzy" gdy `a > 5`, inaczej "maly"?
9. Jak sprawdzic, czy `x` jest parzyste w `if`?
10. Jak usunac 3. kolumne ramki `d` na stale?
11. Jak narysowac wykres liniowy z punktami?
12. Jak zrobic wykres kolowy zmiennej `z` z procentami w podpisach?

## Odpowiedzi
1. `rep(1:3, each = 2)`
2. `v[v > 5 & v < 9]`
3. `gsub("kota", "psa", t)`
4. `*` mnozy element po elemencie, `%*%` to mnozenie macierzowe (wiersze x kolumny)
5. `apply(m, 2, sum)`
6. `m[m > 6] <- 0`
7. `d[d$cena > 12, "nazwa"]`
8. `d$opis <- ifelse(d$a > 5, "duzy", "maly")`
9. `if (x %% 2 == 0)`
10. `d <- d[, -3]`
11. `plot(x, type = "b")`
12. `tz <- table(z); pie(tz, labels = paste(names(tz), round(prop.table(tz)*100,1), "%"))`
