---
name: client-onboarding
description: "Onboarde un nouveau client AI Makers en 1 commande. Crée la fiche projet Notion (base Projets + Hub Client avec 12 sous-pages), le dossier second brain avec contexte-client.md, et lance la checklist d'onboarding. Basé sur le process Bonzai en 7 phases."
---

# Client Onboarding — Activation client AI Makers

Onboarding complet d'un nouveau client : création de tout l'espace projet (Notion + second brain) en une seule commande.

## Quand utiliser ce skill

L'utilisateur dit : "onboarde [client]", "nouveau client [nom]", "active [client]", "crée le projet [client]", "/client-onboarding", ou toute demande de setup d'un nouveau client.

## Contexte AI Makers

- **Offres** : AI FIRST™ (transformation 12 semaines), AI PARTNER™ (abonnement mensuel), AI WAREHOUSE™ (talents dédiés)
- **Direction** : offre unifiée Phase 1 (Audit/Setup/Roadmap) + Phase 2 (Implémentation/Formation)
- **Types de missions** : Audit IA, Formation IA, Agent IA, Automatisation IA, AI Engine
- **Base Projets Notion** : `244c2daa-75c7-809f-affd-d3dae42c4a50`
- **CRM Notion** : `a34b9c7f-b758-443c-aac4-9dfa42f66599`

## Workflow

### Étape 1 — Collecter les infos essentielles

Demande les infos suivantes **une par une** (ne pas tout demander d'un coup) :

1. **Nom du client** (entreprise)
2. **Type de mission** : Audit IA / Formation IA / Agent IA / Automatisation / AI Engine / Autre
3. **Contact principal** : nom + rôle + email
4. **Prix et conditions** : montant HT, acompte, durée estimée
5. **Contexte rapide** : 2-3 phrases sur le besoin du client

Si l'utilisateur donne tout d'un coup, ne pas reposer les questions — extraire les infos du message.

Si certaines infos manquent (prix, durée), noter "À définir" et continuer — ne pas bloquer l'onboarding.

### Étape 2 — Créer l'entrée dans la base Projets Notion

Créer une nouvelle entrée dans la base Projets (`244c2daa-75c7-809f-affd-d3dae42c4a50`) via MCP Notion :

**Propriétés à remplir :**
- **Nom du projet** : `[NomClient] — [TypeMission]`
- **État** : `En cours`
- **Priorité** : `Élevée` (par défaut, ajuster si demandé)
- **Date de début** : date du jour
- **Date de fin** : date de début + durée estimée (ou vide si pas défini)
- **Équipe** : `Gestion de compte`

### Étape 3 — Créer le Hub Client dans Notion

Dans la page projet créée à l'étape 2, ajouter le contenu structuré suivant :

```markdown
# [NomClient] — [TypeMission]

## Récapitulatif projet

| | |
|---|---|
| **Client** | [NomClient] |
| **Mission** | [TypeMission] |
| **Offre** | [AI FIRST / AI PARTNER / AI WAREHOUSE / Custom] |
| **Montant** | [Prix] HT |
| **Démarrage** | [Date] |
| **Durée estimée** | [Durée] |
| **Contact principal** | [Nom] — [Rôle] — [Email] |
| **Responsable AI Makers** | Othmane Halim |

## Prochaines actions côté client
- [ ] Signer le devis
- [ ] Régler l'acompte (50%)
- [ ] Fournir les assets (voir checklist ci-dessous)
- [ ] Confirmer le créneau kick-off
```

Puis créer les **sous-pages** suivantes dans la page projet :

**Ressources projet :**
1. `Planning & Jalons` — timeline, milestones, deadlines
2. `Éléments à fournir` — checklist des assets client (adaptée au type de mission)
3. `Administratif & Contractuel` — devis, contrat, factures, NDA

**Livrables :**
4. `Livrables & Outputs` — tous les livrables produits (adaptés au type de mission)
5. `Documentation & Guides` — guides d'utilisation, docs techniques si pertinent

**Formation (si applicable) :**
6. `Formation & Prise en Main` — programme, supports, évaluations

**Liens & Accès :**
7. `Liens & Accès` — accès techniques, outils partagés, drives

**Suivi du Projet :**
8. `Suivi & Résultats` — KPIs, ROI, métriques de succès
9. `Mises à Jour` — notes de suivi hebdo/mensuel
10. `Logs & Décisions` — décisions prises, changements de scope
11. `Problèmes & Feedback` — bugs, blocages, retours client

**Et après ? :**
12. `Idées & Prochaines Étapes` — upsell, extensions, phase 2

### Adapter les sous-pages au type de mission

**Audit IA** : dans "Livrables", pré-écrire → Rapport d'audit, Grille de maturité IA, Matrice d'opportunités, Roadmap 3/6/12 mois, Présentation COMEX

**Formation IA** : ajouter dans "Formation" → Programme détaillé, Convocations, Émargements, Évaluations, Certificats, Dossier Qualiopi

**Agent IA / Automatisation** : dans "Livrables" → Cahier des charges, Specs fonctionnelles, Doc technique, Checklist mise en prod

**AI Engine** : dans "Livrables" → Architecture système, Rapport mensuel, CR réunions de suivi

### Étape 4 — Créer le dossier Second Brain

Créer le dossier et le fichier contexte :

**Dossier** : `01_Projects/Clients_Actifs/[NomClient]_[TypeMission-en-kebab-case]/`

Nommage : NomClient en PascalCase, TypeMission en kebab-case.
Exemples : `BrightSense-Diagnostics_Audit-Flash-IA/`, `Toyota_Visual-Intelligence/`, `Empruntis_Formation-IA/`

**Fichier** : `contexte-client.md`

```markdown
# [NomClient] — [TypeMission]

## Informations clés
- **Client** : [NomClient] ([secteur si connu])
- **Mission** : [TypeMission]
- **Offre** : [AI FIRST / AI PARTNER / AI WAREHOUSE / Custom]
- **Prix** : [Montant] HT
- **Statut** : En cours
- **Démarrage** : [Date]
- **Durée estimée** : [Durée]

## Contacts
- **[Nom]** — [Rôle] — [Email] — [Téléphone si connu]

## Contexte
[2-5 phrases sur le besoin du client, pourquoi ils font appel à AI Makers, le contexte business]

## Objectifs de la mission
- [Objectif 1]
- [Objectif 2]
- [Objectif 3]

## Livrables prévus
- [ ] [Livrable 1]
- [ ] [Livrable 2]
- [ ] [Livrable 3]

## Notes
- Source du lead : [LinkedIn / bouche-à-oreille / masterclass / événement / autre]
- [Autres notes pertinentes]
```

### Étape 5 — Checklist d'onboarding (afficher à l'écran)

Afficher la checklist suivante pour qu'Othmane sache où on en est :

```
✅ Fiche projet créée dans Notion (base Projets)
✅ Hub Client créé avec 12 sous-pages
✅ Dossier second brain créé
✅ contexte-client.md rempli

📋 Prochaines étapes (à faire manuellement ou sur demande) :
- [ ] Devis signé → uploader dans Administratif & Contractuel
- [ ] Facture acompte envoyée
- [ ] Email de bienvenue envoyé au client
- [ ] Kick-off meeting planifié (proposer 3 créneaux)
- [ ] Accès techniques collectés
- [ ] Assets client reçus
```

### Étape 6 — Vérifier le CRM

Checker dans le CRM Notion (`a34b9c7f-b758-443c-aac4-9dfa42f66599`) si le client existe :
- **Si oui** → mettre à jour le statut (passer en "Client actif" ou équivalent)
- **Si non** → proposer de créer la fiche CRM

### Étape 7 — Confirmation et next step

Confirmer à l'utilisateur :
1. Ce qui a été créé (avec liens Notion si possible)
2. Le résumé du projet en 3 lignes
3. La prochaine action prioritaire

Puis proposer : "Tu veux que je prépare le kick-off deck ? Ou que j'envoie l'email de bienvenue ?"

## Adaptation par offre

### AI FIRST™ (12 semaines)
- 4 phases dans le planning : Stratégie → Implémentation → Formation → Industrialisation
- Livrables : roadmap IA, agents déployés, formation AI Champions, documentation

### AI PARTNER™ (abonnement)
- Planning mensuel récurrent
- Suivi mensuel obligatoire (rapport AI Engine)
- Pas de date de fin fixe — engagement min. 3 mois

### AI WAREHOUSE™ (talents)
- Fiche du talent assigné (profil, compétences, disponibilité)
- Reporting hebdomadaire
- Pas de date de fin fixe

## Fichiers et IDs clés

| Ressource | ID / Chemin |
|---|---|
| Base Projets Notion | `244c2daa-75c7-809f-affd-d3dae42c4a50` |
| CRM Notion | `a34b9c7f-b758-443c-aac4-9dfa42f66599` |
| SOPs AI Makers | `2fbc2daa-75c7-8046-b669-f5dc83da67ac` |
| Dossiers clients | `01_Projects/Clients_Actifs/` |
| Templates livrables | `03_Resources/Templates_Livrables/` |

## Workflow n8n à prévoir — Automatisation onboarding

### Objectif
Automatiser les tâches répétitives de l'onboarding pour que le skill Claude déclenche le reste en cascade.

### Trigger
Webhook déclenché par Claude (ou manuellement) après l'étape 7 du skill, avec le payload :

```json
{
  "client_name": "NomClient",
  "mission_type": "Audit IA",
  "contact_name": "John Doe",
  "contact_email": "john@client.com",
  "contact_role": "CEO",
  "montant": "5000€ HT",
  "date_debut": "2026-03-15",
  "notion_project_url": "https://notion.so/..."
}
```

### Actions automatisées (nodes n8n)

**1. Email de bienvenue**
- **Node** : Gmail (Send Email)
- **À** : `contact_email`
- **Template** : email de bienvenue personnalisé (voir `03_Resources/Templates_Livrables/Emails/template-email-bienvenue.md`)
- **Contenu** : présentation AI Makers, lien espace Notion client, prochaines étapes, contacts
- **CC** : othmane@aimakers.fr

**2. Création événement kick-off**
- **Node** : Google Calendar (Create Event)
- **Titre** : `Kick-off — [NomClient] × AI Makers`
- **Durée** : 60 min
- **Invités** : contact_email + othmane@aimakers.fr
- **Description** : agenda kick-off (11 points, voir SOP onboarding Bonzai)
- **Logique** : proposer 3 créneaux dans les 5-10 jours ouvrés suivant date_debut
- **Note** : ne pas envoyer directement — créer en draft ou envoyer la proposition par email

**3. Notification Telegram**
- **Node** : Telegram Bot (Send Message)
- **Canal** : canal interne AI Makers
- **Message** : `🟢 Nouveau client onboardé : [NomClient] — [TypeMission] — [Montant]. Kick-off à planifier.`

**4. Tâche de suivi dans Notion To-Do**
- **Node** : Notion (Create Database Item)
- **Base** : To-Do List (`4dfa47bcd97a45d0981fbe25d6751609`)
- **Tâches créées automatiquement** :
  - `Envoyer devis [NomClient]` — Catégorie: Client, Priorité: P1
  - `Préparer kick-off [NomClient]` — Catégorie: Client, Priorité: P1
  - `Collecter assets [NomClient]` — Catégorie: Client, Priorité: P2
  - `Vérifier acompte [NomClient]` — Catégorie: Admin, Priorité: P1

**5. Relance automatique assets (J+3)**
- **Node** : Wait (3 jours) → IF (assets pas reçus) → Gmail (Send Email)
- **Template** : relance douce pour les assets manquants
- **Escalade** : J+5 → WhatsApp/Telegram, J+7 → appel (notification Othmane)

### Architecture du workflow

```
[Webhook trigger]
    │
    ├─→ [Gmail] Email de bienvenue
    │
    ├─→ [Google Calendar] Draft kick-off
    │
    ├─→ [Telegram] Notification équipe
    │
    ├─→ [Notion] Créer 4 tâches To-Do
    │
    └─→ [Wait 3j] → [Check assets] → [Relance email]
                                          │
                                     [Wait 2j] → [Relance WhatsApp]
                                                      │
                                                 [Wait 2j] → [Notif Othmane : appeler]
```

### Prérequis pour builder ce workflow
- [ ] Template email de bienvenue finalisé
- [ ] Accès Gmail API configuré dans n8n
- [ ] Accès Google Calendar configuré dans n8n
- [ ] Bot Telegram configuré avec canal interne
- [ ] Webhook URL défini et sécurisé
- [ ] Template relance assets rédigé

### Priorité
**Phase 1 (MVP)** : Email bienvenue + Notification Telegram + Tâches To-Do
**Phase 2** : Kick-off Calendar + Relances automatiques assets

## Principes

1. **Ne jamais bloquer sur une info manquante** — mettre "À définir" et avancer
2. **Toujours adapter les sous-pages au type de mission** — pas de template générique copié-collé
3. **Le Hub Client Notion est LA référence** — tout ce qui concerne le projet doit y être
4. **Le second brain stocke le contexte stratégique** — pas les livrables opérationnels (qui restent dans Notion)
5. **Penser dès le départ à l'offboarding** — la sous-page "Idées & Prochaines Étapes" prépare l'upsell
