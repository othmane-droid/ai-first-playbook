---
name: quick-win-finder
description: >
  Identifie et priorise les quick wins d'automatisation IA dans une entreprise.
  Utilise la matrice Temps/Valeur pour scorer chaque opportunité, estime le ROI,
  et produit un plan d'action "cette semaine". Ce skill devrait être utilisé quand
  l'utilisateur dit "quick wins", "par où commencer", "premiers résultats IA",
  "automatiser quoi en premier", "tâches à automatiser", ou "/quick-win-finder".
---

# Quick Win Finder — Trouver les premiers résultats IA en 48h

Identifier les 3-5 tâches à plus fort impact qui peuvent être automatisées CETTE SEMAINE.
Pas de grands projets — des résultats visibles immédiats qui créent la dynamique.

## Quand utiliser ce skill

- En début de mission client (montrer des résultats rapides)
- Quand un prospect dit "par où commencer ?"
- Pour relancer une adoption IA qui stagne
- Après un audit, pour prioriser les premières actions

## Workflow

### Étape 1 — Lister les tâches chronophages

Demander à l'utilisateur de lister ses 10 tâches les plus chronophages.
Format par tâche : nom + qui la fait + temps par semaine + fréquence.

Si l'utilisateur bloque, proposer des exemples par département :
- Commercial : relances, propositions, qualification leads, recherche prospects, CR calls
- Marketing : création contenu, veille, déclinaison multi-format, reporting, social media
- Support : réponses tickets, FAQ, catégorisation, escalades, suivi
- Finance : reporting, rapprochement, factures, relances impayés, tableaux de bord
- Direction : briefings, revues, préparation meetings, suivi KPIs, communication interne
- RH : tri CVs, onboarding, administratif, plannings, évaluations
- Opérations : CR réunions, suivi projets, documentation, coordination, qualité

### Étape 2 — Scorer avec la matrice Temps/Valeur

Pour chaque tâche, évaluer sur 2 axes (1-5) :

**Temps passé** (volume × fréquence × nombre de personnes) :
- 1 = <1h/semaine au total
- 2 = 1-3h/semaine
- 3 = 3-8h/semaine
- 4 = 8-15h/semaine
- 5 = >15h/semaine

**Valeur ajoutée humaine** (la tâche nécessite-t-elle du jugement humain ?) :
- 1 = Purement mécanique (copier-coller, saisie, reformatage)
- 2 = Principalement mécanique avec petites décisions
- 3 = Mixte (exécution + décisions standards)
- 4 = Principalement décisionnel
- 5 = 100% stratégique / créatif / relationnel

### Étape 3 — Classer dans la matrice

```
              TEMPS PASSÉ ÉLEVÉ
                    │
    ┌───────────────┼───────────────┐
    │               │               │
    │   AUTOMATISER │  AUGMENTER    │
    │   EN PREMIER  │  AVEC L'IA    │
    │               │               │
    │  (L'IA fait,  │ (L'IA assiste,│
 VALEUR  vous       │  vous décidez)│
 FAIBLE  vérifiez)  │               │
    │               │               │
    ├───────────────┼───────────────┤
    │               │               │
    │   ÉLIMINER    │  PROTÉGER     │
    │   OU DÉLÉGUER │               │
    │               │ (Tâches à     │
    │  (Pourquoi    │  haute valeur,│
    │   le faites-  │  gardez-les   │
    │   vous ?)     │  humaines)    │
    │               │               │
    └───────────────┼───────────────┘
                    │
              TEMPS PASSÉ FAIBLE
                         VALEUR HAUTE →
```

### Étape 4 — Prioriser les quick wins

Score Quick Win = Temps passé × (6 - Valeur ajoutée) × Facilité d'implémentation

Facilité d'implémentation (1-3) :
- 3 = Faisable avec un prompt Claude (pas d'intégration)
- 2 = Nécessite une connexion outil (Gmail, Notion, etc.)
- 1 = Nécessite un développement custom (agent, workflow n8n)

Classer les tâches par score décroissant. Les 3-5 premiers = les quick wins.

### Étape 5 — Produire le plan d'action

Pour chaque quick win, générer une fiche :

```
QUICK WIN #[N] : [Nom de la tâche]

Département : [qui]
Temps actuel : [X]h/semaine
Temps après IA : [Y]h/semaine (estimation)
Gain : [X-Y]h/semaine = [€/mois] économisés

Comment l'automatiser :
→ Étape 1 : [action concrète]
→ Étape 2 : [action concrète]
→ Étape 3 : [action concrète]

Outil : [Claude Pro / Claude Co-Work / n8n / autre]
Temps de mise en place : [estimation]
Qui le fait : [champion IA du département]

Résultat visible : [ce que la personne verra de différent dès lundi]
```

### Étape 6 — Calculer le ROI total

Agréger les gains :
- Heures gagnées par semaine (tous quick wins)
- Économie mensuelle (heures × coût horaire moyen)
- Économie annuelle
- Comparaison avec le coût de mise en place

Présenter : "Ces [N] quick wins libèrent [X]h/semaine, soit [Y]€/mois. Mise en place en [Z] jours."

## Règles

- Maximum 5 quick wins — au-delà, l'exécution patine
- Le premier quick win doit être réalisable en 48h avec ZÉRO budget
- Prioriser l'impact visible (ce que les gens voient) sur l'impact théorique
- Ne pas confondre quick win et projet structurant — un quick win prend max 1 semaine
- Toujours calculer le ROI en euros, pas juste en heures
