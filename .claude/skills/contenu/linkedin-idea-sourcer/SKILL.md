---
name: linkedin-idea-sourcer
description: "Recherche les sujets trending dans le niche transformation IA, analyse ce qui génère de l'engagement, et propose 5 angles personnalisés pour LinkedIn. Utilise la recherche web."
---

# LinkedIn Idea Sourcer — Veille et idées de contenu

Scanne ce qui trend dans ton niche, analyse ce qui fonctionne, et propose 5 idées d'angles personnalisés à ta voix. Nécessite la recherche web.

## Quand utiliser ce skill

L'utilisateur dit : "source ideas", "trouve des idées de contenu", "sur quoi écrire", "idées LinkedIn", "sujets trending", "inspiration contenu", ou toute demande d'idées de posts LinkedIn.

## Contexte AI Makers

- **Niche** : transformation IA en entreprise (PME/ETI/Grands groupes)
- **ICP** : DG, COO, CTO qui cherchent à intégrer l'IA à leurs process
- **Thèmes récurrents** : IA en entreprise, automatisation process, ROI de l'IA, formations IA, agents IA, n8n, anti-hype
- **Concurrents contenu** : Mister IA (forte visibilité), AI Sisters (communauté), AI Partners (offre structurée), consultants IA LinkedIn
- **Positionnement unique** : praticien terrain (pas juste théorie), approche systémique, résultats mesurables

## Workflow

### Étape 1 — Charger le contexte (silencieux)

Vérifier sans mentionner :
1. `02_Areas/Commercial/Prospection/icp-aimakers.md` — niche, audience, contexte secteur
2. `02_Areas/Marketing_Contenu/LinkedIn/voice-othmane.md` — matching d'angles au style

### Étape 2 — Établir le focus

Si l'ICP existe, extraire la niche et l'audience. Sauter cette étape.

Sinon, demander : "Tu veux des idées sur quel sujet précis ? (ex: 'IA en PME', 'automatisation n8n', 'formation IA en entreprise')"

### Étape 3 — Rechercher le contenu trending

Lancer 4-5 recherches web ciblées :

1. **LinkedIn trending :** `"transformation IA entreprise site:linkedin.com" [mois] [année]`
2. **Discours secteur :** `"IA entreprise tendances [année] France"`
3. **Prises contrarian :** `"IA entreprise surcôté OR opinion impopulaire OR hot take"`
4. **Changements récents :** `"IA entreprise nouveau OR lancé OR changé [mois]"`
5. **Problèmes :** `"IA entreprise difficulté OR échec OR problème OR frustration"`

Pour chaque recherche, scanner les 3-5 premiers résultats. Noter : ce qui se dit, ce qui engage, quels gaps existent.

### Étape 4 — Analyser et filtrer

Identifier 5-8 thèmes bruts. Filtrer par :

- **Pertinence :** Est-ce que ça intéresse l'audience d'Othmane ?
- **Actualité :** Ça se passe MAINTENANT ou c'est evergreen ? Préférer l'actuel.
- **Tension :** Y a-t-il un débat, une idée reçue, un angle contrarian ? La tension drive l'engagement.
- **Unicité :** Tout le monde dit déjà ça, ou il y a un gap ?

Garder le top 5.

### Étape 5 — Générer les idées

Pour chaque thème, produire une fiche idée :

```
### Idée [N] : [Titre de travail]

**Sujet trending :** [Ce qui se passe — 1 phrase + lien source si dispo]
**Pourquoi c'est chaud :** [Pourquoi les gens s'en soucient maintenant — 1 phrase]
**Ton angle :** [Comment TOI tu devrais en parler — 1-2 phrases, ancré sur ton expérience terrain]
**Accroche :** "[Une ligne d'ouverture spécifique]"
**Structure :** [thèse, histoire+leçon, liste, comparaison, etc.]
**Résonance :** Haute / Moyenne / Basse
```

Règles de génération :
- **"Ton angle" est le différenciateur clé.** Pas le même take que tout le monde. Trouver l'angle praticien/contrarian/terrain.
- Si voice doc existe, matcher le style d'accroche
- Si ICP existe, lier "pourquoi c'est chaud" aux douleurs de l'audience
- Au moins 2/5 doivent avoir un angle contrarian ou surprenant
- Pas de posts conseils génériques ("5 tips pour X"). Chaque idée a un point de vue spécifique.

### Étape 6 — Proposer la suite

Présenter les 5 idées, puis : "Tu veux que j'écrive l'une de ces idées en post complet ? Dis le numéro."

### Étape 7 — Feedback Loop (Performance tracking)

Se déclenche quand : "quelles idées ont marché", "track mes idées", "résultats", ou retour après publication.

1. Logger la performance dans `02_Areas/Marketing_Contenu/LinkedIn/idea-performance.md`
2. Analyser les patterns : quels angles performent ? quels sujets résonnent ?
3. Appliquer les learnings : "Tes posts contrarian sur [sujet] performent 3x mieux. Je pondère ce batch en conséquence."

## Fichiers clés

| Fichier | Chemin |
|---------|--------|
| ICP (optionnel) | `02_Areas/Commercial/Prospection/icp-aimakers.md` |
| Voice doc (optionnel) | `02_Areas/Marketing_Contenu/LinkedIn/voice-othmane.md` |
| Performance log | `02_Areas/Marketing_Contenu/LinkedIn/idea-performance.md` |
