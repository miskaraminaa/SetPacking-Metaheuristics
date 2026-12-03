
# Optimisation du Set Packing Problem par métaheuristiques

## Présentation du projet

Ce projet s'inscrit dans le cadre du module de Métaheuristiques du Master Informatique à Nantes Université, pour l'année universitaire 2026-2027.

L'objectif est de concevoir, implémenter et évaluer différentes méthodes de résolution du Set Packing Problem (SPP), un problème d'optimisation combinatoire.

Les algorithmes sont développés en Julia et comparés à une méthode de résolution exacte utilisant JuMP et GLPK.

## Objectifs

- Construire des solutions réalisables à l'aide d'une heuristique gloutonne.
- Améliorer les solutions par recherche locale.
- Implémenter la métaheuristique GRASP.
- Intégrer une recherche locale avancée VND.
- Étudier l'influence des paramètres sur la qualité des solutions.
- Comparer les performances des différentes méthodes.
- Analyser les résultats expérimentaux.

## Méthodes implémentées

### EI1 — Heuristiques de construction et d'amélioration

- Construction gloutonne.
- Recherche locale par échange 1-1.
- Résolution exacte avec JuMP et GLPK.
- Expérimentation sur 10 instances numériques.

### EI2 — Métaheuristique GRASP

- Construction gloutonne randomisée.
- Liste restreinte de candidats (RCL).
- GRASP avec recherche locale classique.
- GRASP avec Variable Neighborhood Descent (VND).
- Étude du paramètre alpha.
- Comparaison des performances des algorithmes.

Les voisinages utilisés dans VND sont :

- Ajout d'une variable.
- Échange 1-1.
- Échange 1-2.

## Technologies utilisées

- Julia
- JuMP
- GLPK
- LaTeX
- Git et GitHub

## Structure du projet

```text
SetPacking-Metaheuristics/
├── dat/                 # Instances numériques SPP
├── doc/                 # Rapports et documentation LaTeX
├── res/                 # Résultats expérimentaux
├── src/                 # Codes sources Julia
│   ├── getfname.jl
│   ├── loadSPP.jl
│   ├── setSPP.jl
│   └── grasp.jl
├── livrableEI1.jl
├── livrableEI2.jl
├── .gitignore
└── README.md
```

## Installation

Cloner le dépôt :

```bash
git clone https://github.com/miskaraminaa/SetPacking-Metaheuristics.git
cd SetPacking-Metaheuristics
```

Lancer Julia :

```bash
julia
```

Installer les dépendances nécessaires :

```julia
import Pkg
Pkg.add(["JuMP", "GLPK"])
```

## Exécution de EI1

Charger le programme :

```julia
include("livrableEI1.jl")
```

Résoudre une instance :

```julia
resoudreSPP("dat/didactic.dat")
```

Lancer l'expérimentation sur les instances sélectionnées :

```julia
experimentationSPP()
```

## Exécution de EI2

Charger le programme :

```julia
include("livrableEI2.jl")
```

Résoudre une instance :

```julia
resoudreSPP2("dat/didactic.dat"; budget=1.0)
```

Lancer une expérimentation rapide :

```julia
experimentationSPP2(; budget=1.0, repetitions=2)
```

Lancer une expérimentation approfondie :

```julia
experimentationSPP2(; budget=60.0, repetitions=10)
```

La durée totale de calcul dépend du budget, du nombre de répétitions et des instances étudiées.

## Protocole expérimental

Les expérimentations reposent sur 10 instances numériques de tailles et de caractéristiques différentes.

Les valeurs du paramètre alpha étudiées sont :

- 0.0
- 0.3
- 0.6
- 1.0

Les critères d'évaluation sont :

- Valeur de la fonction objectif.
- Temps de calcul.
- Qualité des solutions.
- Écart à l'optimum lorsqu'il est certifié.
- Valeurs minimales, maximales et moyennes.
- Influence des paramètres sur les performances.

## Résultats expérimentaux

Les résultats sont disponibles dans le dossier `res/` :

| Fichier | Description |
|---------|-------------|
| `resultats_EI1.csv` | Résultats des heuristiques et de la résolution exacte |
| `resultats_EI2.csv` | Résultats des expérimentations GRASP et VND |
| `synthese_EI2.csv` | Synthèse statistique des expérimentations EI2 |

Les solutions obtenues par GLPK après expiration de la limite de temps ne sont pas considérées comme des optimums certifiés.

Attention : les fichiers CSV peuvent être écrasés lors d'une nouvelle expérimentation.

## Documentation

Le dossier `doc/` contient les rapports, les sources LaTeX et la documentation associée au projet.

## Contexte académique

- Université : Nantes Université
- Faculté : UFR Sciences et Techniques
- Formation : Master Informatique
- Module : Métaheuristiques
- Année universitaire : 2026-2027

## Auteure et contributions

**Amina Miskar**
