# Fabrication des données de zfeFR

Ce dossier contient tout ce qui permet de refaire les données du package.

| Fichier | Rôle |
|---|---|
| `zfe_reference.xlsx` | Le référentiel saisi à la main : onglets `communes`, `zfe` et `sources` |
| `01_lecture_zfe.R` | Lit le référentiel, le vérifie et l'enregistre au format R |
| `02_telechargement_sdes.R` | Télécharge le parc de véhicules par commune (SDES, data.gouv.fr, environ 230 Mo) |
| `03_preparation_parc.R` | Garde les voitures particulières des particuliers et regroupe les arrondissements |
| `04_panel.R` | Construit le panel commune × année et la figure descriptive |
| `05_contours.R` | Télécharge les contours des communes à l'IGN (Admin Express) et construit ceux des ZFE |
| `zfe.R` | Rassemble les données, les contrôle et les enregistre dans le package (`usethis::use_data()`) |

## Ordre d'exécution

Les scripts `01` à `05` ont été écrits dans un projet d'analyse séparé, organisé ainsi :

```
projet/
├── data/raw/zfe/zfe_reference.xlsx
├── data/raw/sdes/        (fichier du SDES, téléchargé par 02)
├── data/raw/ign/         (contours, téléchargés par 05)
├── data/clean/           (résultats des scripts)
└── scripts/              (01 à 05)
```

Pour refaire les données :

1. créer cette organisation et y placer `zfe_reference.xlsx` ;
2. lancer `01`, `02`, `03`, `04` puis `05`, dans cet ordre ;
3. lancer `zfe.R` depuis le package, en adaptant le chemin `source_dir` vers le dossier `data/clean/`.

Packages nécessaires : `readxl`, `dplyr`, `tidyr`, `stringr`, `stringi`, `data.table`, `sf`, `happign`, `ggplot2`, `usethis`.
