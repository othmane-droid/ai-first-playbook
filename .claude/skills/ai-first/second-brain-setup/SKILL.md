---
name: second-brain-setup
description: >
  Configure un second brain complet basé sur la méthode PARA, adapté au profil de l'utilisateur
  (CEO, commercial, marketing, opérations). Crée la structure de dossiers, les fichiers fondamentaux
  (CLAUDE.md, INDEX.md, MEMORY.md), et les conventions de nommage. Ce skill devrait être utilisé
  quand l'utilisateur dit "setup second brain", "organiser mes fichiers", "créer mon second brain",
  "structure PARA", "organiser mon travail", ou "/second-brain-setup".
---

# Second Brain Setup — Configuration complète

Installer un second brain opérationnel en moins de 30 minutes. Pas un système théorique —
un outil qui tourne dès le premier jour.

## Quand utiliser ce skill

- Nouvel utilisateur qui veut organiser son travail avec Claude
- Client AI Makers en onboarding (setup de son environnement)
- Toute personne qui veut passer de "fichiers en vrac" à "système structuré"

## Workflow

### Étape 1 — Identifier le profil

Poser UNE question :
"Quel est ton rôle principal ? (CEO/dirigeant, Commercial/vente, Marketing/contenu, Opérations/delivery, Technique/dev)"

Adapter la structure en fonction du profil.

### Étape 2 — Créer la structure PARA

Structure de base (commune à tous) :

```
second-brain/
├── 00_Inbox/                    → Zone de capture rapide (vidée chaque vendredi)
├── 01_Projects/                 → Travail actif avec deadline
│   └── [adapté au profil]
├── 02_Areas/                    → Responsabilités continues
│   └── [adapté au profil]
├── 03_Resources/                → Matériel de référence
│   ├── Prompts_Library/
│   ├── Templates_Livrables/
│   └── Veille_IA/
├── 04_Archive/                  → Projets terminés (préfixe date YYYY-MM_)
├── 05_Attachments/              → Fichiers non-texte (Images/, PDFs/, Exports/)
├── 06_Todo/                     → Tâches du jour (today.md)
└── 07_Build/                    → Code et projets de développement
```

Sous-dossiers 01_Projects/ par profil :
- **CEO** : Clients_Actifs/, Strategie/, Partenariats/
- **Commercial** : Pipeline/, Propositions/, Relances/
- **Marketing** : Campagnes/, Contenu_LinkedIn/, SEO_GEO/
- **Opérations** : Delivery_Clients/, SOPs/, Onboarding/
- **Technique** : Agents_IA/, Workflows_n8n/, Outils_Internes/

Sous-dossiers 02_Areas/ par profil :
- **CEO** : Commercial/, Marketing/, Operations/, Finance/, Strategie/, RH/
- **Commercial** : Prospection/, Pipeline/, Pricing/, Relances/
- **Marketing** : LinkedIn/, SEO_GEO/, Site_Web/, Social_Proof/
- **Opérations** : Onboarding_Client/, Delivery/, Offboarding/, Gouvernance/
- **Technique** : Agents/, Workflows/, Architecture/, Stack/

### Étape 3 — Créer les fichiers fondamentaux

**CLAUDE.md** (racine) — Le fichier d'identité lu à chaque session :
- Qui je suis et ce que je fais
- Mon équipe et mes outils
- Comment me parler (langue, ton, style)
- Ce que j'attends de Claude
- Règles non-négociables
- Structure du second brain (pour que Claude sache naviguer)

**INDEX.md** (racine) — Le dashboard hebdomadaire :
- 3 priorités de la semaine
- Projets actifs + prochaines actions
- Pipeline commercial (si applicable)
- KPIs du mois
- Inbox à trier
- Revue semaine précédente

**06_Todo/today.md** — Les tâches du jour :
- Format : checkbox + tâche + priorité (P1/P2/P3)
- Régénéré chaque matin ou mis à jour en continu

### Étape 4 — Définir les conventions

Afficher les conventions de nommage :
- Fichiers : `kebab-case` en minuscules (ex: `template-rapport-audit-ia.md`)
- Clients : `NomClient_TypeMission/` dans 01_Projects/
- Archive : préfixe date `YYYY-MM_` (ex: `2026-03_Societe-X_Audit-IA/`)
- Attachments : préfixe date `YYYY-MM-DD_nom-descriptif.ext`

Règle SOPs vs Templates :
- 02_Areas/ = SOPs uniquement (process, étapes, checklists). Préfixe `sop-`.
- 03_Resources/Templates_Livrables/ = Templates uniquement (modèles réutilisables). Préfixe `template-`.

### Étape 5 — Premier contenu

Créer 3 fichiers de démarrage :
1. Un README.md dans 00_Inbox/ : "Mets tout ici. Trie chaque vendredi."
2. Un template de projet dans 01_Projects/ basé sur le profil
3. Un fichier today.md avec les 3 priorités de la journée

### Étape 6 — Résumé et rituels

Afficher les rituels recommandés :
- **Quotidien** : Mettre à jour today.md (5 min)
- **Lundi** : Mettre à jour INDEX.md avec les priorités (10 min)
- **Vendredi** : Trier 00_Inbox/, revue hebdomadaire, archiver ce qui est terminé (15 min)

## Règles

- Créer UNIQUEMENT les dossiers que l'utilisateur utilisera réellement dans les 30 prochains jours
- Si l'utilisateur hésite sur un dossier, le mettre dans 00_Inbox/ par défaut
- Ne pas surcharger — un système simple utilisé > un système complexe abandonné
- Adapter le vocabulaire au profil (pas de jargon dev pour un CEO)
