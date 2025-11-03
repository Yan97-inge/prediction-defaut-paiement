# 🧠 Prédiction de défauts de paiement

## 🎯 Objectif du projet
Projet réalisé dans le cadre du module **Data Mining & Machine Learning** à l’Université Côte d’Azur.  
Objectif : créer un modèle de classification prédictif permettant d’estimer le risque de **défaut de paiement** pour des clients bancaires.

---

## 📊 Jeu de données
- **Data_Projet.csv** : 1200 clients (avec variable cible `default` connue).  
- **Data_Projet_New.csv** : 300 clients (à prédire).  
Chaque observation contient 12 variables : âge, revenu, dettes, ratio crédit, niveau d’éducation, ancienneté, etc.  
Variable cible :  
- `default = Oui` (défaut de paiement)  
- `default = Non` (remboursement normal)

---

## 🧩 Méthodologie
1. **Exploration des données** : distribution des classes, corrélations et analyse des variables (les plus discriminantes : `debtinc`, `employ`, `income`, `creddebt`, `customer`).  
2. **Prétraitement** : conversion des données, vérification des types, préparation pour l’apprentissage.  
3. **Évaluation** : taux de succès/échecs, matrices de confusion, AUC de la courbe ROC.  
4. **Modèles testés** :
   - Arbres de décision : `rpart()`, `C5.0()`, `tree()`
   - Autres classifieurs : `kknn`, `svm`, `naivebayes`, `nnet`
5. **Résultats comparés** selon la précision, le taux de succès et l’indice AUC.

---

## 🧮 Résultats et modèle final
| Modèle | AUC |
|:--------|:------:|
| rpart() | 0.751 |
| C5.0() | 0.735 |
| tree() | 0.771 |
| kknn | 0.757 |
| **naivebayes** | **≈ 0.78 (meilleur)** |

- Le **classifieur Naïve Bayes** est retenu comme modèle final, car il présente le meilleur compromis entre détection des défauts et minimisation des erreurs.  
- Difficultés rencontrées : incompatibilité du package `randomForest` avec R 4.0.2, et export des résultats CSV.  
- Métriques d’évaluation : **matrice de confusion**, **taux de succès**, **AUC ROC**.

---

## 🧰 Environnement technique
- **Langage :** R (version 4.0.2)
- **Bibliothèques :** tidyverse, e1071, caret, C50, kknn, nnet, tree, rpart
- **IDE :** RStudio

---

## 📁 Organisation du dépôt
```
prediction-defaut-paiement/
│
├── data/
│   ├── Data_Projet.csv
│   ├── Data_Projet_New.csv
│   └── README.md
│
├── src/
│   ├── modele_classification.R
│   └── utils.R
│
├── results/
│   ├── predictions.csv
│   ├── confusion_matrix.png
│   └── performance_metrics.txt
│
├── notebooks/
│   └── exploration.Rmd
│
├── LICENSE
├── .gitignore
└── README.md
```

---

## 👩‍💻 Auteurs
**Yannick KOULONI** — Ingénieur Mathématicien, spécialité Ingénierie Numérique  
**Charlotte MADROLLE** — Data Analyst, spécialité Expertise Économique  

---

## 🏫 Contexte académique
Projet réalisé entre **mars et mai 2022**, sous la supervision de **Nicolas Pasquier**  
dans le cadre du cours *Data Mining & Machine Learning* — Université Côte d’Azur.
