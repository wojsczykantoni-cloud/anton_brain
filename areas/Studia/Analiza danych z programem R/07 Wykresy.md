---
tags: [studia, R]
---
# Wykresy
Wroc do [[00 R - spis]].

## plot
```r
plot(x)                              # punkty
plot(x, type = "l")                  # linia
plot(x, type = "b")                  # punkty + linia
plot(x, col = "red", cex = 1.5, pch = 18, lwd = 2, lty = "dashed")
plot(x, y, xlab = "...", ylab = "...", main = "...")   # rozrzut
```

## Histogram i pudelkowy
```r
hist(trees$Height)
hist(trees$Height, breaks = 8, col = "blue", border = "yellow3")
hist(trees$Height, prob = TRUE)      # gestosc
boxplot(trees$Volume, col = "mistyrose3")
par(mfrow = c(1, 2))                 # 2 wykresy obok siebie
hist(trees$Volume)
boxplot(trees$Volume)
par(mfrow = c(1, 1))                 # rysuj MIEDZY dwoma par
```

## Kolumnowy, slupkowy, kolowy (najpierw table!)
```r
tab <- table(mtcars$cyl)             # table(WEKTOR)
barplot(tab, col = "red", main = "cylindry")
barplot(tab, horiz = TRUE)           # slupkowy (poziomy)
prop.table(tab)
pie(tab, labels = paste(names(tab), round(prop.table(tab) * 100, 1), "%"))
```
- Jesli zmienna jest sama wektorem (np. factor `ocena`): `table(ocena)`, bez `$`.
- Blad `figure margins too large` = powieksz panel Plots, `dev.off()`.
