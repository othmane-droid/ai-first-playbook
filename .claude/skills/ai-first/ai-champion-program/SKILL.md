---
name: ai-champion-program
description: >
  Conçoit un programme AI Champions pour une entreprise. Identifie les meilleurs candidats
  par département, crée le parcours de formation en 3 niveaux (Pro → Co-Work → Code),
  définit les KPIs de succès, et génère le plan de déploiement. Ce skill devrait être utilisé
  quand l'utilisateur dit "champions IA", "former mes équipes", "programme de formation IA",
  "identifier les champions", "adoption IA équipes", ou "/ai-champion-program".
---

# AI Champion Program — Former les moteurs de la transformation

Concevoir un programme AI Champions qui transforme 2-3 personnes motivées en moteurs
de l'adoption IA pour toute l'entreprise. Un champion formé = 10 personnes embarquées.

## Quand utiliser ce skill

- Après un audit IA (Phase 1 terminée, passage à l'implémentation)
- Quand un client veut former ses équipes mais ne sait pas par où commencer
- Pour structurer l'offre Formation AI Champions d'AI Makers

## Workflow

### Étape 1 — Cartographier l'entreprise

Poser ces questions UNE PAR UNE :

1. "Combien de départements dans l'entreprise ? Lesquels ?"
2. "Y a-t-il déjà des personnes qui utilisent l'IA de façon informelle ? Qui ?"
3. "Quel est le niveau de résistance au changement ? (faible / moyen / fort)"
4. "Le DG/direction utilise-t-il personnellement l'IA ?"

### Étape 2 — Identifier les candidats champions

Pour chaque département, identifier le meilleur candidat selon 4 critères :

| Critère | Poids | Ce qu'on cherche |
|---------|-------|-----------------|
| Appétence | 30% | Curiosité naturelle pour l'IA, teste déjà des outils |
| Influence | 25% | Respecté par ses pairs, les gens l'écoutent |
| Process knowledge | 25% | Connaît les process du département dans le détail |
| Disponibilité | 20% | A du temps à consacrer (2-4h/semaine) |

Produire un tableau : Département → Candidat → Score /4 → Justification

### Étape 3 — Concevoir le parcours de formation

3 niveaux progressifs, chacun débloque le suivant :

**Niveau 1 — Claude Pro (Semaines 1-2)**
Tout le monde. 2h/semaine.
- Créer ses Projects par client/sujet
- Produire des Artifacts professionnels (rapports, emails, analyses)
- Utiliser des Skills (instructions réutilisables par métier)
- Cas d'usage concrets du département

Validation : chaque participant a configuré ses Projects et produit 3 Artifacts professionnels.

**Niveau 2 — Claude Co-Work (Semaines 3-4)**
Champions + équipes motivées. 2h/semaine.
- Déléguer des tâches multi-étapes à Claude
- Connecter les outils (Gmail, Drive, Notion, Slack)
- Collaborer en équipe sur les livrables
- Automatiser les tâches répétitives

Validation : chaque champion a connecté 2+ outils et automatisé 1 workflow complet.

**Niveau 3 — Claude Code (Mois 2+)**
Champions avancés uniquement. 2h/semaine.
- Créer des outils internes sans coder
- Builder des agents IA spécialisés
- Automatiser des workflows complexes
- Former les autres membres de l'équipe

Validation : chaque champion a créé 1 outil utilisé par l'équipe.

### Étape 4 — Définir les KPIs

| KPI | Cible M1 | Cible M3 | Comment mesurer |
|-----|----------|----------|----------------|
| Taux d'adoption | 50% de l'équipe utilise Claude 1x/semaine | 80% | Sondage mensuel |
| Temps gagné | 3-5h/semaine/personne | 8-12h/semaine/personne | Avant/après par tâche |
| Champions actifs | 1 par département | 2 par département | Personnes qui forment d'autres |
| Workflows en prod | 2 | 5+ | Comptage dans n8n/Claude |
| Satisfaction | NPS > 30 | NPS > 50 | Sondage trimestriel |

### Étape 5 — Générer le plan de déploiement

Produire un plan structuré :

```
Semaine 0 : Kick-off — Présentation du programme au COMEX + identification des champions
Semaine 1-2 : Formation Niveau 1 (Claude Pro) — tous les participants
Semaine 3-4 : Formation Niveau 2 (Claude Co-Work) — champions + motivés
Semaine 5-8 : Champions en autonomie — ils forment leurs collègues
Mois 2-3 : Formation Niveau 3 (Claude Code) — champions avancés
Mois 3 : Bilan — KPIs, ROI mesuré, décision de continuation
```

### Étape 6 — Quick wins par département

Pour chaque département, identifier 1 quick win réalisable en 48h :

- **Commercial** → Email de relance IA personnalisé (gain : 3-5h/semaine)
- **Marketing** → Décliner les 5 meilleurs contenus en 3 formats (15 contenus en 2h)
- **Support** → Catégoriser les 50 derniers tickets + FAQ auto (-30% tickets)
- **Finance** → Résumé automatique des 3 derniers rapports mensuels
- **Direction** → Briefing du lundi avec priorités et risques
- **RH** → Scoring CV par rapport à la fiche de poste (tri 5x plus rapide)
- **Opérations** → CR de réunion automatisé (45 min → 5 min)

## Règles

- Le DG/direction DOIT être impliqué (les entreprises qui réussissent ont 3x plus d'engagement direction)
- Ne jamais forcer — montrer les résultats, les sceptiques se convertissent seuls
- Commencer par les quick wins visibles — le premier résultat doit arriver en 48h
- Adapter le rythme au niveau réel des équipes — pas tout le monde au même niveau
- Un programme qui ne mesure pas le ROI est un programme qui va mourir
