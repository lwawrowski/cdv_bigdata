library(tidyverse)
library(readxl)

bank <- read_excel("data/bank.xlsx", guess_max = 50000)

glimpse(bank)

# filtrowanie

bank_wiek60 <- bank |> 
  filter(wiek > 60)

bank_wiek60_hipoteka <- bank |> 
  filter(wiek > 60, hipoteka == tolower("TAK"))

bank_bez_brakow <- bank |> 
  filter(!is.na(praca))

bank_wyksztalcenie <- bank |> 
  filter(wykszt == "srednie" | wykszt == "wyzsze")

bank_wyksztalcenie <- bank |> 
  filter(wykszt %in% c("srednie","wyzsze"))

# zadanie

filmy <- read_csv("data/filmy.csv")

glimpse(filmy)

# komedie = 848
filmy |> 
  filter(gatunek=="Comedy")

# 68
filmy_rok2000_ocena8 <- filmy |> 
  filter(rok > 2000, ocena >= 8)

# 50
filmy_czas150 <- filmy |> 
  filter(gatunek %in% c("Crime", "Drama"), czas_trwania > 150)

filmy_nolan <- filmy |> 
  filter(rezyser == "Christopher Nolan") |> 
  arrange(desc(ocena)) |> 
  select(tytul, gatunek, rok, ocena)

# mutate

bank <- bank |> 
  mutate(hipoteka=tolower(hipoteka),
         saldo_tys=saldo/1000,
         wiek40=if_else(condition = wiek < 40, true = "wiek<40", false = "wiek>=40"),
         grupy_wieku=case_when(
           wiek < 30 ~ "do 30",
           wiek < 50 ~ "30-50",
           .default = "50+"
         ))

bank |> slice_max(saldo, n = 3, with_ties = FALSE)

# summarise

bank |> 
  summarise(liczebnosc=n(),
            srednie_saldo=mean(saldo),
            mediana_wieku=median(wiek),
            max_czas=max(czas))

bank |> 
  summarise(liczebnosc=n(),
            srednie_saldo=mean(saldo),
            mediana_wieku=median(wiek),
            max_czas=max(czas),
            .by = wykszt)

bank |> 
  summarise(liczebnosc=n(),
            srednie_saldo=mean(saldo),
            mediana_wieku=median(wiek),
            max_czas=max(czas),
            .by = c(wykszt, hipoteka)) |> 
  arrange(desc(srednie_saldo))

bank |> 
  count(hipoteka, grupy_wieku)

# łączenie danych

zawody <- read_csv("data/zawody.csv")

bank_zawody <- left_join(bank, zawody, by = join_by(praca == praca))

# zadanie

gatunki <- read_csv("data/gatunki.csv")

filmy_gatunki <- left_join(filmy, gatunki)

# 5 filmów
filmy_na <- filmy_gatunki |> 
  filter(is.na(gatunek_pl))

anti_join(filmy, gatunki)

filmy_gatunki |> 
  count(gatunek_pl, sort = TRUE)

anti_join(gatunki, filmy)

# tabele przestawne

bank_wide <- bank |> 
  count(wykszt, hipoteka) |> 
  pivot_wider(values_from = n, names_from = hipoteka, names_prefix = "hipoteka_")

bank_wide |> 
  pivot_longer(-wykszt)

bank_long <- bank_wide |> 
  pivot_longer(hipoteka_nie:hipoteka_tak)

write_csv2(bank, "data/bank_nowy.csv", na = "")

# gemini

glimpse(bank_zawody)

bank_zawody |>
  # Liczymy statystyki dla każdego zawodu (zmienna 'praca')
  filter(!is.na(zawod)) |> 
  summarise(
    liczba_klientow = n(),
    sukcesy = sum(wynik == "tak", na.rm = TRUE),
    skutecznosc_proc = mean(wynik == "tak", na.rm = TRUE) * 100,
    .by = zawod
  ) |>
  # Sortujemy od zawodów z najwyższą skutecznością kampanii
  arrange(desc(skutecznosc_proc))

# zadanie

glimpse(filmy)

library(tidyverse)

# 1. Reżyser z min. 8 filmami i najwyższą średnią oceną
filmy |>
  summarise(
    liczba_filmow = n(),
    srednia_ocena = mean(ocena, na.rm = TRUE),
    .by = rezyser
  ) |>
  filter(liczba_filmow >= 8) |>
  slice_max(srednia_ocena, n = 1)

# 2. Top 3 filmy z budżetem min. 1 mln USD i najwyższym zwrotem (przychód / budżet)
filmy |>
  filter(budzet >= 1e6) |>
  mutate(zwrot = przychod / budzet) |>
  slice_max(zwrot, n = 3) |>
  select(tytul, rok, budzet, przychod, zwrot)

# 3. Porównanie średniej oceny filmów z budżetem od 100 mln USD z pozostałymi
filmy |>
  mutate(wysoki_budzet = budzet >= 100e6) |>
  summarise(
    liczba_filmow = n(),
    srednia_ocena = mean(ocena, na.rm = TRUE),
    .by = wysoki_budzet
  )
