# 02_telechargement_sdes.R
# Télécharge le parc de véhicules par commune (SDES, data.gouv.fr) et l'explorer

library(data.table)   # install.packages("data.table") si besoin

dossier <- "data/raw/sdes"
dir.create(dossier, recursive = TRUE, showWarnings = FALSE)

url     <- "https://www.data.gouv.fr/api/1/datasets/r/2f9fd9c8-e6e1-450e-8548-f479b8a401cd"
fichier <- file.path(dossier, "parc_vehicules_communes.csv")

# Téléchargement (une seule fois : le fichier est gros)
options(timeout = 3600)
if (!file.exists(fichier)) {
  download.file(url, fichier, mode = "wb")
}
cat("Taille du fichier :", round(file.size(fichier) / 1e6), "Mo\n")

# Lecture des 1000 premières lignes pour découvrir la structure
apercu <- fread(fichier, nrows = 1000, colClasses = "character", encoding = "UTF-8")

cat("\n-- Noms des colonnes --\n")
print(names(apercu))

cat("\n-- Premières lignes --\n")
print(head(apercu, 5))

cat("\n-- Valeurs possibles des colonnes courtes (types, Crit'Air, statut...) --\n")
for (col in names(apercu)) {
  valeurs <- unique(apercu[[col]])
  if (length(valeurs) <= 20) cat(col, ":", paste(valeurs, collapse = " | "), "\n")
}