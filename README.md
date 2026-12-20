
<!-- README.md est généré à partir de README.Rmd. Modifiez README.Rmd, puis lancez devtools::build_readme(). -->

# zfeFR

<!-- badges: start -->

[![Lifecycle:
experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25379519.svg)](https://doi.org/10.5281/zenodo.25379519)
<!-- badges: end -->

Référentiel ouvert et sourcé des zones à faibles émissions (ZFE)
françaises, et parc automobile communal 2011-2026.

> In English: `zfeFR` is an R data package providing an open, fully
> sourced reference dataset of France’s 25 low-emission zones (ZFE) as
> of 1 January 2025: member municipalities, Crit’Air rules in force for
> private cars, planned phases and sources. It also includes a
> municipality-level panel of cars owned by private individuals
> (2011-2026, from the French Ministry for the Ecological Transition,
> SDES) and the boundaries of municipalities and zones (IGN). Install
> with `remotes::install_github("ladododahoue/zfeFR")`.

## Pourquoi ce package

Ce package est né d’un constat fait en travaillant sur les zones à
faibles émissions, et plus particulièrement sur les questions de justice
sociale qu’elles soulèvent.

Les ZFE interdisent progressivement les voitures les plus anciennes dans
les métropoles et les grandes agglomérations. Pourtant, rassembler les
données pour les étudier prend beaucoup de temps. Les règles sont
dispersées dans des arrêtés et sur les sites des collectivités. Chaque
métropole, agglomération ou communauté urbaine publie sa propre page sur
sa ZFE, avec plus ou moins d’informations et dans sa propre
présentation. Les données économiques et statistiques, de leur côté,
sont le plus souvent diffusées par commune. Pour chaque étude, il faut
donc refaire le même travail, c’est-à-dire retrouver les communes de
chaque ZFE, leurs règles et leurs dates, puis les relier aux données
communales.

Il existe une Base nationale consolidée des ZFE, publiée sur
transport.data.gouv.fr. Elle décrit les périmètres et les règles sous
forme géographique, et elle est précieuse pour cartographier les zones.
`zfeFR` la complète avec une autre approche. Il propose une table simple
entre communes et ZFE, une source pour chaque information et une série
du parc automobile dans le temps, prêtes pour une analyse statistique
commune par commune.

Pour les 25 ZFE, `zfeFR` rassemble ainsi, sous une forme simple et prête
à l’analyse :

- la liste des communes de chaque ZFE et leur date d’entrée ;
- les règles en vigueur pour les voitures et les étapes annoncées, avec
  une source pour chaque information ;
- un panel du parc de voitures des particuliers, par commune et par
  année, de 2011 à 2026 ;
- les contours des communes et des ZFE, qui servent à faire des cartes
  mais aussi à croiser les ZFE avec d’autres données géographiques comme
  la population, les revenus ou les communes voisines.

L’objectif est de faire gagner du temps aux chercheurs, aux étudiants,
aux collectivités et à toute personne qui s’intéresse aux ZFE. Au lieu
de reconstituer ces informations, ils peuvent partir d’une base
vérifiée, documentée et sourcée.

Les données seront mises à jour au fil des versions, avec les nouvelles
communes et les nouvelles étapes, les nouvelles années du parc
automobile et, à terme, la part réelle de chaque commune couverte par sa
ZFE.

## Installation

``` r
# install.packages("remotes")
remotes::install_github("ladododahoue/zfeFR")
```

Le package `sf` est nécessaire pour utiliser les contours.

## Contenu

| Jeu de données | Contenu | Une ligne par |
|----|----|----|
| `zfe_communes` | Communes de chaque ZFE et date d’entrée | Commune (371) |
| `zfe_calendrier` | Règle en vigueur et étapes prévues pour les voitures | ZFE × étape (37) |
| `zfe_sources` | Sources de chaque information | Source (26) |
| `panel_communes` | Parc de voitures des particuliers, part des Crit’Air 3, 4, 5 et non classées, statut ZFE | Commune × année (34 971 × 16) |
| `zfe_communes_sf` | Contours des communes des ZFE (objet `sf`) | Commune (371) |
| `zfe_contours` | Contours des ZFE (objet `sf`) | ZFE (25) |

Chaque jeu de données est documenté en détail : `?zfe_communes`,
`?panel_communes`… Les limites communes à tous les jeux sont réunies
dans `?zfeFR`.

## À savoir avant d’utiliser les données

- Une photographie au 1er janvier 2025. Les communes et les règles sont
  celles en vigueur à cette date ; l’historique des seuils n’est pas
  enregistré.
- Les voitures seulement. Les règles propres aux utilitaires et aux
  poids lourds ne sont pas enregistrées.
- Les dates d’entrée (`date_entree`) sont celles de la liste du
  ministère : la première restriction de la ZFE, quel que soit le type
  de véhicule. Ce n’est pas forcément la date de la première
  interdiction pour les voitures (non vérifié ZFE par ZFE).
- Les communes couvertes en partie par une ZFE (par exemple Bron,
  Vénissieux, Colomiers, Tournefeuille, Tinqueux) sont traitées comme si
  elles y étaient tout entières.
- Le parc est celui des voitures en circulation, rattachées à la commune
  de leur propriétaire : les voitures qui viennent d’ailleurs
  (navetteurs) ne sont pas comptées. Seules les voitures des
  particuliers sont retenues. Les données de 2026 sont en partie
  estimées par le SDES.
- Paris, Lyon et Marseille ont une seule ligne chacune, sous le code de
  la ville (75056, 69123, 13055). Les arrondissements n’ont pas de ligne
  à part : ils sont tous inclus dans la ligne de la ville.
- Les étapes prévues peuvent être reportées. Le contexte juridique a
  aussi évolué : la suppression des ZFE, prévue par la loi de
  simplification de la vie économique, a été censurée par le Conseil
  constitutionnel le 21 mai 2026 (décision n° 2026-903 DC).
- Une saisie manuelle, vérifiée par script, mais pas encore comparée à
  la Base nationale consolidée des ZFE.

Le détail de chaque point se trouve dans `?zfeFR` et dans les pages
d’aide des jeux de données.

## Exemples

Le package lui-même n’a besoin d’aucun autre package. Les exemples
ci-dessous utilisent en plus `dplyr`, `ggplot2`, `sf` et `knitr` :

``` r
install.packages(c("dplyr", "ggplot2", "sf", "knitr"))
```

``` r
library(zfeFR)
library(dplyr)
library(ggplot2)
library(sf)
```

### 1. L’évolution du parc dans les communes en ZFE

``` r
nb_2011 <- panel_communes |>
  filter(annee == 2011) |>
  select(code_commune, nb_2011 = nb_total)

evolution <- panel_communes |>
  left_join(nb_2011, by = "code_commune") |>
  filter(groupe != "Hors ZFE" | nb_2011 >= 1000) |>
  group_by(groupe, annee) |>
  summarise(part = 100 * sum(nb_vieilles) / sum(nb_total), .groups = "drop")

ggplot(evolution, aes(annee, part, colour = groupe)) +
  geom_line(linewidth = 1) +
  geom_point(size = 1.5) +
  scale_colour_manual(values = c("Hors ZFE" = "#2E6F95",
                                 "ZFE avec interdiction" = "#C8553D",
                                 "ZFE sans interdiction voitures" = "#8C8C8C")) +
  scale_y_continuous(labels = function(x) paste0(x, " %"), limits = c(0, NA)) +
  labs(x = "Année (parc au 1er janvier)",
       y = "Part pondérée des Crit'Air 3, 4, 5 et non classées",
       colour = NULL,
       caption = paste0("Note : voitures des particuliers ; communes hors ZFE ayant au moins\n",
                        "1 000 voitures en 2011. 2026 en partie estimée.\n",
                        "Source : SDES ; zfeFR.")) +
  theme_minimal(base_size = 12) +
  theme(legend.position = "bottom", legend.direction = "vertical",
        plot.caption = element_text(colour = "grey40", hjust = 0))
```

<img src="man/figures/README-figure-1-1.png" alt="" width="100%" />

### 2. La ZFE de Strasbourg, commune par commune

``` r
carte <- zfe_communes_sf |>
  filter(zfe_id == "STRASBOURG") |>
  left_join(panel_communes |>
              filter(annee == 2025) |>
              select(code_commune, part_vieilles),
            by = "code_commune")

ggplot(carte) +
  geom_sf(aes(fill = 100 * part_vieilles), colour = "white", linewidth = 0.3) +
  geom_sf_text(data = filter(carte, nom_commune == "Strasbourg"),
               aes(label = nom_commune), size = 3.5, fontface = "bold") +
  scale_fill_distiller(palette = "YlOrRd", direction = 1,
                       name = "Crit'Air 3 à 5\net non classées\n(% des voitures)") +
  labs(caption = paste0("Note : voitures des particuliers, en 2025.\n",
                        "Source : SDES ; IGN, Admin Express ; zfeFR.")) +
  theme_void() +
  theme(plot.caption = element_text(colour = "grey40", hjust = 0))
```

<img src="man/figures/README-carte-strasbourg-1.png" alt="" width="100%" />

En 2025, la part la plus forte est à Strasbourg (25 %) et la plus faible
à Hangenbieten (14 %).

### 3. Les règles et les étapes prévues d’une ZFE

``` r
zfe_calendrier |>
  filter(zfe_id == "STRASBOURG") |>
  select(etape, critair_seuil, statut, date_debut, commentaire) |>
  mutate(commentaire = ifelse(is.na(commentaire), "", commentaire)) |>
  knitr::kable()
```

| etape | critair_seuil | statut | date_debut | commentaire |
|:---|:---|:---|:---|:---|
| actuel | 4 | TOUS | 2024-01-01 |  |
| prevu | 3 | TOUS | 2027-01-01 |  |
| prevu | 2 | TOUS | 2028-01-01 | seulement pour Strasbourg, Schiltigheim, Ostwald et Holtzheim |

## Sources et licences

- Parc automobile : SDES (ministère de la Transition écologique),
  données communales du parc de véhicules routiers, sur
  [data.gouv.fr](https://www.data.gouv.fr/fr/datasets/parc-de-vehicules-routiers/),
  sous Licence Ouverte 2.0.
- Contours : IGN, Admin Express, sous Licence Ouverte 2.0.
- Communes et règles des ZFE : liste du ministère et arrêtés ou sites
  officiels des collectivités, recensés dans `zfe_sources`.

Licences du package : le code est sous licence MIT ; les données sont
diffusées sous Licence Ouverte 2.0 (Etalab), avec obligation de citer
les sources.

## Travaux et données liés

- Le SDES a publié en 2021 une [application de visualisation du parc
  automobile des
  ZFE](https://www.statistiques.developpement-durable.gouv.fr/une-application-pour-visualiser-les-donnees-du-parc-automobile-des-zones-faibles-emissions-zfe),
  qui présente la répartition par vignette à une date donnée. `zfeFR` y
  ajoute la série 2011-2026, les règles de chaque ZFE, les étapes
  prévues et la distinction entre particuliers et professionnels.
- La [Base nationale consolidée des
  ZFE](https://www.data.gouv.fr/datasets/base-nationale-consolidee-des-zones-a-faibles-emissions)
  (transport.data.gouv.fr) décrit les périmètres et les règles sous
  forme géographique.

## Reproduire les données

Les scripts qui fabriquent les données, ainsi que le fichier de saisie
du référentiel, se trouvent dans le dossier [`data-raw/`](data-raw/).

## Citation

Adodo Dahoue, L. (2026). *zfeFR : référentiel des zones à faibles
émissions et parc automobile communal en France*. Package R, version
0.1.0. <https://doi.org/10.5281/zenodo.25379519>

Dans R : `citation("zfeFR")`.

## Autrice

Laurence Adodo Dahoue. Les remarques et corrections sont les bienvenues,
via les [issues GitHub](https://github.com/ladododahoue/zfeFR/issues).
