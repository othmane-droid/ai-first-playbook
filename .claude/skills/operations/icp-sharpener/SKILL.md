---
name: icp-sharpener
description: "Définit, valide et affine le profil client idéal (ICP) d'AI Makers via un interview structuré en 10 questions. Produit un document scoré avec segments, signaux d'achat et disqualificateurs."
---

# ICP Sharpener — Profil Client Idéal AI Makers

Pressure-test ton ICP à travers un interview structuré en 10 questions. Produit un document ICP scoré dans `02_Areas/Commercial/Prospection/icp-aimakers.md` que les autres skills (Idea Sourcer, Outreach Packager, Sales Engine) référencent automatiquement.

## Quand utiliser ce skill

L'utilisateur dit : "affine mon ICP", "définis mon ICP", "à qui je vends", "profil client idéal", "workshop ICP", ou toute demande pour définir/valider les cibles commerciales.

## Contexte AI Makers

- **Offres** : AI FIRST™ (15-30K€, direction 2 phases : Phase 1 Audit/Roadmap + Phase 2 Implémentation/Formation), AI PARTNER™ (1.5-4.9K€/mois), AI WAREHOUSE™ (3.5-4.5K$/mois)
- **Marchés** : France, Maroc, Arabie Saoudite
- **Secteurs actuels** : Tech, Industrie, Santé, Automobile, FMCG, Agence/Média, Gouvernement
- **Clients existants** : Toyota, Empruntis, Bonzai Agency, Addictest, Fondation Force
- **CRM** : Notion (`a34b9c7f-b758-443c-aac4-9dfa42f66599`)
- **Cycle de vente** : 1-3 mois, canal LinkedIn + bouche-à-oreille → Call découverte → Propo → Relances → Closing
- **Concurrents** : Mister IA, AI Sisters, AI Partners, freelances IA, interne ChatGPT

## Workflow

### Étape 1 — Vérifier l'ICP existant

Cherche `02_Areas/Commercial/Prospection/icp-aimakers.md`.

- S'il existe, lis-le et demande : "J'ai trouvé ton ICP existant. Tu veux l'affiner ou repartir de zéro ?"
- Si affinage, passe à l'étape 3 avec les données existantes en contexte.
- Si nouveau, passe à l'étape 2.

### Étape 2 — L'interview (10 questions)

Pose ces questions **une par une**. Attends la réponse avant la suivante.

**Clients que tu as :**
1. "Nomme tes 3 meilleurs clients. Qu'est-ce qu'ils ont en commun ?"
2. "Pourquoi chacun a acheté ? Quel a été le déclencheur — le moment précis où ils ont cherché une solution ?"
3. "Combien de temps a duré le cycle de vente ? Il fallait les convaincre ou ils cherchaient déjà ?"

**Clients que tu as perdus :**
4. "Qui a churné ou n'a pas signé ? Quel pattern tu vois dans ceux qui n'ont pas marché ?"
5. "C'est quoi un disqualificateur immédiat — un trait qui garantit que quelqu'un ne sera pas un bon client ?"

**Position marché :**
6. "Quelles alternatives tes clients considèrent avant de te choisir ? Qu'est-ce que tu remplaces ?"
7. "C'est quoi le truc que tu fais et qu'aucune alternative ne gère bien ?"

**Signaux d'achat :**
8. "Quels événements ou changements dans une entreprise font qu'ils ont soudainement besoin de ce que tu vends ? (Recrutement, levée de fonds, lancement produit, seuil de douleur, changement réglementaire...)"
9. "Où est-ce que tes meilleurs clients traînent en ligne ? Où ils demandent des conseils ?"

**Intuition de scoring :**
10. "Si tu devais noter un lead de 1 à 10 en 30 secondes, quels 3 critères tu vérifies ?"

### Étape 3 — Analyser les patterns

Après toutes les réponses, analyse :

- **Segments :** 2-3 profils clients distincts (par taille, secteur, stade de maturité IA, use case)
- **Dimensions de scoring :** 4 axes extraits des réponses :
  - **Fit** — le prospect correspond-il ? (secteur, taille, maturité tech, budget)
  - **Timing** — est-il dans un moment d'achat ? (signaux présents)
  - **Accès** — peut-on atteindre le décideur ? (titre, taille entreprise, canaux)
  - **Intent** — cherche-t-il activement ou passivement ? (comportement)
- **Signaux :** chaque déclencheur d'achat mentionné
- **Disqualificateurs :** chaque red flag mentionné
- **Canaux :** où trouver ces personnes

### Étape 4 — Présenter l'ICP

Présente le document avant de sauvegarder :

```markdown
# ICP — AI Makers

> Généré le [date]. Affiner en relançant le skill ICP Sharpener.

## Segments

| Segment | Description | Taille entreprise | Secteur | Signal budget | Priorité |
|---------|-------------|-------------------|---------|--------------|----------|
| [Nom] | [1 ligne] | ... | ... | ... | Primaire/Secondaire |

## Dimensions de scoring

### Fit (Cette entreprise correspond-elle ?)
- [critère 1]
- [critère 2]

### Timing (Sont-ils dans un moment d'achat ?)
- [signal 1]
- [signal 2]

### Accès (Peut-on atteindre le décideur ?)
- [critère 1]
- [critère 2]

### Intent (Cherchent-ils activement ?)
- [comportement 1]
- [comportement 2]

## Signaux d'achat
- [signal] : [à quoi ça ressemble en pratique]

## Disqualificateurs
- [red flag] : [pourquoi ça tue le deal]

## Où ils se trouvent
- [canal/communauté] : [ce qu'ils y font]

## Grille de scoring rapide

| Dimension | Fort (3) | Moyen (2) | Faible (1) |
|-----------|----------|-----------|------------|
| Fit | ... | ... | ... |
| Timing | ... | ... | ... |
| Accès | ... | ... | ... |
| Intent | ... | ... | ... |

**10-12 :** Hot — agir immédiatement
**7-9 :** Warm — nurture, surveiller les signaux
**4-6 :** Cold — audience contenu seulement
**<4 :** Pas ICP — passer

## Mapping offres × segments

| Segment | Offre recommandée | Pourquoi |
|---------|-------------------|----------|
| [Segment 1] | AI FIRST™ | [raison] |
| [Segment 2] | AI PARTNER™ | [raison] |
| [Segment 3] | AI WAREHOUSE™ | [raison] |
```

Demande : "Est-ce que ça capture bien ton ICP ? Quelque chose à ajouter ou corriger ?"

### Étape 5 — Sauvegarder

Après validation, sauvegarder dans `02_Areas/Commercial/Prospection/icp-aimakers.md`.

Dire : "Ton ICP est sauvegardé. Les skills Idea Sourcer, Outreach Packager et Sales Engine le référencent automatiquement."

### Étape 6 — Feedback Loop (Recalibrage)

Se déclenche quand l'utilisateur dit "revois mon ICP", "recalibre mon ICP", ou après 3+ mois d'usage.

1. Lire l'ICP existant
2. Poser 3 questions (une par une) :
   - "Quels segments ont vraiment converti en clients payants ? Des surprises ?"
   - "Quels disqualificateurs ont tenu ? Des deals que tu as refusés à tort — ou acceptés à tort ?"
   - "Quels signaux d'achat ont vraiment prédit un closing ? De nouveaux signaux repérés ?"
3. Mettre à jour le scoring avec les données réelles de conversion
4. Ajouter un changelog en bas du fichier

## Erreurs courantes

- **Poser les 10 questions d'un coup.** Une par une, sinon réponses superficielles.
- **Accepter des réponses vagues.** "PME" n'est pas un segment. Pousser : quelle taille ? quel secteur ? quel stade ?
- **Ignorer les disqualificateurs.** Savoir à qui NE PAS vendre est aussi précieux.
- **Ne jamais recalibrer.** Un ICP de 6 mois est périmé. Faire le feedback loop trimestriellement.

## Fichiers clés

| Fichier | Chemin |
|---------|--------|
| ICP output | `02_Areas/Commercial/Prospection/icp-aimakers.md` |
| CRM Notion | Base Clients `a34b9c7f-b758-443c-aac4-9dfa42f66599` |
