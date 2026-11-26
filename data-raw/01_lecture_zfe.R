# 01_lecture_zfe.R
# Lecture, nettoyage et vérification du référentiel ZFE (3 onglets)

library(readxl)
library(dplyr)
library(stringr)

fichier <- "data/raw/zfe/zfe_reference.xlsx"
excel_sheets(fichier)

# ---- Fonctions utiles ----

# Lit les différents formats de date : "1-juil.-19", "2025-01-01", ou une vraie date Excel
lire_date <- function(x) {
  x <- str_squish(str_to_lower(x))
  res <- as.Date(rep(NA_character_, length(x)))
  
  serie <- suppressWarnings(as.numeric(x))            # vraie date Excel
  ok <- !is.na(serie)
  res[ok] <- as.Date(serie[ok], origin = "1899-12-30")
  
  iso <- is.na(res) & coalesce(str_detect(x, "^\\d{4}[-/]\\d{2}[-/]\\d{2}$"), FALSE)   # AAAA-MM-JJ
  res[iso] <- as.Date(str_replace_all(x[iso], "/", "-"))
  
  mois <- c(janv = 1, fevr = 2, mars = 3, avr = 4, mai = 5, juin = 6,   # format français
            juil = 7, aout = 8, sept = 9, oct = 10, nov = 11, dec = 12)
  m <- str_match(x, "^(\\d{1,2})[- ]([a-zéèûô]+)\\.?[- ](\\d{2,4})$")
  fr <- is.na(res) & !is.na(m[, 1])
  if (any(fr)) {
    nom_mois <- chartr("éèûô", "eeuo", m[fr, 3])
    annee <- as.integer(m[fr, 4])
    annee <- ifelse(annee < 100, 2000 + annee, annee)
    res[fr] <- as.Date(sprintf("%d-%02d-%02d", annee, mois[nom_mois],
                               as.integer(m[fr, 2])), format = "%Y-%m-%d")
  }
  res
}

# Retire le ".0" qu'Excel ajoute parfois aux nombres lus comme texte
sans_point_zero <- function(x) str_remove(str_squish(x), "\\.0+$")

# Met les identifiants de ZFE sous une forme unique : "Saint-Etienne" -> "SAINT_ETIENNE"
normaliser_id <- function(x) {
  x <- str_to_upper(stringi::stri_trans_general(str_squish(x), "Latin-ASCII"))
  str_replace_all(x, "[^A-Z0-9]+", "_")
}

lire_onglet <- function(nom) {
  read_excel(fichier, sheet = nom, col_types = "text") |>
    rename_with(~ str_to_lower(str_squish(.x)))
}

# ---- 1. Onglet communes ----

communes <- lire_onglet("communes") |>
  filter(!is.na(code_commune)) |>
  mutate(
    code_commune      = str_pad(sans_point_zero(code_commune), 5, pad = "0"),
    nom_commune       = str_squish(nom_commune),
    zfe_id            = normaliser_id(zfe_id),
    zfe_nom           = str_squish(zfe_nom),
    source_id         = str_squish(source_id),
    date_entree_brute = date_entree,
    date_entree       = lire_date(date_entree)
  )

# ---- 2. Onglet zfe ----

zfe <- lire_onglet("zfe") |>
  filter(!is.na(zfe_id)) |>
  mutate(
    zfe_id             = normaliser_id(zfe_id),
    zfe_nom            = str_squish(zfe_nom),
    critair_seuil_2025 = sans_point_zero(critair_seuil_2025),
    statut             = str_to_upper(str_squish(statut)),
    etape              = str_to_lower(str_squish(etape)),
    date_debut         = lire_date(date_debut),
    source_id          = str_squish(source_id),
    commentaire        = str_squish(commentaire)
  )

# ---- 3. Onglet sources ----

sources <- lire_onglet("sources") |>
  filter(!is.na(source_id)) |>
  mutate(
    source_id         = str_squish(source_id),
    titre             = str_squish(titre),
    url               = str_squish(url),
    date_consultation = lire_date(date_consultation)
  )

# =====================================================================
# VÉRIFICATIONS : chaque bloc doit afficher "0 rows", sauf le résumé final
# =====================================================================

cat("\n===== ONGLET COMMUNES =====\n")
cat("\n-- C1. Dates non lues --\n")
print(communes |> filter(is.na(date_entree)) |> select(code_commune, nom_commune, date_entree_brute))
cat("\n-- C2. Communes en double --\n")
print(communes |> count(code_commune) |> filter(n > 1))
cat("\n-- C3. Codes communes qui n'ont pas 5 caractères --\n")
print(communes |> filter(nchar(code_commune) != 5) |> select(code_commune, nom_commune))
cat("\n-- C4. Dates hors période (avant 2015 ou après 2030) --\n")
print(communes |> filter(date_entree < as.Date("2015-01-01") | date_entree > as.Date("2030-12-31")) |>
        select(code_commune, nom_commune, date_entree))
cat("\n-- C5. Communes sans source --\n")
print(communes |> filter(is.na(source_id)) |> select(code_commune, nom_commune))

cat("\n===== ONGLET ZFE =====\n")
cat("\n-- Z1. Seuils non reconnus (attendus : NC, 5, 4, 3, 2, aucun) --\n")
print(zfe |> filter(!critair_seuil_2025 %in% c("NC", "5", "4", "3", "2", "aucun")) |>
        select(zfe_id, critair_seuil_2025, etape))
cat("\n-- Z2. Statuts non reconnus (attendus : TOUS, PRO, PAR) --\n")
print(zfe |> filter(!statut %in% c("TOUS", "PRO", "PAR")) |> select(zfe_id, statut))
cat("\n-- Z3. Étapes non reconnues (attendues : actuel, prevu) --\n")
print(zfe |> filter(!etape %in% c("actuel", "prevu")) |> select(zfe_id, etape))
cat("\n-- Z4. ZFE qui n'ont pas exactement une ligne 'actuel' --\n")
print(zfe |> group_by(zfe_id) |> summarise(nb_actuel = sum(etape == "actuel", na.rm = TRUE)) |>
        filter(nb_actuel != 1))
cat("\n-- Z5. Étapes prévues sans date --\n")
print(zfe |> filter(etape == "prevu", is.na(date_debut)) |> select(zfe_id, critair_seuil_2025))
cat("\n-- Z6. Lignes sans source --\n")
print(zfe |> filter(is.na(source_id)) |> select(zfe_id, etape))

cat("\n===== ONGLET SOURCES =====\n")
cat("\n-- S1. Codes de source en double --\n")
print(sources |> count(source_id) |> filter(n > 1))
cat("\n-- S2. Adresses qui ne commencent pas par http --\n")
print(sources |> filter(!str_detect(url, "^https?://")) |> select(source_id, url))

cat("\n===== COHÉRENCE ENTRE ONGLETS =====\n")
cat("\n-- X1. ZFE présentes dans 'communes' mais absentes de 'zfe' --\n")
print(anti_join(distinct(communes, zfe_id), distinct(zfe, zfe_id), by = "zfe_id"))
cat("\n-- X2. ZFE présentes dans 'zfe' mais sans aucune commune --\n")
print(anti_join(distinct(zfe, zfe_id), distinct(communes, zfe_id), by = "zfe_id"))
cat("\n-- X3. Codes de source utilisés mais absents de 'sources' --\n")
print(bind_rows(distinct(communes, source_id), distinct(zfe, source_id)) |>
        filter(!is.na(source_id)) |> distinct() |>
        anti_join(sources, by = "source_id"))

cat("\n===== RÉSUMÉ PAR ZFE =====\n")
communes |>
  group_by(zfe_id) |>
  summarise(nb_communes = n(),
            premiere_entree = min(date_entree, na.rm = TRUE),
            derniere_entree = max(date_entree, na.rm = TRUE), .groups = "drop") |>
  left_join(zfe |> filter(etape == "actuel") |> select(zfe_id, critair_seuil_2025, statut),
            by = "zfe_id") |>
  arrange(zfe_id) |>
  print(n = 30)

# ---- Sauvegarde ----

saveRDS(communes, "data/clean/zfe_communes.rds")
saveRDS(zfe,      "data/clean/zfe_calendrier.rds")
saveRDS(sources,  "data/clean/zfe_sources.rds")
write.csv(communes, "data/clean/zfe_communes.csv",   row.names = FALSE)
write.csv(zfe,      "data/clean/zfe_calendrier.csv", row.names = FALSE)
write.csv(sources,  "data/clean/zfe_sources.csv",    row.names = FALSE)