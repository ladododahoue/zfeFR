# Règles et calendrier des zones à faibles émissions (ZFE)

Règles en vigueur au 1er janvier 2025 et étapes annoncées pour les
voitures particulières, ZFE par ZFE : une ligne par ZFE et par étape.

## Usage

``` r
zfe_calendrier
```

## Format

Un tableau (tibble) de 37 lignes et 8 colonnes :

- zfe_id:

  Identifiant court de la ZFE (voir
  [`zfe_communes`](https://ladododahoue.github.io/zfeFR/reference/zfe_communes.md)).

- zfe_nom:

  Nom de la ZFE.

- etape:

  `actuel` pour la règle en vigueur au 1er janvier 2025 (une ligne par
  ZFE), `prevu` pour une étape annoncée.

- critair_seuil:

  Vignette la plus récente interdite : `NC` (non classées), `5`, `4`,
  `3`, `2`, ou `aucun` si aucune voiture n'est interdite. Un seuil
  interdit aussi toutes les vignettes plus anciennes : `4` signifie que
  les Crit'Air 4, 5 et les voitures non classées sont interdites.

- statut:

  Propriétaires visés : `TOUS`, `PAR` (particuliers) ou `PRO`
  (professionnels).

- date_debut:

  Date de début de l'étape (classe `Date`). Toujours renseignée pour les
  étapes prévues ; souvent vide pour les règles en vigueur.

- source_id:

  Identifiant de la source, à retrouver dans
  [`zfe_sources`](https://ladododahoue.github.io/zfeFR/reference/zfe_sources.md).

- commentaire:

  Précisions (par exemple, une étape qui ne concerne qu'une partie des
  communes de la ZFE).

## Source

Arrêtés et sites officiels des collectivités, recensés par l'autrice.
Voir
[`zfe_sources`](https://ladododahoue.github.io/zfeFR/reference/zfe_sources.md).

## Limites

Voir aussi les limites communes à tous les jeux de données dans
[`zfeFR-package`](https://ladododahoue.github.io/zfeFR/reference/zfeFR-package.md)
(dont le contexte juridique).

- Seules les règles visant les voitures particulières sont enregistrées.
  Les règles propres aux utilitaires et aux poids lourds ne le sont pas.

- Le tableau donne la règle en vigueur au 1er janvier 2025, pas
  l'historique complet des seuils.

- `aucun` : la ZFE existe mais n'interdit aucune voiture de particulier
  en 2025 (Dijon, par dérogation ; Nancy et Saint-Étienne, où les règles
  visent d'autres véhicules). À Clermont-Ferrand, seules les voitures
  non classées des professionnels sont visées (`statut = "PRO"`).

- Seules les étapes annoncées de façon suffisamment certaine sont
  enregistrées : l'étape envisagée à Lyon en 2028, par exemple, ne l'est
  pas.

- Les étapes prévues peuvent être reportées ou modifiées. Par exemple,
  l'Eurométropole de Strasbourg a annoncé en octobre 2026 un projet de
  report de l'interdiction des Crit'Air 3 de 2027 à 2028, non intégré
  dans cette version.

- Les dérogations individuelles et les modalités de contrôle ne sont pas
  prises en compte.

## Examples

``` r
# Règle en vigueur dans chaque ZFE
subset(zfe_calendrier, etape == "actuel")
#> # A tibble: 25 × 8
#>    zfe_id    zfe_nom etape critair_seuil statut date_debut source_id commentaire
#>    <chr>     <chr>   <chr> <chr>         <chr>  <date>     <chr>     <chr>      
#>  1 ANGERS    Angers… actu… NC            TOUS   2025-01-01 S025      NA         
#>  2 ANNECY    Grand … actu… NC            TOUS   2025-01-01 S014      NA         
#>  3 ANNEMASSE Annema… actu… NC            TOUS   2025-01-01 S015      NA         
#>  4 BORDEAUX  Bordea… actu… NC            TOUS   2025-01-01 S020      NA         
#>  5 CAEN      Caen L… actu… NC            TOUS   2025-01-01 S021      NA         
#>  6 CLERMONT… Clermo… actu… NC            PRO    2023-07-01 S003      voitures d…
#>  7 DIJON     Dijon … actu… aucun         TOUS   2025-01-01 S016      derogation…
#>  8 GRENOBLE  Grenob… actu… 3             TOUS   2025-01-01 S005      NA         
#>  9 LE_HAVRE  Le Hav… actu… NC            TOUS   2025-01-01 S022      NA         
#> 10 LILLE     Métrop… actu… NC            TOUS   2025-01-01 S019      NA         
#> # ℹ 15 more rows

# Étapes prévues
subset(zfe_calendrier, etape == "prevu")
#> # A tibble: 12 × 8
#>    zfe_id    zfe_nom etape critair_seuil statut date_debut source_id commentaire
#>    <chr>     <chr>   <chr> <chr>         <chr>  <date>     <chr>     <chr>      
#>  1 ANNECY    Grand … prevu 5             TOUS   2028-01-01 S014      NA         
#>  2 ANNECY    Grand … prevu 4             TOUS   2029-01-01 S014      NA         
#>  3 ANNECY    Grand … prevu 3             TOUS   2030-01-01 S014      NA         
#>  4 ANNEMASSE Annema… prevu 5             TOUS   2028-01-01 S015      calendrier…
#>  5 ANNEMASSE Annema… prevu 4             TOUS   2029-01-01 S015      calendrier…
#>  6 ANNEMASSE Annema… prevu 3             TOUS   2030-01-01 S015      calendrier…
#>  7 NANCY     Métrop… prevu 5             TOUS   2028-01-01 S018      NA         
#>  8 RENNES    Rennes… prevu 5             TOUS   2027-01-01 S017      NA         
#>  9 RENNES    Rennes… prevu 4             TOUS   2029-01-01 S017      NA         
#> 10 RENNES    Rennes… prevu 3             TOUS   2030-01-01 S017      NA         
#> 11 STRASBOU… Euromé… prevu 3             TOUS   2027-01-01 S008      NA         
#> 12 STRASBOU… Euromé… prevu 2             TOUS   2028-01-01 S008      seulement …
```
