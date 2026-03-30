---
name: ai-first-diagnostic
description: >
  Auto-diagnostic rapide de maturité IA pour une entreprise. Score sur 6 axes (/5),
  positionnement sur 5 niveaux (Découverte → AI-First), coût de l'inaction chiffré,
  3 actions prioritaires personnalisées, roadmap 90 jours. Ce skill devrait être utilisé
  quand l'utilisateur dit "diagnostic", "où en est mon entreprise", "maturité IA",
  "score IA", "évaluer notre niveau IA", ou "/ai-first-diagnostic".
---

# AI First Diagnostic — Auto-diagnostic de maturité IA

Évaluer la maturité IA d'une entreprise en 5 minutes à travers une conversation structurée.
Produire un score actionnable, pas un audit théorique.

## Quand utiliser ce skill

- Avant un premier call prospect (pré-qualification)
- En début d'audit client (cadrage rapide)
- Pour un dirigeant qui veut savoir où en est son entreprise
- En contenu (le diagnostic comme lead magnet)

## Workflow

### Étape 1 — Collecter le contexte (3 questions max)

Poser ces questions UNE PAR UNE, attendre la réponse avant de continuer :

1. "Quelle est votre entreprise, votre secteur, et combien de personnes dans l'équipe ?"
2. "Comment vos équipes utilisent-elles l'IA aujourd'hui ? (pas du tout / quelques personnes testent / c'est structuré / c'est intégré partout)"
3. "Quel est votre plus gros point de friction au quotidien — la tâche qui vous fait perdre le plus de temps ?"

### Étape 2 — Évaluer les 6 axes (score automatique)

Scorer chaque axe de 1 à 5 en se basant sur les réponses :

| Axe | Ce qu'on évalue | Poids |
|-----|----------------|-------|
| Vision & Stratégie | L'IA est-elle dans la stratégie ? Y a-t-il une roadmap ? | 20% |
| Adoption & Usages | Les équipes utilisent-elles l'IA au quotidien ? À quel niveau ? | 20% |
| Compétences & Champions | Y a-t-il des personnes formées ? Un champion IA ? | 20% |
| Process & Workflows | Les process sont-ils cartographiés ? L'IA y est-elle intégrée ? | 15% |
| Outils & Stack | La stack est-elle rationalisée et connectée ? | 15% |
| Gouvernance & ROI | L'impact est-il mesuré ? Y a-t-il une gouvernance ? | 10% |

Score global = somme pondérée des 6 axes.

### Étape 3 — Déterminer le niveau

| Score | Niveau | Label |
|-------|--------|-------|
| 1.0 - 1.5 | 1 | Découverte |
| 1.6 - 2.5 | 2 | Exploration |
| 2.6 - 3.5 | 3 | Structuration |
| 3.6 - 4.5 | 4 | Accélération |
| 4.6 - 5.0 | 5 | AI-First |

### Étape 4 — Calculer le coût de l'inaction

Formule : (nombre d'employés) × 20h/semaine de tâches automatisables × 45€/h moyen × 4.3 semaines × 12 mois.

Ajuster le facteur 20h selon le niveau :
- Niveau 1-2 : 20h (tout est manuel)
- Niveau 3 : 12h (certains process sont optimisés)
- Niveau 4 : 6h (la majorité est automatisée)
- Niveau 5 : 2h (optimisation marginale)

Présenter le coût MENSUEL en premier (plus impactant que l'annuel).

### Étape 5 — Générer le rapport

Produire un rapport structuré avec :

1. **Score global** — X/5, Niveau [Nom]
2. **Radar des 6 axes** — score par axe avec indicateur (🔴 <2, 🟡 2-3.5, 🟢 >3.5)
3. **Top 3 gaps** — les 3 axes les plus faibles avec explication
4. **Coût de l'inaction** — mensuel et annuel, en gras
5. **3 actions prioritaires** — personnalisées selon les gaps, actionnables cette semaine
6. **Roadmap 90 jours** — Mois 1 (comprendre), Mois 2 (tester), Mois 3 (déployer)

### Étape 6 — Recommander l'offre

Mapper le niveau sur l'offre AI Makers adaptée :
- Niveau 1-2 → AI FIRST Phase 1 (Audit + Roadmap) + Formation AI Champions
- Niveau 3 → AI FIRST Phase 2 (Implémentation + Formation avancée)
- Niveau 4 → AI PARTNER (département IA externalisé)
- Niveau 5 → Consulting stratégique ponctuel

## Règles

- Utiliser les mots exacts de l'interlocuteur dans le rapport
- Ne JAMAIS inventer de données — baser les chiffres sur les réponses
- Le coût de l'inaction doit être conservateur (pas exagéré)
- Le rapport doit être envoyable tel quel à un prospect
- Ton : expert, direct, pas commercial — la valeur d'abord
