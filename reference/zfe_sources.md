# Sources du référentiel des ZFE

Liste des documents utilisés pour construire
[`zfe_communes`](https://ladododahoue.github.io/zfeFR/reference/zfe_communes.md)
et
[`zfe_calendrier`](https://ladododahoue.github.io/zfeFR/reference/zfe_calendrier.md)
: une ligne par source.

## Usage

``` r
zfe_sources
```

## Format

Un tableau (tibble) de 26 lignes et 4 colonnes :

- source_id:

  Identifiant de la source (`S001`, `S002`...). `S001` est la liste des
  ZFE réglementaires au 1er janvier 2025 publiée par le ministère.

- titre:

  Titre du document ou de la page.

- url:

  Adresse du document.

- date_consultation:

  Date de consultation (classe `Date`).

## Source

Recensement de l'autrice.

## Examples

``` r
zfe_sources[, c("source_id", "titre")]
#> # A tibble: 26 × 2
#>    source_id titre                                            
#>    <chr>     <chr>                                            
#>  1 S001      Liste des zfe réglémenatire en date du 01/01/2025
#>  2 S002      Page ZFE- Métropole du Grand Paris               
#>  3 S003      Page ZFE- Clermont Auvergne Métropole            
#>  4 S004      Page ZFE- Grand Reims                            
#>  5 S005      Page ZFE- Grenoble Alpes Métropole               
#>  6 S006      Page ZFE- Métropole de Lyon                      
#>  7 S007      Page ZFE- Montpellier Méditerranée Métropole     
#>  8 S008      Page ZFE- Eurométropole de Strasbourg            
#>  9 S009      Page ZFE- Toulouse Métropole                     
#> 10 S010      Page ZFE- Métropole Nice Côte d'Azur             
#> # ℹ 16 more rows
```
