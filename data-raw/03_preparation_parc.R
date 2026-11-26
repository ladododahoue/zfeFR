# 03_preparation_parc.R
# Garde les voitures des particuliers et met le parc au format long (commune × année)

library(data.table)
library(dplyr)
library(tidyr)
library(stringr)

parc_brut <- fread("data/raw/sdes/parc_vehicules_communes.csv",
                   colClasses = "character", encoding = "UTF-8")

# Vérification : quelles catégories dans chaque groupe ?
cat("\n-- Groupes et catégories --\n")
print(parc_brut |> count(GROUPE, CATEGORIE))

# Filtre : voitures particulières des particuliers, commune connue
# Filtre : voitures particulières des particuliers, commune connue
parc_vp <- parc_brut |>
  filter(CATEGORIE == "VP",
         STATUT_UTILISATEUR == "Particulier",
         COMMUNE_CODE != "00000") |>
  pivot_longer(starts_with("PARC_"), names_to = "annee", values_to = "nb_vehicules") |>
  mutate(annee        = as.integer(str_remove(annee, "PARC_")),
         nb_vehicules = as.numeric(nb_vehicules),
         code_commune = str_pad(COMMUNE_CODE, 5, pad = "0"),
         # Arrondissements regroupés sous le code de la ville
         code_commune = case_when(
           str_detect(code_commune, "^751(0[1-9]|1[0-9]|20)$") ~ "75056",   # Paris
           str_detect(code_commune, "^6938[1-9]$")             ~ "69123",   # Lyon
           str_detect(code_commune, "^132(0[1-9]|1[0-6])$")    ~ "13055",   # Marseille
           TRUE ~ code_commune)) |>
  group_by(code_commune, annee, carburant = CARBURANT, critair = CRIT_AIR) |>
  summarise(nb_vehicules = sum(nb_vehicules, na.rm = TRUE), .groups = "drop")

# Vérifications
cat("\n-- Codes communes qui n'ont pas 5 caractères --\n")
print(parc_vp |> filter(nchar(code_commune) != 5) |> distinct(code_commune))

cat("\n-- Total national par année (en millions) --\n")
print(parc_vp |> group_by(annee) |>
        summarise(millions = round(sum(nb_vehicules, na.rm = TRUE) / 1e6, 1),
                  nb_communes = n_distinct(code_commune)))

cat("\n-- Répartition par Crit'Air en 2025 (%) --\n")
print(parc_vp |> filter(annee == 2025) |> group_by(critair) |>
        summarise(n = sum(nb_vehicules, na.rm = TRUE)) |>
        mutate(part = round(100 * n / sum(n), 1)))

saveRDS(parc_vp, "data/clean/parc_vp_particuliers.rds")

# Les communes ZFE sont-elles toutes dans le SDES ?
zfe_communes <- readRDS("data/clean/zfe_communes.rds")
codes_sdes   <- unique(parc_vp$code_commune)

cat("\n-- Communes ZFE absentes du SDES --\n")
print(zfe_communes |> filter(!code_commune %in% codes_sdes) |>
        select(code_commune, nom_commune, zfe_id))

cat("\n-- Le SDES contient-il des arrondissements ? --\n")
print(intersect(codes_sdes, c("75056", "75101", "69123", "69381", "13055", "13201")))

