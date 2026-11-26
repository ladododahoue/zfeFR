# 06_contours.R
# Contours des communes en ZFE et contour de chaque ZFE
# Source : IGN, Admin Express (téléchargé avec le package happign)

library(dplyr)
library(stringr)
library(sf)
library(happign)

zfe_communes <- readRDS("data/clean/zfe_communes.rds") |>
  select(code_commune, nom_commune, zfe_id, zfe_nom)

# ---- 1. Téléchargement des contours IGN, seulement pour nos communes ----
dir.create("data/raw/ign", recursive = TRUE, showWarnings = FALSE)
fichier_ign <- "data/raw/ign/communes_zfe_ign.gpkg"

if (!file.exists(fichier_ign)) {
  filtre <- paste0("code_insee IN ('", paste(zfe_communes$code_commune, collapse = "','"), "')")
  geo_brut <- get_wfs(layer = "ADMINEXPRESS-COG-CARTO.LATEST:commune",
                      query = filtre)
  st_write(geo_brut, fichier_ign, quiet = TRUE)
  cat("Contours téléchargés le", format(Sys.Date(), "%d/%m/%Y"), "\n")
}

geo <- st_read(fichier_ign, quiet = TRUE) |>
  mutate(code_commune = str_pad(as.character(code_insee), 5, pad = "0")) |>
  select(code_commune)

# ---- 2. Communes du référentiel, contours simplifiés ----
communes_l93 <- geo |>
  inner_join(zfe_communes, by = "code_commune") |>
  st_transform(2154) |>                                     # en mètres pour simplifier
  st_simplify(dTolerance = 30, preserveTopology = TRUE) |>  # fichier plus léger
  st_make_valid()

# ---- 3. Contour de chaque ZFE = union de ses communes ----
zfe_contours <- communes_l93 |>
  group_by(zfe_id, zfe_nom) |>
  summarise(nb_communes = n(), .groups = "drop") |>
  st_transform(4326)

zfe_communes_sf <- st_transform(communes_l93, 4326)

# ---- 4. Vérifications ----
cat("\n-- Communes du référentiel sans contour (doit être 0) --\n")
print(anti_join(zfe_communes, st_drop_geometry(zfe_communes_sf), by = "code_commune"))

cat("\n-- Nombre de communes et de ZFE (attendu : 371 et 25) --\n")
cat(nrow(zfe_communes_sf), "communes ;", nrow(zfe_contours), "ZFE\n")

cat("\n-- Géométries valides (doit être TRUE) --\n")
print(all(st_is_valid(zfe_communes_sf)))

# ---- 5. Carte de contrôle : une ZFE, pour voir les communes ----
plot(st_geometry(zfe_communes_sf |> filter(zfe_id == "STRASBOURG")),
     col = "#C8553D", border = "white", main = "Contrôle : communes de la ZFE de Strasbourg")

# ---- 6. Sauvegarde ----
saveRDS(zfe_communes_sf, "data/clean/zfe_communes_sf.rds")
saveRDS(zfe_contours,    "data/clean/zfe_contours.rds")

cat("\nTaille des fichiers :",
    round(file.size("data/clean/zfe_communes_sf.rds") / 1e6, 2), "Mo et",
    round(file.size("data/clean/zfe_contours.rds") / 1e6, 2), "Mo\n")