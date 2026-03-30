---
name: linkedin-post-repurposer
description: "Prends un post, article ou tweet — extrais l'insight clé, trouve TON angle, et réécris-le dans ta voix. Pas du copier-coller, du remixage avec un point de vue. Nécessite le voice doc."
---

# LinkedIn Post Repurposer — Remixage de contenu

Prends n'importe quel contenu (post, article, tweet) — extrais l'insight clé, trouve ton angle, et réécris dans ta voix. Pas du copier. Du remix avec un point de vue. Nécessite `02_Areas/Marketing_Contenu/LinkedIn/voice-othmane.md`.

## Quand utiliser ce skill

L'utilisateur partage une URL ou colle du contenu et dit : "repurpose ça", "réécris ce post", "trouve mon angle là-dessus", "fais-en le mien", "remix ça", ou toute demande pour prendre du contenu externe et le rendre sien.

## Workflow

### Étape 1 — Charger le Voice Doc (obligatoire)

Lire `02_Areas/Marketing_Contenu/LinkedIn/voice-othmane.md`.

- S'il existe : le charger.
- S'il n'existe pas : **stop.** Dire : "J'ai besoin de ton voice doc pour réécrire dans ton style. Lance le Voice Builder d'abord : dis 'construis ma voix LinkedIn'."

NE PAS continuer sans voice doc. Les réécritures génériques ne servent à rien.

### Étape 2 — Récupérer le contenu source

**URL fournie :** Fetch avec WebFetch. Extraire le texte complet.
**Contenu collé :** Utiliser directement.
**Fetch échoue :** Demander à l'utilisateur de coller le contenu manuellement.

### Étape 3 — Déconstruire la source

Analyser silencieusement :

- **Insight clé :** L'idée qui vaut la peine d'être gardée — en une phrase
- **Angle original :** Comment l'auteur l'a cadré (enseignement, storytelling, contrarian, preuve)
- **Structure originale :** Comment c'est organisé ?
- **Ce qui a marché :** Pourquoi ça a attiré l'attention ? (émotion, spécificité, actualité, controverse)
- **Ce qui est générique :** Les parties qui sont du remplissage

### Étape 4 — Trouver l'angle d'Othmane

Poser une question : "Comment ça se connecte à TON expérience ? Qu'est-ce que tu ajouterais, contesterais, ou dirais différemment ?"

Attendre la réponse.

Si "écris-le" ou pas d'angle spécifique :
- Trouver un pattern structurel du voice doc qui colle
- Trouver un pattern d'accroche qui fonctionne
- Cadrer selon la perspective CEO d'agence de transformation IA

### Étape 5 — Réécrire

Écrire un post LinkedIn complet qui :

1. **Garde l'insight clé** — l'idée sous-jacente est préservée
2. **Change complètement le cadrage** — accroche, structure, angle différents
3. **Ajoute la perspective d'Othmane** — son angle terrain de CEO d'agence IA
4. **Suit le voice doc** — spectre de ton, patterns d'accroche, mots interdits, fourchette de mots
5. **Ne référence pas l'original** — pas de "J'ai vu un post sur..." ou "Inspiré par..."

Output en texte brut (pas de code blocks), prêt à copier-coller.

### Étape 6 — Montrer le travail

Après le post, expliquer brièvement :

```
**Ce que j'ai gardé :** [l'insight clé]
**Ce que j'ai changé :** [angle, structure, accroche]
**Voice doc appliqué :** [quels patterns/templates utilisés]
```

### Étape 7 — Gérer les corrections

Si feedback → corriger immédiatement. Si la correction révèle une règle de voix, proposer de mettre à jour le voice doc.

### Étape 8 — Feedback Loop (Performance)

Logger les résultats dans `02_Areas/Marketing_Contenu/LinkedIn/repurpose-log.md`.

Après 5+ posts, identifier les patterns : "Tes posts repurposés avec un angle [contrarian] performent 2x mieux."

## Fichiers clés

| Fichier | Chemin |
|---------|--------|
| Voice doc (obligatoire) | `02_Areas/Marketing_Contenu/LinkedIn/voice-othmane.md` |
| Repurpose log | `02_Areas/Marketing_Contenu/LinkedIn/repurpose-log.md` |
