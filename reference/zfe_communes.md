# Communes des zones à faibles émissions (ZFE)

Table de passage entre les communes et les 25 zones à faibles émissions
(ZFE) françaises, au 1er janvier 2025 : une ligne par commune située
dans une ZFE.

## Usage

``` r
zfe_communes
```

## Format

Un tableau (tibble) de 371 lignes et 6 colonnes :

- code_commune:

  Code Insee de la commune (5 caractères). Paris, Lyon et Marseille ont
  chacune une seule ligne, sous le code de la ville (75056,
  69123, 13055) : leurs arrondissements n'ont pas de ligne à part, ils
  sont tous inclus dans la ligne de la ville.

- nom_commune:

  Nom de la commune.

- zfe_id:

  Identifiant court de la ZFE, en majuscules et sans accent (par exemple
  `STRASBOURG`, `SAINT_ETIENNE`).

- zfe_nom:

  Nom de la ZFE.

- date_entree:

  Date d'entrée de la commune dans la ZFE, telle que donnée par la liste
  du ministère (classe `Date`).

- source_id:

  Identifiant de la source, à retrouver dans
  [`zfe_sources`](https://ladododahoue.github.io/zfeFR/reference/zfe_sources.md).

## Source

Liste des ZFE réglementaires au 1er janvier 2025 (ministère de la
Transition écologique), complétée et vérifiée par l'autrice. Voir
[`zfe_sources`](https://ladododahoue.github.io/zfeFR/reference/zfe_sources.md).

## Limites

Voir aussi les limites communes à tous les jeux de données dans
[`zfeFR-package`](https://ladododahoue.github.io/zfeFR/reference/zfeFR-package.md)
(photographie au 1er janvier 2025, communes couvertes en partie,
arrondissements).

- `date_entree` est la date donnée par la liste du ministère : celle de
  la première restriction de la ZFE, quel que soit le type de véhicule
  visé. Dans certaines ZFE, les voitures ont été concernées dès cette
  date ; dans d'autres, les premières restrictions ont pu viser d'abord
  les utilitaires et les poids lourds. Ce point n'a pas été vérifié ZFE
  par ZFE : `date_entree` n'est donc pas forcément la date de la
  première interdiction pour les voitures.

- Quand seul le mois d'entrée est connu, la date retenue est le 1er du
  mois.

- À Grenoble, seules les 13 communes où les voitures sont concernées
  sont retenues (et non les communes où seuls les utilitaires et les
  poids lourds le sont).

- Le Grand Paris compte ici 68 communes, d'après la liste du ministère ;
  la Métropole du Grand Paris en annonce davantage.

## See also

[`zfe_calendrier`](https://ladododahoue.github.io/zfeFR/reference/zfe_calendrier.md)
pour les règles de chaque ZFE,
[`zfe_communes_sf`](https://ladododahoue.github.io/zfeFR/reference/zfe_communes_sf.md)
pour les contours.

## Examples

``` r
head(zfe_communes)
#> # A tibble: 6 × 6
#>   code_commune nom_commune     zfe_id zfe_nom              date_entree source_id
#>   <chr>        <chr>           <chr>  <chr>                <date>      <chr>    
#> 1 49007        Angers          ANGERS Angers Loire Métrop… 2025-01-01  S001     
#> 2 74002        Alby-sur-Chéran ANNECY Grand Annecy         2024-11-18  S001     
#> 3 74004        Allèves         ANNECY Grand Annecy         2024-11-18  S001     
#> 4 74010        Annecy          ANNECY Grand Annecy         2024-11-18  S001     
#> 5 74019        Argonay         ANNECY Grand Annecy         2024-11-18  S001     
#> 6 74036        Bluffy          ANNECY Grand Annecy         2024-11-18  S001     
table(zfe_communes$zfe_nom)
#> 
#>             Angers Loire Métropole            Annemasse agglomération 
#>                                  1                                  6 
#>                 Bordeaux Métropole                        Caen La Mer 
#>                                 14                                 11 
#>        Clermont Auvergne Métropole                    Dijon Métropole 
#>                                  1                                 10 
#>        Eurométropole de Strasbourg                       Grand Annecy 
#>                                 33                                 34 
#>                        Grand Reims           Grenoble Alpes Métropole 
#>                                  2                                 13 
#>           Le Havre Seine Métropole Montpellier Méditerranée Métropole 
#>                                  4                                 11 
#>   Métropole Aix-Marseille Provence      Métropole Européenne de Lille 
#>                                  1                                 95 
#>         Métropole Nice Côte d'Azur          Métropole Rouen Normandie 
#>                                  1                                 13 
#>                  Métropole de Lyon           Métropole du Grand Nancy 
#>                                  5                                 16 
#>           Métropole du Grand Paris                   Nantes Métropole 
#>                                 68                                  7 
#>                    Nîmes Métropole                  Pau Agglomération 
#>                                  1                                  8 
#>                   Rennes Métropole            Saint-Etienne Métropole 
#>                                  6                                  7 
#>                 Toulouse Métropole 
#>                                  3 
```
