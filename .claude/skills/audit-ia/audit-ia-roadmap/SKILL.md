---
name: audit-ia-roadmap
description: >
  Génère une roadmap d'implémentation IA 3/6/12 mois à partir des findings de l'audit.
  Séquence les quick wins, fondations, et initiatives stratégiques avec jalons, owners,
  budgets estimés, KPIs de succès, et dépendances. Mappe sur les 5 systèmes du Playbook
  et les 9 niveaux de maturité (niveau actuel → niveau cible). Utilise après /priorite-ranker
  ou comme livrable final de l'audit AI FIRST Phase 1.
argument-hint: "[nom-entreprise]"
---

# Roadmap IA — Générateur

Transforme les opportunités priorisées en une roadmap exécutable 3/6/12 mois. C'est le livrable qui fait passer le client de "on sait quoi faire" à "on sait dans quel ordre le faire, avec qui, en combien de temps, et comment mesurer le succès".

**Ce livrable est le cœur de l'audit AI FIRST Phase 1.** C'est ce pour quoi le client paie. C'est aussi la garantie : "pas de roadmap claire = audit remboursé à 100%".

---

## Règles de conduite

- **Langue** : français
- **Réaliste** : pas de promesses irréalistes. Mieux vaut sous-promettre et sur-délivrer.
- **Séquencé** : l'ordre compte. Chaque phase construit sur la précédente.
- **Chiffré** : chaque jalon a un KPI mesurable, un délai, et un budget estimé.
- **Adapté au niveau** : la roadmap s'adapte au niveau de maturité actuel (on ne propose pas des agents autonomes à un Niveau 1).
- **Actionnable** : chaque ligne doit être exécutable. Pas de "améliorer les process" — oui mais COMMENT.

---

## Ce dont j'ai besoin

1. **Matrice de priorités** (du `/priorite-ranker`) — opportunités classées
2. **Score de maturité** (du `/diagnostic-maturite`) — niveau actuel + cible
3. **Synthèses département** (du `/synthese-departement`) — pour les détails par département
4. **Contexte entreprise** : taille, budget estimé, capacité interne (DSI ? techs ?), AI Champions identifiés
5. **Priorités stratégiques du DG** (du call R1 ou des interviews direction)

---

## Logique de construction

### Étape 1 — Définir le niveau cible

| Niveau actuel | Niveau cible réaliste à 12 mois | Progression |
|---|---|---|
| 1-2 (Fondation) | 3-4 (Mise à l'échelle) | +2 niveaux |
| 3-4 (Mise à l'échelle) | 5-6 (Augmentation) | +2 niveaux |
| 5-6 (Augmentation) | 7 (Coéquipiers IA) | +1 niveau |
| 7+ (Maîtrise) | 8-9 (Plateforme / Adaptatif) | Optimisation continue |

**Règle** : +2 niveaux en 12 mois est réaliste. +3 est ambitieux. +4 est irréaliste — ne pas le promettre.

### Étape 2 — Séquencer en 3 phases

**Phase 1 — Quick Wins (Mois 1-3)**
- Objectif : résultats visibles, crédibilité, momentum
- Critères : Impact élevé + Faisabilité haute, 2-8 semaines chacun
- Budget : faible (5-15K€ total)
- Nombre : 2-4 quick wins max
- Résultat attendu : progression d'1 niveau sur la pyramide

**Phase 2 — Fondations (Mois 3-6)**
- Objectif : systèmes structurants, connecter les données, former les équipes
- Critères : Impact élevé + Faisabilité moyenne, 2-3 mois chacun
- Budget : moyen (15-30K€ total)
- Nombre : 2-3 projets structurants
- Résultat attendu : les 5 systèmes de base en place

**Phase 3 — Scale (Mois 6-12)**
- Objectif : automatisation avancée, agents autonomes, AI Champions formés
- Critères : Impact élevé + Faisabilité basse/moyenne, 3-6 mois
- Budget : variable (20-50K€ selon ambition)
- Nombre : 1-2 initiatives stratégiques + programme AI Champions
- Résultat attendu : niveau cible atteint, équipes autonomes

### Étape 3 — Assigner les owners

Pour chaque jalon :
- **Owner interne** : qui porte ça côté client (AI Champion si identifié)
- **Owner AI Makers** : qui livre côté nous (consultant, ingénieur IA, expert n8n)
- **Sponsor** : qui valide et débloque les ressources (COMEX)

### Étape 4 — Définir les KPIs de succès

Chaque phase a des KPIs mesurables :

| Type de KPI | Exemples |
|---|---|
| **Temps libéré** | Heures/semaine récupérées par le process automatisé |
| **Marge augmentée** | €/mois économisés ou revenus supplémentaires |
| **Adoption** | % d'utilisation par les équipes concernées |
| **Qualité** | Taux d'erreur avant/après, NPS, satisfaction |
| **Scalabilité** | L'initiative peut-elle être étendue sans recruter proportionnellement ? |

### Étape 5 — Calculer le ROI cumulé

```
ROI Phase 1 = Σ (savings quick wins) - investissement Phase 1
ROI Phase 1+2 = ROI Phase 1 + Σ (savings fondations) - investissement Phase 2
ROI 12 mois = ROI cumulé - investissement total

Payback = mois où ROI cumulé > 0
```

---

## Mapping progression → 5 Systèmes du Playbook

| Phase | Systèmes à déployer | Résultat |
|---|---|---|
| Phase 1 (Quick Wins) | **Système 2** (Dashboard DG) + **Workflows IA** (1-2 automatisations) | Pilotage + premiers gains de temps |
| Phase 2 (Fondations) | **Système 1** (Second Brain) + **Système 4** (Acquisition) ou **Système 5** (Marketing) | Knowledge base + machine commerciale ou contenu |
| Phase 3 (Scale) | **Système 3** (SEO/GEO) + agents avancés + **AI Champions** | Visibilité + autonomie + formation |

**Adapter selon le client** — si le besoin n°1 est commercial, Système 4 passe en Phase 1. Si c'est le contenu, Système 5 en Phase 1. Le tableau ci-dessus est un défaut, pas une règle.

---

## Transitions entre niveaux de maturité

Pour chaque transition, voici les actions concrètes :

### Niveau 1-2 → Niveau 3-4 (Phase 1-2)
1. Cartographier les usages IA actuels (shadow AI)
2. Choisir UN pilote (le process le plus douloureux, le plus facile à mesurer)
3. Standardiser 1 outil IA pour toute l'équipe
4. Créer 10 prompts métier partagés
5. Implémenter un Second Brain (base de connaissances)
6. Connecter l'IA à UNE source de données interne

### Niveau 3-4 → Niveau 5-6 (Phase 2-3)
1. Automatiser 3 workflows métier complets (bout en bout)
2. Connecter les systèmes entre eux (CRM ↔ ERP ↔ reporting)
3. Déployer des agents IA spécialisés par fonction
4. Former les équipes en profondeur (pas juste "essayez ChatGPT")
5. Mesurer les 4 KPIs : temps libéré, marge, adoption, scalabilité

### Niveau 5-6 → Niveau 7+ (Phase 3)
1. Chaque employé a un copilot IA entraîné sur son rôle
2. Agents 24/7 sur les tâches critiques
3. Dashboard prédictif (pas juste descriptif)
4. AI Champions certifiés et autonomes
5. Test du retrait : "retirer l'IA = impact significatif"

---

## Template de sortie

```markdown
# Roadmap d'Implémentation IA — [Nom Entreprise]

**Date** : [Date]
**Méthodologie** : AI Makers — Roadmap Generator
**Horizon** : 12 mois (3 phases)
**Niveau actuel** : [X]/9 (Phase [X] — [Nom])
**Niveau cible à 12 mois** : [Y]/9 (Phase [Y] — [Nom])

---

## Résumé exécutif

[3-5 phrases. Où en est l'entreprise, où elle sera dans 12 mois, les 3 jalons clés, le ROI attendu.]

**Investissement total estimé** : [X]€ sur 12 mois
**ROI attendu** : [Y]€/an de savings + [gains qualitatifs]
**Payback** : [N] mois

---

## Vision : Avant → Après

### Aujourd'hui (Niveau [X])
[3-5 phrases décrivant la situation actuelle — avec les mots du client]

### Dans 12 mois (Niveau [Y])
[3-5 phrases décrivant la cible — concrète, pas une vision floue]

---

## Phase 1 — Quick Wins (Mois 1-3)

**Objectif** : Résultats visibles. Crédibilité. Momentum.
**Budget estimé** : [X]€
**Niveau de maturité visé** : [actuel] → [actuel +1]

### Jalon 1.1 — [Nom du quick win] (Semaines 1-[X])

| Dimension | Détail |
|---|---|
| **Ce qu'on fait** | [Description concrète — 2-3 phrases] |
| **Système Playbook** | [Système X — Nom] |
| **Département** | [Département concerné] |
| **Owner interne** | [Nom / rôle — AI Champion si identifié] |
| **Owner AI Makers** | [Rôle — consultant, ingénieur IA, expert n8n] |
| **Délai** | [X semaines] |
| **Budget** | [X]€ |
| **KPI de succès** | [Métrique mesurable — ex: "reporting hebdo passe de 8h à 1h"] |
| **Dépendances** | [Accès données, validation DG, etc.] |

**Cas similaire** : [Type entreprise] → [résultat chiffré]

### Jalon 1.2 — [Nom]
[Même structure]

### Jalon 1.3 — [Nom]
[Même structure]

**Résultat Phase 1** :
- [X] heures/semaine récupérées
- [Y]€/an économisés
- Score maturité : [actuel] → [actuel +1]
- Crédibilité établie pour Phase 2

---

## Phase 2 — Fondations (Mois 3-6)

**Objectif** : Systèmes structurants. Connecter les données. Former les équipes.
**Budget estimé** : [X]€
**Niveau visé** : [actuel +1] → [actuel +2]
**Prérequis** : Phase 1 réussie (quick wins livrés et adoptés)

### Jalon 2.1 — [Nom du projet structurant]

| Dimension | Détail |
|---|---|
| **Ce qu'on fait** | [Description] |
| **Système Playbook** | [Système X] |
| **Département(s)** | [Départements concernés] |
| **Owner interne** | [Nom / rôle] |
| **Owner AI Makers** | [Rôle] |
| **Délai** | [X mois] |
| **Budget** | [X]€ |
| **KPI de succès** | [Métrique mesurable] |
| **Dépendances** | [Quick wins Phase 1 adoptés, intégrations, formation] |

### Jalon 2.2 — [Nom]
[Même structure]

### Formation — AI Champions Programme

| Dimension | Détail |
|---|---|
| **Public** | [X] AI Champions identifiés |
| **Format** | [Mois 1: fondations → Mois 2: expérimentation → Mois 3: scale] |
| **Objectif** | Champions autonomes, capables de maintenir et étendre les systèmes |
| **KPI** | Chaque champion a créé et déployé 1 workflow en autonomie |

**Résultat Phase 2** :
- [X] systèmes en production
- [Y] workflows automatisés
- [Z] personnes formées
- Score maturité : [actuel +1] → [actuel +2]

---

## Phase 3 — Scale (Mois 6-12)

**Objectif** : Automatisation avancée. Agents autonomes. Organisation AI-First.
**Budget estimé** : [X]€
**Niveau visé** : [actuel +2] → [cible]
**Prérequis** : Phase 2 réussie, AI Champions opérationnels

### Jalon 3.1 — [Nom de l'initiative stratégique]
[Même structure que les jalons précédents]

### Jalon 3.2 — [Nom]
[Même structure]

**Résultat Phase 3** :
- Niveau cible [Y] atteint
- [X] agents IA en production 24/7
- AI Champions autonomes
- Test du retrait : "retirer l'IA impacterait la performance"

---

## ROI cumulé

| Phase | Investissement | Savings/an | ROI cumulé | Payback |
|---|---|---|---|---|
| Phase 1 (M1-3) | [X]€ | [Y]€/an | [Y-X]€ | [N] mois |
| Phase 2 (M3-6) | [X]€ | [Y]€/an | [cumulé]€ | — |
| Phase 3 (M6-12) | [X]€ | [Y]€/an | [cumulé]€ | — |
| **Total 12 mois** | **[X]€** | **[Y]€/an** | **[cumulé]€** | **[N] mois** |

> **Investissement total : [X]€. Retour : [Y]€/an. Payback en [N] mois.**
> Chaque mois de retard = [coût inaction/12]€ de perdu.

---

## Timeline visuelle

```
M1        M2        M3        M4        M5        M6        M7-M12
├─ QW1 ──┤         │         │         │         │         │
│    ├─ QW2 ──┤    │         │         │         │         │
│         ├─ QW3 ─┤│         │         │         │         │
│         │        ├── Fondation 1 ────┤         │         │
│         │        │├── Fondation 2 ───┤         │         │
│         │        │├── AI Champions ──────────────┤        │
│         │        │         │         │├── Scale 1 ────────┤
│         │        │         │         │ ├── Scale 2 ───────┤
├─ PHASE 1 ───────┤├── PHASE 2 ───────┤├── PHASE 3 ───────┤
  Quick Wins          Fondations           Scale
```

---

## Jalons de validation (Go/No-Go)

| Checkpoint | Date | Critères de passage |
|---|---|---|
| Go Phase 2 | Fin Mois 3 | Quick wins livrés + adoptés + KPIs atteints |
| Go Phase 3 | Fin Mois 6 | Systèmes structurants en prod + Champions en formation |
| Bilan 12 mois | Fin Mois 12 | Niveau cible atteint + ROI mesuré |

---

## Risques et mitigations

| Risque | Probabilité | Impact | Mitigation |
|---|---|---|---|
| Résistance au changement | [Haute/Moy/Faible] | [Impact] | Approche pilote + AI Champions |
| Données pas prêtes | [Probabilité] | [Impact] | Nettoyage en Phase 1 |
| Perte de sponsor COMEX | [Probabilité] | [Impact] | Résultats rapides (Phase 1) = maintien du sponsorship |
| Turnover AI Champion | [Probabilité] | [Impact] | Former 2+ champions par département |
| Budget réduit en cours de route | [Probabilité] | [Impact] | Phase 1 autofinancée par les savings |

---

## Offre AI Makers recommandée

| Phase | Offre | Budget | Logique |
|---|---|---|---|
| Phase 1 | [AI FIRST P1 / AI PARTNER / AI WAREHOUSE] | [X]€ | [Pourquoi cette offre] |
| Phase 2 | [Offre] | [X]€ | [Pourquoi] |
| Phase 3 | [Offre] | [X]€ | [Pourquoi] |

---

## Prochaines étapes

1. Valider cette roadmap avec la direction
2. Assigner les owners internes pour chaque jalon Phase 1
3. Planifier le kick-off Phase 1 (Quick Win #1)
4. Signer l'engagement Phase 1 → [lien vers la proposition commerciale]

**Garantie** : pas de roadmap claire = audit remboursé à 100%.

---

*Roadmap réalisée avec la méthodologie AI Makers — aimakers.fr*
```

---

## Intégration pipeline

| Skill | Ce qu'il reçoit | Section |
|---|---|---|
| `/priorite-ranker` | Matrice des priorités (input principal) | Jalons |
| `/diagnostic-maturite` | Score actuel + cible | Vision avant/après |
| `/synthese-departement` | Détails par département | Jalons par département |
| `/briefing-comex` | Roadmap résumée pour slide 7 | Timeline + ROI |
| `/proposal` | Budget par phase + ROI pour la proposition | Offre recommandée + ROI |

---

## Tips

- **Commencer simple.** Phase 1 = ce qui marche EN PREMIER, pas ce qui est le plus impressionnant.
- **Chaque phase finance la suivante.** Les savings de Phase 1 justifient l'investissement Phase 2.
- **Pas plus de 3-4 jalons par phase.** Au-delà, ça devient ingérable.
- **Les Go/No-Go sont réels.** Si Phase 1 n'est pas adoptée, ne pas lancer Phase 2 — diagnostiquer pourquoi.
- **Former AVANT de déployer.** L'adoption sans formation = 15%. Avec formation = 65%.
