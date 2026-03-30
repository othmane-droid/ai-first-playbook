---
name: post-call
description: Automatise le suivi post-call — CR structuré (Notion + second brain), mise à jour CRM, email de suivi en brouillon Gmail (avec brochure + livre blanc pour les prospects), tâche de suivi Notion. Couvre 4 types de calls (découverte R1, suivi client, closing, interne). Ce skill devrait être utilisé quand l'utilisateur dit "post-call", "on vient de finir le call", "résumé du call", "CR du call", "suivi après le call", ou tout ce qui suit un meeting commercial ou client.
---

# Post-Call — Suivi automatisé après chaque call

Combler le trou entre le call et l'action. Chaque call doit produire un CR, une mise à jour CRM, un email de suivi, et une tâche — automatiquement.

## Contexte

Le problème : les briefs pré-call sont excellents (via `/meeting-prep-brief`), mais après le call, rien ne part. Pas de propo, pas de relance, pas de suivi. Ce skill ferme cette boucle.

## Déclenchement

L'utilisateur dit : "post-call [Nom]", "on vient de finir le call avec [Nom]", "CR du call [Nom]", "/post-call", ou dicte un résumé vocal après un meeting.

## Input — Récupérer la matière première

### Sources à collecter (en parallèle)

1. **Résumé vocal de l'utilisateur** — S'il dicte un résumé, c'est la source prioritaire. Transcrire et structurer.
2. **Fireflies** — Chercher la transcription du call via `fireflies_get_transcripts` puis `fireflies_get_transcript` et `fireflies_get_summary`. Filtrer par date du jour et nom du participant.
3. **Brief pré-call** — Chercher dans le second brain : `01_Projects/Clients_Actifs/[NomClient]*/` ou dans Notion (base Projets `244c2daa-75c7-809f-affd-d3dae42c4a50`).
4. **CRM Notion** — Fiche client/prospect dans la base Clients (`collection://524ce56c-ccb5-4451-8717-8f9e877ada45`). Récupérer : statut actuel, contact principal, email, notes, historique.
5. **Google Calendar** — Vérifier le meeting dans le calendrier pour les participants et l'heure exacte.

### Détection du type de call

Identifier le type automatiquement à partir du contexte :

| Type | Signaux |
|---|---|
| **Call découverte (R1)** | Prospect dans le CRM (statut "Prospect"), premier échange, pas de mission en cours |
| **Call suivi client** | Client actif dans le CRM, mission en cours, point de suivi |
| **Call closing** | Négociation en cours, discussion pricing/contrat/conditions |
| **Call interne** | Participants = équipe AI Makers (Walid, Houcine, Sawt, etc.) |

Si le type n'est pas clair, demander à l'utilisateur : "C'était quel type de call ? Découverte, suivi client, closing, ou interne ?"

## Output — Ce que le skill produit

### 1. Compte-rendu structuré

Générer un CR avec cette structure :

```markdown
# CR [Type de call] — [Nom client/prospect] | [Date]

## Infos réunion
| | |
|---|---|
| **Date** | [Date — Heure] |
| **Durée** | [Durée] |
| **Participants** | [Liste] |
| **Type** | [Découverte / Suivi client / Closing / Interne] |

## Résumé
[3-5 phrases résumant l'essentiel du call]

## Points clés
[Liste des sujets abordés avec détails pertinents]

## Décisions prises
[Liste des décisions]

## Actions — [Nom client/prospect]
- [ ] [Action] — **[Priorité]**

## Actions — AI Makers
- [ ] [Action] — **[Priorité]**

## Signal
> [Observation stratégique : niveau d'intérêt, risques, opportunités]
```

**Sauvegarder le CR dans 2 endroits :**

- **Notion** : Créer une page dans le projet client (base Projets) ou dans la fiche client CRM
- **Second brain** : Sauvegarder dans `01_Projects/Clients_Actifs/[NomClient_TypeMission]/cr-[date]-[sujet].md`

### 2. Mise à jour CRM Notion

Mettre à jour la fiche dans la base Clients (`collection://524ce56c-ccb5-4451-8717-8f9e877ada45`) :

- **Notes** : Ajouter la date et le résumé du call
- **Statut** : Ajuster si nécessaire (ex: Prospect → Onboarding si closing)

Créer ou mettre à jour une tâche dans la To-Do List (`collection://7bd249a6-b53b-4767-8ab8-dba5b98b5e0b`) :

- **Tâche** : "[Action principale] — [Nom client]"
- **Priorité** : Selon l'urgence (P1 si closing/relance, P2 sinon)
- **Date** : J+2 pour l'email de suivi
- **Catégorie** : "Client"
- **Statut** : "A faire"

Créer une 2e tâche rappel :

- **Tâche** : "Relance [Nom client] si pas de réponse"
- **Date** : J+5
- **Priorité** : P2
- **Catégorie** : "Client"

### 3. Email de suivi — Brouillon Gmail

Créer un brouillon Gmail via `gmail_create_draft`. **TOUJOURS en brouillon, JAMAIS envoyer directement.**

Le contenu varie selon le type de call :

#### Call découverte (R1)

- **Objet** : "[Nom entreprise] x AI Makers — Suite à notre échange"
- **Contenu** :
  - Remercier pour l'échange (1 phrase, pas plus)
  - Récap des 2-3 points clés discutés
  - Proposition de valeur adaptée au besoin exprimé
  - Proposition d'un créneau pour un 2e call
  - Signature Othmane
- **Pièces jointes** : Mentionner la brochure + le livre blanc (les fichiers sont à :)
  - Brochure : `05_Attachments/PDFs/2026-03-09_brochure-commerciale-aimakers.pdf`
  - Livre blanc : `01_Projects/Livre_Blanc_Playbook_AI-First/livre-blanc-playbook-ai-first-complet.pdf`
- **Note** : Gmail draft ne supporte pas les pièces jointes via l'API. Indiquer clairement à l'utilisateur : "Pense à joindre la brochure et le livre blanc avant d'envoyer."

#### Call suivi client

- **Objet** : "Re: [Sujet existant]" ou "[Nom] — Récap point du [date]"
- **Contenu** :
  - Récap des actions décidées (format liste)
  - Prochaines étapes avec dates
  - Pas de brochure/livre blanc
- **Thread** : Répondre dans le thread existant si possible (chercher via `gmail_search_messages`)

#### Call closing

- **Objet** : "[Nom entreprise] x AI Makers — Prochaines étapes"
- **Contenu** :
  - Récap des termes discutés (offre, prix, périmètre)
  - Prochaines étapes concrètes (contrat, onboarding, kick-off)
  - Brochure + livre blanc si pas encore envoyés
- **Ton** : Confiant, pas pressant

#### Call interne

- **Pas d'email.** Juste le CR dans Notion + second brain.

### 4. Mise à jour du contexte client (second brain)

Si le fichier `contexte-client.md` existe dans le dossier client, le mettre à jour avec :
- Date du dernier call
- Résumé des points clés
- Changement de statut si pertinent
- Actions en cours

Si le dossier client n'existe pas encore dans le second brain, **ne pas le créer** (c'est le job de `/client-onboarding` après closing).

## Règles non-négociables

1. **Emails TOUJOURS en brouillon** — ne jamais envoyer directement
2. **Relances TOUJOURS avec de la valeur** — jamais de "je fais suite à mon précédent email". Inclure un insight, un cas client, une donnée, ou une ressource utile
3. **Brochure + livre blanc** pour les prospects uniquement (R1 + closing si pas encore envoyés)
4. **CR dans les 2 endroits** — Notion ET second brain, toujours
5. **1 question à la fois** si l'utilisateur doit fournir une info manquante
6. **Rappeler à l'utilisateur** de joindre les pièces jointes (brochure + livre blanc) avant d'envoyer le brouillon

## Fichiers clés

| Ressource | Chemin / ID |
|---|---|
| Brochure PDF | `05_Attachments/PDFs/2026-03-09_brochure-commerciale-aimakers.pdf` |
| Livre blanc PDF | `01_Projects/Livre_Blanc_Playbook_AI-First/livre-blanc-playbook-ai-first-complet.pdf` |
| Base Clients CRM | `collection://524ce56c-ccb5-4451-8717-8f9e877ada45` |
| Base Projets | `collection://245c2daa-75c7-806f-8ab2-000b58231ecd` |
| To-Do List | `collection://7bd249a6-b53b-4767-8ab8-dba5b98b5e0b` |
| Dossiers clients | `01_Projects/Clients_Actifs/[NomClient_TypeMission]/` |
| Signature email | Othmane Halim · AI Makers — Cabinet de Transformation AI-First · aimakers.fr · othmane@aimakers.fr · +33 6 67 03 77 87 |

## Workflow complet

```
Déclenchement ("/post-call [Nom]" ou résumé vocal)
    │
    ├─ 1. Collecter les sources (Fireflies + CRM + brief + calendar) — en parallèle
    │
    ├─ 2. Identifier le type de call
    │
    ├─ 3. Générer le CR structuré
    │     ├─ Sauvegarder dans Notion (page dans le projet)
    │     └─ Sauvegarder dans le second brain (cr-YYYY-MM-DD-sujet.md)
    │
    ├─ 4. Mettre à jour le CRM Notion (notes, statut)
    │
    ├─ 5. Créer le brouillon email Gmail (selon type de call)
    │     └─ Rappeler : "Pense à joindre la brochure + le livre blanc"
    │
    ├─ 6. Créer les tâches Notion
    │     ├─ Tâche suivi J+2
    │     └─ Tâche rappel relance J+5
    │
    └─ 7. Résumé final à l'utilisateur :
          - Ce qui a été fait (CR, CRM, email, tâches)
          - Ce qui reste à faire (joindre PJ, valider le brouillon, actions manuelles)
          - Prochaine étape
```

## Après exécution

Toujours terminer par :
1. Résumé en 3-4 lignes de ce qui a été fait
2. Rappel des actions manuelles restantes (joindre PJ, envoyer le brouillon)
3. Une suggestion d'amélioration si pertinent
