# data-raw/zfe.R
# Prépare les jeux de données du package zfeFR à partir du projet zfe-renouvellement

library(dplyr)
library(sf)

source_dir <- "~/Documents/zfe-renouvellement/data/clean"
stopifnot(dir.exists(source_dir))

# ---- Référentiel ----
zfe_communes <- readRDS(file.path(source_dir, "zfe_communes.rds")) |>
  select(code_commune, nom_commune, zfe_id, zfe_nom, date_entree, source_id) |>
  arrange(zfe_id, code_commune)

zfe_calendrier <- readRDS(file.path(source_dir, "zfe_calendrier.rds")) |>
  rename(critair_seuil = critair_seuil_2025) |>
  select(zfe_id, zfe_nom, etape, critair_seuil, statut, date_debut, source_id, commentaire) |>
  arrange(zfe_id, etape, date_debut)

zfe_sources <- readRDS(file.path(source_dir, "zfe_sources.rds")) |>
  select(source_id, titre, url, date_consultation)

# ---- Panel commune × année ----
panel_communes <- readRDS(file.path(source_dir, "panel_communes.rds")) |>
  select(code_commune, annee, nb_total, nb_vieilles, part_vieilles,
         zfe_id, groupe, annee_traitement, traitee) |>
  arrange(code_commune, annee)

# ---- Contours (IGN, Admin Express) ----
zfe_communes_sf <- readRDS(file.path(source_dir, "zfe_communes_sf.rds"))
zfe_contours    <- readRDS(file.path(source_dir, "zfe_contours.rds"))

# ---- Contrôles : le script s'arrête si l'un d'eux échoue ----
stopifnot(
  !anyDuplicated(zfe_communes$code_commune),
  all(nchar(zfe_communes$code_commune) == 5),
  all(zfe_calendrier$zfe_id %in% zfe_communes$zfe_id),
  all(zfe_calendrier$source_id %in% zfe_sources$source_id),
  !any(grepl("\\(", zfe_communes$nom_commune)),
  !anyDuplicated(panel_communes[c("code_commune", "annee")]),
  nrow(zfe_communes_sf) == nrow(zfe_communes),
  nrow(zfe_contours) == 25
)

# ---- Enregistrement dans le package ----
usethis::use_data(zfe_communes, zfe_calendrier, zfe_sources, panel_communes,
                  zfe_communes_sf, zfe_contours,
                  overwrite = TRUE, compress = "xz")
