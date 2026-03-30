---
name: roi-calculator
description: >
  Calcule le ROI d'un projet IA et le coût de l'inaction. Produit un tableau COMEX-ready
  avec heures gagnées, économie financière, coût d'implémentation, délai de payback, et
  ROI à 12 mois. Ce skill devrait être utilisé quand l'utilisateur dit "ROI", "retour sur
  investissement", "combien ça rapporte", "coût de l'inaction", "business case IA",
  "justifier l'investissement", ou "/roi-calculator".
---

# ROI Calculator — Chiffrer l'impact de l'IA

Produire un business case chiffré pour convaincre un COMEX d'investir dans l'IA.
Deux angles : combien ça rapporte (ROI) et combien ça coûte de ne rien faire (coût de l'inaction).

## Quand utiliser ce skill

- Pour convaincre la direction d'investir dans un projet IA
- Dans une proposition commerciale (section investissement)
- Après un audit pour chiffrer les recommandations
- Pour un rapport mensuel client (mesurer l'impact livré)

## Workflow

### Étape 1 — Collecter les données

Poser ces questions UNE PAR UNE :

1. "Quel projet IA voulez-vous chiffrer ?" (description en 1-2 phrases)
2. "Combien de personnes sont impactées par ce projet ?"
3. "Combien de temps chaque personne passe sur cette tâche par semaine ?" (heures)
4. "Quel est le coût horaire moyen chargé dans votre entreprise ?" (si inconnu, utiliser 45€/h)
5. "Quel pourcentage de ce temps pensez-vous que l'IA peut récupérer ?" (si inconnu, utiliser 60%)

### Étape 2 — Calculer les gains

```
Heures récupérées par personne/semaine = Temps actuel × % récupérable
Heures récupérées par semaine (total) = Heures par personne × Nombre de personnes
Heures récupérées par mois = Total semaine × 4.3
Heures récupérées par an = Total mois × 12

Économie mensuelle = Heures/mois × Coût horaire
Économie annuelle = Heures/an × Coût horaire
```

### Étape 3 — Estimer les coûts

| Poste | Estimation | Notes |
|-------|-----------|-------|
| Setup initial | Variable | Audit + configuration + intégrations |
| Formation | Variable | Dépend du nombre de personnes et du niveau |
| Abonnements outils | ~20€/pers/mois | Claude Pro ou équivalent |
| Maintenance mensuelle | ~10% du setup | Ajustements, évolutions, support |
| Accompagnement | Variable | Si AI Makers ou prestataire externe |

Demander à l'utilisateur les coûts réels s'il les connaît. Sinon, estimer conservativement.

### Étape 4 — Calculer le ROI

```
Investissement total (12 mois) = Setup + Formation + (Abonnements × 12) + (Maintenance × 12) + Accompagnement

ROI à 12 mois (%) = ((Économie annuelle - Investissement total) / Investissement total) × 100

Délai de payback (mois) = Investissement total / Économie mensuelle
```

### Étape 5 — Calculer le coût de l'inaction

```
Coût de l'inaction mensuel = Heures perdues/mois × Coût horaire
Coût de l'inaction annuel = Coût mensuel × 12
Coût de l'inaction sur 3 ans = Annuel × 3 (sans compter l'inflation ni l'aggravation)
```

Ajouter les coûts cachés (qualitatifs) :
- Retard concurrentiel (les concurrents avancent)
- Turnover (les talents veulent des outils modernes)
- Erreurs humaines sur les tâches répétitives
- Coût d'opportunité (ce que les équipes feraient avec le temps libéré)

### Étape 6 — Produire le rapport COMEX

Format tableau synthétique :

```
┌──────────────────────────────────────────────────┐
│         BUSINESS CASE IA — [Nom du projet]       │
├──────────────────────────────────────────────────┤
│                                                  │
│  GAINS                                           │
│  Heures récupérées : [X]h/semaine ([Y]h/an)     │
│  Économie mensuelle : [Z]€                       │
│  Économie annuelle : [W]€                        │
│                                                  │
│  INVESTISSEMENT                                  │
│  Coût total sur 12 mois : [A]€                   │
│                                                  │
│  ROI                                             │
│  Retour sur investissement : [B]%                │
│  Délai de payback : [C] mois                     │
│                                                  │
│  COÛT DE L'INACTION                              │
│  Par mois : [D]€                                 │
│  Par an : [E]€                                   │
│  Sur 3 ans : [F]€                                │
│                                                  │
│  RECOMMANDATION                                  │
│  [1-2 phrases : investir / ne pas investir       │
│   / investir progressivement + justification]    │
│                                                  │
└──────────────────────────────────────────────────┘
```

Conclure avec : "Ce projet coûte [A]€, rapporte [W]€/an, se rembourse en [C] mois. Ne rien faire coûte [E]€ par an."

## Règles

- Toujours être conservateur dans les estimations (mieux vaut sous-promettre et sur-délivrer)
- Présenter le coût de l'inaction EN PREMIER — c'est ce qui crée l'urgence
- Si le ROI est négatif ou le payback > 18 mois, le dire honnêtement et proposer un scope réduit
- Ne JAMAIS inventer de données — utiliser les chiffres fournis ou des benchmarks sectoriels documentés
- Le rapport doit être compréhensible par un DG non-tech en 30 secondes
- Toujours proposer un scénario conservateur ET un scénario optimiste
