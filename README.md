# 🧠 Baromètre de la Santé Mentale des Étudiants

> Analyse statistique des facteurs de risque de burnout chez les étudiants —
> identification du manque de sommeil et de la surcharge académique comme premiers leviers d'action.

![R](https://img.shields.io/badge/R-276DC3?style=flat&logo=r&logoColor=white)
![ggplot2](https://img.shields.io/badge/ggplot2-EE4266?style=flat)
![RMarkdown](https://img.shields.io/badge/R_Markdown-blue?style=flat)
![Excel](https://img.shields.io/badge/Excel-217346?style=flat&logo=microsoft-excel&logoColor=white)

---

## 📌 Contexte

Dans un contexte de montée des problématiques de santé mentale en milieu universitaire,
ce projet analyse un dataset de santé publique (Kaggle) pour identifier les facteurs
de risque de burnout chez les étudiants et produire des recommandations actionnables
à destination d'une direction RH.

**Période :** Février 2026 – Avril 2026

---

## 🎯 Objectifs

- Nettoyer et préparer un dataset de santé publique avec R
- Identifier statistiquement les facteurs les plus associés au burnout étudiant
- Produire des visualisations analytiques lisibles par un public non technique
- Rédiger une note de synthèse avec recommandations opérationnelles

---

## 📂 Structure du projet
student-mental-health/
├── data/
│   ├── raw/                  # Dataset original Kaggle (non versionné)
│   └── processed/            # Données nettoyées
├── scripts/
│   ├── 01_cleaning.R         # Nettoyage et recodage
│   ├── 02_analysis.R         # Tests statistiques
│   └── 03_visualizations.R   # Graphiques ggplot2
├── output/
│   ├── figures/              # Graphiques exportés
│   └── report/               # Rapport HTML généré
├── report/
│   └── barometre_sante_mentale.Rmd
├── note_synthese_RH.pdf
└── README.md

---

## 📊 Dataset

- **Source :** [Student Mental Health — Kaggle](https://www.kaggle.com/datasets/shariful07/student-mental-health)
- **Variables clés :** âge, genre, année d'études, GPA, qualité du sommeil,
  niveau de stress, anxiété, dépression, burnout
- **Non versionné** : télécharge le CSV depuis le lien ci-dessus
  et place-le dans `data/raw/`

---

## 🔬 Méthodologie

### 1. Nettoyage (`01_cleaning.R`)
- Recodage des variables catégorielles (Oui/Non → 0/1)
- Gestion des valeurs manquantes (suppression ou imputation selon le taux)
- Normalisation des noms de colonnes
- Export du dataset nettoyé dans `data/processed/`

### 2. Analyse statistique (`02_analysis.R`)
- Matrice de corrélations entre variables numériques
- **t-test** : comparaison des niveaux de stress selon le genre
- **ANOVA** : comparaison du burnout selon l'année d'études
- Identification des variables les plus prédictives du burnout

### 3. Visualisations (`03_visualizations.R`)
- Heatmap des corrélations
- Boxplots du burnout par profil (genre, année, GPA)
- Distributions commentées des variables clés

---

## 💡 Principaux résultats

| Facteur | Impact sur le burnout |
|---|---|
| Manque de sommeil | ⬆️ Fort — corrélation positive significative |
| Surcharge académique | ⬆️ Fort — premier facteur identifié par ANOVA |
| Niveau d'anxiété | ⬆️ Modéré — lié au stress perçu |
| Genre | ➡️ Faible — différence non significative |

---

## 📋 Recommandations RH (synthèse)

1. **Plages de sommeil** — sensibiliser aux impacts du manque de sommeil dès la L1
2. **Charge de travail** — réviser la répartition des évaluations sur le semestre
3. **Dispositifs d'écoute** — renforcer les cellules psychologiques en période d'examens

> Voir la note complète : [`note_synthese_RH.pdf`](./note_synthese_RH.pdf)

---

## 🛠️ Stack technique

| Outil | Usage |
|---|---|
| R — dplyr / tidyr | Nettoyage et transformation des données |
| R — ggplot2 | Visualisations analytiques |
| R Markdown | Rapport reproductible |
| Excel | Contrôle qualité et vérifications |
| Git | Versioning |

---

## ▶️ Reproduire l'analyse

```r
# 1. Cloner le repo
# 2. Télécharger le dataset Kaggle dans data/raw/
# 3. Lancer les scripts dans l'ordre

source("scripts/01_cleaning.R")
source("scripts/02_analysis.R")
source("scripts/03_visualizations.R")

# 4. Générer le rapport
rmarkdown::render("report/barometre_sante_mentale.Rmd")
```

---

*Fresnel Mbouma — Master Big Data, EPITECH · 2026*
