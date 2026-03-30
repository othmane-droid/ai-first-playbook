---
name: outreach-packager
description: "Donne-moi des prospects. Je recherche chacun, trouve un signal d'actualité, et rédige un message personnalisé. Pas de spray-and-pray — chaque message référence quelque chose de réel. Utilise la recherche web."
---

# Outreach Packager — Prospection personnalisée AI Makers

Donne-moi des prospects. Je recherche chacun, trouve un signal d'actualité, et rédige un message personnalisé (LinkedIn DM + email). Chaque message référence un signal réel — pas de template générique.

## Quand utiliser ce skill

L'utilisateur dit : "package outreach pour", "recherche ces prospects", "personnalise des messages pour", "rédige de l'outreach pour", "aide-moi à contacter [noms]", ou partage une liste de personnes/entreprises.

## Contexte AI Makers

- **Offres à pitcher** : AI FIRST™ (transformation 12 sem), AI PARTNER™ (abo mensuel), AI WAREHOUSE™ (talents)
- **ICP** : Agences de com (primaire), PME/ETI 50-500 employés Tech/Industrie/Santé/Auto/FMCG (primaire), Startups biotech (secondaire) — DG/COO/CTO
- **Cycle** : LinkedIn + bouche-à-oreille → Call découverte → Proposition → Relances → Closing (1-3 mois)
- **Concurrents** : Mister IA, AI Sisters, AI Partners, freelances IA, interne ChatGPT
- **CRM Notion** : Base Clients `a34b9c7f-b758-443c-aac4-9dfa42f66599`
- **Style** : Direct, expert, pas pushy. Apporter de la valeur, pas pitcher en premier message.

## Workflow

### Étape 1 — Charger l'ICP (silencieux)

Vérifier `02_Areas/Commercial/Prospection/icp-aimakers.md`.
- S'il existe : utiliser pour le scoring et l'angle de messaging.
- Sinon : continuer sans.

### Étape 2 — Recevoir la liste de prospects

Format accepté :
- **Liste collée :** Noms et entreprises, un par ligne
- **Référence fichier :** "Lis depuis prospects.csv"
- **Inline :** "Recherche Jean Dupont chez TechCorp et Marie Martin chez IndustrieX"

Parser en : `[Nom, Entreprise, (optionnel: Rôle, Contexte)]`

**Limite par batch :** Max 5 à la fois. Listes plus longues → batches de 5.

### Étape 3 — Rechercher chaque prospect

Pour chaque prospect, 2-3 recherches web :

**Recherche 1 — Contexte entreprise :**
`"[Entreprise] [année]"` — actualités, levées, lancements, recrutements

**Recherche 2 — Contexte personnel (si nom fourni) :**
`"[Personne] [Entreprise]"` — activité LinkedIn, talks, articles, citations

**Recherche 3 — Chasse aux signaux :**
`"[Entreprise] recrute OR lance OR levée OR expansion OR partenariat OR IA"`

Extraire :
- **Snapshot entreprise :** Ce qu'ils font, stade, actualités récentes (2-3 bullets)
- **Le signal :** Un événement spécifique et récent qui rend le contact pertinent MAINTENANT
- **Contexte contact :** Rôle, parcours, activité publique récente
- **Score de fit :** Si ICP existe, scorer 1-10 sur fit/timing/accès/intent
- **Offre recommandée :** AI FIRST™, AI PARTNER™ ou AI WAREHOUSE™ selon le profil

### Étape 4 — Rédiger les messages personnalisés

Pour chaque prospect, un message qui :

1. **Ouvre avec le signal** — référence le truc spécifique trouvé. Pas d'ouverture générique.
2. **Connecte à leur problème** — lie le signal à un challenge qu'ils ont probablement
3. **Apporte de la valeur, pas un pitch** — proposer une conversation, partager un insight, poser une question intelligente
4. **Est court** — 3-5 phrases pour les DMs, 5-8 pour email
5. **Sonne humain** — langage naturel, pas de corporate speak

Fournir deux versions :
- **LinkedIn DM** (plus court, plus casual)
- **Email** (plus structuré, avec objet)

### Étape 5 — Présenter les résultats

Pour chaque prospect :

```
---

## [Nom] — [Entreprise]

**Entreprise :** [Ce qu'ils font — 1 phrase]
**Signal récent :** [L'événement d'actualité]
**Pourquoi maintenant :** [1 phrase liant signal → valeur AI Makers]
**Score de fit :** [X/10]
**Offre recommandée :** [AI FIRST™ / AI PARTNER™ / AI WAREHOUSE™]

### LinkedIn DM
[Message]

### Email
**Objet :** [Objet]
[Message]

---
```

Après tous les prospects : "Recherché [N] prospects. [X] signaux forts, [Y] à tenter, [Z] signaux faibles — envisager d'attendre un meilleur timing."

### Étape 6 — Feedback Loop (Suivi des réponses)

Se déclenche quand : "track les réponses", "quel outreach a marché", "résultats outreach".

Logger dans `02_Areas/Commercial/Prospection/outreach-log.md` :
- Prospect, signal utilisé, canal, résultat (répondu / meeting booké / pas de réponse)
- Taux de réponse par batch
- Quel type de signal génère des réponses
- Quel canal performe mieux (DM vs email)

Après 3+ batches, recommander des affinements ICP.

## Fichiers clés

| Fichier | Chemin |
|---------|--------|
| ICP (optionnel) | `02_Areas/Commercial/Prospection/icp-aimakers.md` |
| Outreach log | `02_Areas/Commercial/Prospection/outreach-log.md` |
| CRM Notion | Base Clients `a34b9c7f-b758-443c-aac4-9dfa42f66599` |
