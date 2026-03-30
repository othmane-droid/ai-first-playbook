---
name: weekly-review
description: "Revue hebdomadaire COO. Scanne le pipeline Notion, les KPIs financiers, les projets actifs, les tâches en retard, l'inbox à trier. Génère un résumé exécutif + les 3 priorités de la semaine suivante. Met à jour INDEX.md automatiquement."
---

# Weekly Review — Revue hebdomadaire AI Makers

Revue COO du vendredi : état de l'entreprise en 5 minutes, prochaines priorités, rien qui passe entre les mailles.

## Quand utiliser ce skill

L'utilisateur dit : "revue de la semaine", "weekly review", "bilan semaine", "on fait le point", "revue vendredi", "/weekly-review", ou tout ce qui ressemble à un check-up hebdomadaire.

## Contexte

- **Rituel** : vendredi matin (voir `02_Areas/Strategie_CEO/semaine-type-ceo.md`)
- **Output principal** : mise à jour de `INDEX.md` à la racine du second brain
- **Sources** : Notion (projets, CRM, To-Do, finance), second brain, Google Calendar, Gmail

## Workflow

### Étape 1 — Scanner les projets actifs

Requêter la base Projets Notion (`244c2daa-75c7-809f-affd-d3dae42c4a50`) :
- Filtrer : État = "En cours"
- Pour chaque projet : nom, priorité, dernière mise à jour, personne assignée

Lire les `contexte-client.md` dans `01_Projects/Clients_Actifs/` pour croiser avec le contexte local.

**Construire un tableau :**

| Client | Mission | Statut | Prochaine action | Alerte ? |
|---|---|---|---|---|
| [Client] | [Mission] | [En cours / Bloqué] | [Action concrète] | [Oui/Non + raison] |

**Alertes automatiques :**
- Projet sans mise à jour depuis > 7 jours → alerte
- Projet marqué "En cours" mais aucune sous-page modifiée → alerte
- Projet sans date de fin définie → alerte

### Étape 2 — Scanner le pipeline commercial

Requêter le CRM Notion (`a34b9c7f-b758-443c-aac4-9dfa42f66599`) :
- Prospects actifs (pas encore clients)
- Dernière interaction (date + type)
- Montant potentiel

**Construire un tableau :**

| Prospect | Offre | Montant | Dernière interaction | Prochaine action |
|---|---|---|---|---|
| [Prospect] | [Offre] | [X€] | [Date — type] | [Relancer / Call / Proposition] |

**Alertes :**
- Prospect sans interaction depuis > 10 jours → alerte relance
- Proposition envoyée sans réponse > 5 jours → alerte

### Étape 3 — Scanner les tâches

Requêter la To-Do List Notion (`4dfa47bcd97a45d0981fbe25d6751609`) :
- Tâches avec statut "A faire" ou "En cours"
- Trier par priorité (P1 d'abord)
- Identifier les tâches en retard (créées il y a > 5 jours et toujours "A faire")

**Résumé :**
- X tâches P1 en attente
- X tâches en retard
- X tâches terminées cette semaine

### Étape 4 — Scanner les finances (si données disponibles)

Checker la page Finance Hub Notion (`2ffc2daa-75c7-81ed-969d-c7a750fe8b2e`) :
- MRR actuel
- Factures en attente / impayés
- Dépenses du mois

Si les données ne sont pas à jour dans Notion, noter "Finance : données à mettre à jour" comme action.

### Étape 5 — Scanner le calendrier de la semaine suivante

Via Google Calendar MCP (`gcal_list_events`) :
- Lister les meetings de la semaine prochaine
- Identifier les meetings qui nécessitent une préparation (→ skill `/meeting-prep-brief`)
- Repérer les journées trop chargées (> 3 calls)

### Étape 6 — Scanner l'inbox du second brain

Lister le contenu de `00_Inbox/` :
- Fichiers non triés
- Proposer le rangement PARA pour chacun

### Étape 7 — Générer le résumé exécutif

Afficher dans la conversation un résumé structuré :

```markdown
# Revue Hebdo — Semaine du [date]

## Santé globale : [🟢 / 🟡 / 🔴]

### Clients actifs
[Tableau étape 1]

### Pipeline commercial
[Tableau étape 2]
**Pipeline total** : [X]€ potentiel

### Tâches
- P1 en attente : [X]
- En retard : [X]
- Terminées cette semaine : [X]

### Finance
- MRR : [X]€
- Impayés : [X]€
- [Alertes si pertinent]

### Semaine prochaine
- [X] meetings planifiés
- Meetings à préparer : [liste]
- Journées chargées : [jours]

### Inbox
- [X] fichiers à trier

## 3 Priorités semaine prochaine

1. **[Priorité 1]** — [Pourquoi c'est la priorité, action concrète]
2. **[Priorité 2]** — [Pourquoi, action]
3. **[Priorité 3]** — [Pourquoi, action]

## Actions immédiates
- [ ] [Action 1 — la plus urgente]
- [ ] [Action 2]
- [ ] [Action 3]
```

### Étape 8 — Mettre à jour INDEX.md

Mettre à jour automatiquement le fichier `INDEX.md` à la racine du second brain avec :
- Les 3 priorités de la semaine
- Le pipeline mis à jour
- Les KPIs actualisés
- La revue de la semaine écoulée

**Ne pas écraser** les sections manuelles — insérer/mettre à jour les sections concernées uniquement.

### Étape 9 — Proposer les actions

Après le résumé, proposer :
1. Les relances commerciales à faire (avec draft si besoin)
2. Les meetings à préparer (lancer `/meeting-prep-brief` si demandé)
3. Le tri de l'inbox
4. Toute amélioration système repérée pendant la revue

## Indicateur de santé globale

| Couleur | Critères |
|---|---|
| 🟢 Vert | Tous les projets avancent, pipeline > 3 prospects actifs, pas d'impayé, tâches P1 sous contrôle |
| 🟡 Jaune | 1 projet bloqué OU pipeline < 3 prospects OU 1 impayé OU tâches P1 en retard |
| 🔴 Rouge | 2+ projets bloqués OU pipeline vide OU impayés > 30 jours OU aucune tâche P1 terminée cette semaine |

## Fichiers clés

| Ressource | ID / Chemin |
|---|---|
| INDEX.md | Racine du second brain |
| Semaine-type | `02_Areas/Strategie_CEO/semaine-type-ceo.md` |
| Base Projets | `244c2daa-75c7-809f-affd-d3dae42c4a50` |
| CRM | `a34b9c7f-b758-443c-aac4-9dfa42f66599` |
| To-Do List | `4dfa47bcd97a45d0981fbe25d6751609` |
| Finance Hub | `2ffc2daa-75c7-81ed-969d-c7a750fe8b2e` |
| Today.md | `06_Todo/today.md` |
