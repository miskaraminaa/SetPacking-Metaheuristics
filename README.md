<<<<<<< HEAD
# BenlaroussiMiskarEI — EI1 et EI2
Julia, JuMP et GLPK. Depuis la racine : `julia`, puis `import Pkg; Pkg.add(["JuMP","GLPK"])` (une fois).

```julia
include("livrableEI1.jl")
resoudreSPP("dat/didactic.dat")
experimentationSPP()
include("livrableEI2.jl")
resoudreSPP2("dat/didactic.dat"; budget=1.0)
experimentationSPP2(; budget=60.0, repetitions=10)
```
EI2 compare GRASP 1-1 et GRASP-VND (ajout, 1-1, 1-2), pour alpha 0, 0.3, 0.6, 1. Les graines sont 1 à 10. Le budget est par exécution, hors préparation des incidences ; une construction peut dépasser légèrement la limite. Le plan complet représente environ 13 h 20 de calcul séquentiel. Pour un essai technique, utiliser `budget=0.1, repetitions=1` ; ne pas confondre avec l'expérience finale. Les CSV sont écrasés à chaque lancement. Les temps sont des temps écoulés, pas des mesures CPU strictes. Les résultats historiques EI1 (5 instances) sont conservés séparément. Le doublon de données a été supprimé : 10 instances distinctes restent, dont didactic. Le code EI2 n'a pas été exécuté dans l'environnement de préparation (Julia absent). Compiler le rapport avec `cd doc && pdflatex rapport.tex` deux fois. Compléter l'analyse avec les mesures réelles et le modèle EI2 officiel de Madoc avant remise.
=======
# SetPacking-Metaheuristics
Implémentation et évaluation expérimentale de métaheuristiques pour la résolution du Set Packing Problem (SPP) en Julia : construction gloutonne, recherche locale, GRASP et VND, avec comparaison aux méthodes exactes JuMP/GLPK.
>>>>>>> 578e4357dbef475d21f97997fb709326293f85cd
