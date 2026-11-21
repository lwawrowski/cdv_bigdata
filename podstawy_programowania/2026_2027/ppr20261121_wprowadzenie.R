# mój pierwszy komentarz

6 / 2 * (1 + 2) # działanie

# pierwsze funkcje ---------------------------------------------------------

Sys.sleep(time = 2)

log(x = 8, base = 2)
log(base = 2, x = 8)
log(8, 2)

log10(x = 100) + sqrt(121)

# tworzenie obiektów ----

wzrost <- 170
wzrost # wypisanie zawartości obiektu do konsoli

wzrost_metr <- wzrost / 100

# wektory ----

# wektor logiczny
ma_samochod <- c(TRUE, TRUE, FALSE, TRUE, FALSE, TRUE, TRUE)
ma_samochod <- c(T, T, F, T, F, T, T)
ma_samochod

# wektor liczbowy
dochod <- c(5000, 4000, 3000, 7500, 12000, 5000, 5234)

# wektor tekstowego
lektury <- c("Mikołajek", "Akademia Pana Kleksa", "Lalka", "Krzyżacy")

length(ma_samochod)

dochod <- c(dochod, 1234)
dochod

samochod_dochod <- c(TRUE, 1234)
samochod_dochod_lektura <- c(TRUE, 1234, "Lalka")

oceny_txt <- c('4', '5', '3', '5')
mean(oceny_txt)

oceny_num <- as.numeric(oceny_txt)
mean(oceny_num)

lotto <- 1:49
-10:10

# stałe wbudowane
pi
letters
LETTERS
month.name
month.abb

# indeksowanie wektora
month.name[3]

summary(dochod)
summary(ma_samochod)
summary(lektury)

sredni_dochod <- mean(x = dochod, na.rm = TRUE)

# ramka danych

df <- data.frame(
  plec    = c("m", "k", "k", "m", "k", "m", "m", "m"),
  wzrost  = c(173, 170, 163, 178, 169, 180, 175, NA),
  wydatki = c(1200, 2340, 1900, 890, 1010, 3099, 1478, 2030),
  pali    = c(TRUE, FALSE, FALSE, FALSE, TRUE, FALSE, NA, TRUE)
)
summary(df)
head(df)
str(df)

wydatki_df <- df[3]
df[1,3]
wydatki_vec <- df[,3]

df$wydatki

mean(df$wydatki)

# zbiór iris

summary(iris)

# Ile wynosi średnia długość płatka (Petal.Length) gatunku virginica?

iris_virginica <- iris[iris$Species == "virginica",]
mean(iris_virginica$Petal.Length)

# Ile kwiatów ma płatek dłuższy niż 5 cm?

nrow(iris[iris$Petal.Length > 5, ])

# wczytywanie pliku

irysy <- read.csv2(file = "data/iris_pl.csv")
summary(irysy)
