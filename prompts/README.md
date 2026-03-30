# Les 20 Meilleurs Prompts Claude — AI Makers

> Copie-colle ces prompts directement dans Claude. Chacun a été testé sur des dizaines de cas réels.
> Classés par catégorie. Prêts à l'emploi. Zéro configuration.

---

## PRODUCTIVITÉ (5 prompts)

### Prompt 1 — Compte-rendu de réunion automatique

**Quand l'utiliser :** Après chaque réunion, call client, point d'équipe.
**Temps gagné :** 45 min → 5 min (relecture seule)

```
Je viens de terminer une réunion. Voici mes notes brutes :

[Colle tes notes ou la transcription ici]

Génère un compte-rendu structuré avec :
1. Infos du meeting (date, participants, durée, sujet)
2. Résumé en 3-5 phrases maximum
3. Points clés discutés (bullets, pas de paragraphes)
4. Décisions prises (numérotées)
5. Actions côté client (qui fait quoi, deadline)
6. Actions côté nous (qui fait quoi, deadline)
7. Signal stratégique : niveau d'intérêt du client, risques identifiés, opportunités à saisir

Ton : professionnel mais direct. Pas de remplissage.
Format : prêt à envoyer par email tel quel.
```

---

### Prompt 2 — Email de relance personnalisé

**Quand l'utiliser :** Quand un prospect ou client ne répond plus depuis 3-7 jours.
**Temps gagné :** 15 min → 1 min

```
Rédige un email de relance pour [Nom du prospect/client].

Contexte :
- Entreprise : [Nom]
- Dernier échange : [Résumé en 1-2 phrases]
- Ce qu'on attend d'eux : [Action attendue]
- Depuis combien de temps : [X jours]

Règles :
- Maximum 5 lignes
- Pas de "Je me permets de vous relancer"
- Pas de "J'espère que vous allez bien"
- Commence par une référence à notre dernier échange
- Termine par UNE seule question ouverte (pas un lien Calendly)
- Ton : direct, humain, zéro corporate

Propose 2 versions : une courte (3 lignes) et une standard (5 lignes).
```

---

### Prompt 3 — Résumé de document en 2 minutes

**Quand l'utiliser :** Pour digérer un rapport, un contrat, une étude, un article long.
**Temps gagné :** 30-60 min → 2 min

```
Voici un document à analyser :

[Colle le texte ou uploade le fichier]

Produis :
1. Résumé exécutif (5 lignes max — ce qu'un DG doit retenir)
2. Les 5 points clés (bullets, 1 ligne chacun)
3. Ce qui est surprenant ou contre-intuitif (si applicable)
4. Les implications pour mon activité : [décris ton activité en 1 phrase]
5. Les 3 questions que je devrais poser après avoir lu ce document

Ne reformule pas — synthétise. Je veux comprendre le document sans le lire.
```

---

### Prompt 4 — Brief pré-meeting en 2 minutes

**Quand l'utiliser :** 10 minutes avant un call pour être préparé.
**Temps gagné :** 20-30 min de recherche → 2 min

```
Je vais avoir un meeting avec [Nom de la personne] de [Entreprise].

Recherche et prépare-moi un brief rapide :
1. Ce que fait l'entreprise (2-3 phrases, pas un copier-coller de leur site)
2. Actualités récentes de l'entreprise (3 derniers mois)
3. Profil LinkedIn de [Nom] — parcours, centres d'intérêt, posts récents
4. Ce qui les intéresse probablement dans notre offre (basé sur leur contexte)
5. Les 3 questions à poser absolument pendant le call
6. Le piège à éviter (ce qu'il ne faut PAS dire ou supposer)

Format : scannable en 2 minutes. Bullets, pas de paragraphes.
```

---

### Prompt 5 — To-do hebdo priorisé

**Quand l'utiliser :** Chaque lundi matin pour structurer ta semaine.
**Temps gagné :** 30 min de planification → 5 min

```
Voici tout ce que j'ai en tête pour cette semaine :

[Liste en vrac — tout ce qui te vient, dans le désordre]

Organise ça en plan d'action hebdomadaire :
1. Les 3 priorités absolues de la semaine (celles qui font avancer le business si elles sont faites)
2. Les tâches par jour (lundi → vendredi), en tenant compte de l'énergie : tâches difficiles le matin, routines l'après-midi
3. Ce qui peut être délégué (et à qui)
4. Ce qui peut attendre la semaine prochaine (et pourquoi)
5. Le "si j'ai le temps" — 2-3 bonus si la semaine se passe bien

Règles : maximum 3 tâches importantes par jour. Si une journée a plus de 3 priorités, c'est qu'aucune n'est prioritaire.
```

---

## COMMERCIAL (5 prompts)

### Prompt 6 — Proposition commerciale complète

**Quand l'utiliser :** Pour générer une proposition commerciale structurée en 15 minutes au lieu de 3 heures.
**Temps gagné :** 3h → 15 min

```
Tu es un expert commercial. Je vais te donner les infos d'un prospect et tu vas rédiger une proposition commerciale complète en 8 sections :

1. Page de couverture avec promesse de résultat
2. Le problème et le coût de l'inaction chiffré
3. Notre approche avec timeline
4. Value stack détaillé (liste des composants avec valeurs unitaires, total barré vs prix réel)
5. Preuves et cas clients du même secteur
6. Investissement + garanties
7. FAQ répondant aux 5 objections principales
8. Prochaines étapes avec dates

Le prix doit arriver APRÈS la valeur. Utilise les mots exacts du client, pas de reformulation.

Commence par me demander : nom de l'entreprise, contact principal, type de mission, montant envisagé, contexte du besoin.
```

---

### Prompt 7 — Qualification de lead (scoring)

**Quand l'utiliser :** Après un premier échange pour savoir si le prospect vaut ton temps.
**Temps gagné :** Évite 2-3 calls inutiles par semaine

```
Aide-moi à qualifier ce prospect. Voici ce que je sais :

- Entreprise : [Nom]
- Taille : [Nombre d'employés]
- Secteur : [Secteur]
- Contact : [Nom + poste]
- Ce qu'ils ont dit : [Résumé de l'échange]
- Comment ils nous ont trouvé : [Source]

Score-le sur 4 axes (1-3 chacun) :
- FIT : Taille > 10 personnes ? Secteur cible ? Budget probable ?
- TIMING : FOMO actif ? Échec récent ? Pression direction ?
- ACCÈS : Décideur direct ? Via intermédiaire ? Pas de contact DG ?
- INTENT : Demande de call ? Juste curieux ? Budget alloué ?

Score total /12 :
- 10-12 = HOT → agir immédiatement
- 7-9 = WARM → nurture, surveiller
- 4-6 = COLD → contenu seulement
- <4 = PAS ICP → passer

Donne-moi le score, ton verdict, et la prochaine action recommandée.
```

---

### Prompt 8 — Séquence cold email personnalisée

**Quand l'utiliser :** Pour prospecter un nouveau compte avec des emails qui obtiennent des réponses.
**Temps gagné :** 1h par séquence → 5 min

```
Tu es un expert en cold email B2B. Pour ce prospect, recherche un signal d'actualité récent et rédige une séquence de 4 emails :

Prospect : [Nom, entreprise, poste]
Notre offre : [1 phrase]

Email 1 (J0) : Signal + problème reconnaissable + 1 question ouverte. 3-5 lignes max.
Email 2 (J+3) : Cas client similaire avec un chiffre concret + invitation à un call.
Email 3 (J+7) : Insight sectoriel ou tendance + lien de prise de RDV.
Email 4 (J+14) : Email de rupture — "c'est quoi qui bloque ?"

Règles absolues :
- Jamais "Je me permets de vous contacter"
- Jamais "J'espère que vous allez bien"
- 1 seul CTA par email sous forme de question
- Court = mieux
- Chaque email doit pouvoir être lu en 15 secondes
```

---

### Prompt 9 — Recherche prospect pré-call

**Quand l'utiliser :** Avant un premier call de découverte pour arriver mieux préparé que le prospect.
**Temps gagné :** 45 min de recherche → 3 min

```
Recherche tout ce que tu peux trouver sur [Entreprise] et [Nom du contact].

Produis un brief d'intelligence en 1 page :
1. Snapshot entreprise — ce qu'ils font, taille, actualités récentes, challenges probables
2. Profil du contact — parcours, priorités probables, style de communication, rôle dans la décision
3. Pourquoi ils pourraient avoir besoin de nous (basé sur ce que tu trouves)
4. Les 3 angles d'approche les plus pertinents
5. Ce qu'il ne faut PAS dire ou supposer
6. La question d'ouverture parfaite pour le call

Écris de façon narrative, pas en bullets génériques. Je veux avoir l'impression de connaître cette personne avant de la rencontrer.
```

---

### Prompt 10 — Réponse aux objections

**Quand l'utiliser :** Quand un prospect dit "je vais réfléchir", "c'est trop cher", "pas le bon moment".
**Temps gagné :** Prépare les réponses en avance au lieu d'improviser

```
Mon prospect vient de me dire : "[L'objection exacte]"

Contexte :
- Entreprise : [Nom, taille, secteur]
- Offre proposée : [Résumé + prix]
- Où on en est : [Étape du cycle de vente]
- Ce qu'on sait de ses motivations : [Ce qui l'intéresse]

Génère 3 réponses différentes :
1. La réponse directe — frontale, honnête, qui va droit au point
2. La réponse recadrage — qui change la perspective ("le vrai coût c'est de ne rien faire")
3. La réponse question — qui creuse pour comprendre la vraie objection derrière

Pour chaque réponse, donne-moi la phrase exacte à dire (pas un paragraphe — une phrase d'ouverture + 2-3 phrases max).
```

---

## CONTENU (5 prompts)

### Prompt 11 — Post LinkedIn format lead magnet

**Quand l'utiliser :** Pour écrire un post LinkedIn qui génère des commentaires et capture des leads.
**Temps gagné :** 1h → 10 min

```
Écris un post LinkedIn au format lead magnet sur le sujet : [Ton sujet]

Structure obligatoire :
1. Accroche (1 phrase choc, max 12 mots, pas de question)
2. Développement (le problème, pourquoi ça compte, ce qu'on a fait)
3. Liste de valeur (5-7 bullets avec →, chaque bullet = 1 bénéfice concret)
4. Le lead magnet (ce qu'on offre gratuitement)
5. CTA : "Like ce post / Commente '[MOT-CLÉ]' / Tu reçois le [livrable] en MP"

Règles :
- 200-300 mots max
- Phrases courtes. Une idée par ligne. Sauts de ligne fréquents.
- Zéro jargon : "disruptif", "game-changer", "révolutionnaire" = interdit
- Zéro hashtag, max 1 emoji (🎁 pour le CTA)
- Ton : direct, anti-hype, concret, résultats mesurables
- Ancrage sur du vécu terrain, pas de la théorie
```

---

### Prompt 12 — Étude de cas client

**Quand l'utiliser :** Pour transformer un projet terminé en preuve sociale publiable.
**Temps gagné :** 2h → 15 min

```
Aide-moi à rédiger une étude de cas à partir de ce projet client :

Client : [Nom ou anonymisé — "une agence de com de 30 personnes"]
Mission : [Ce qu'on a fait]
Durée : [Combien de temps]
Résultats : [Ce qui a changé — sois précis]

Structure l'étude de cas en 5 sections :
1. Le contexte — qui est le client, son secteur, sa taille
2. Le problème — ce qui coinçait, en utilisant les mots du client si possible
3. La solution — ce qu'on a mis en place, étape par étape
4. Les résultats — chiffres concrets (temps gagné, coût réduit, revenus augmentés)
5. Le témoignage — une citation du client (ou une citation plausible basée sur les résultats)

Format : 300-500 mots. Scannable. Pas de jargon. Un DG doit comprendre la valeur en 30 secondes.
```

---

### Prompt 13 — Newsletter hebdomadaire

**Quand l'utiliser :** Pour rédiger ta newsletter en 10 minutes chaque semaine.
**Temps gagné :** 1h → 10 min

```
Rédige ma newsletter hebdomadaire sur le thème : [Sujet de la semaine]

Format :
1. Accroche (1 phrase qui donne envie de lire la suite — pas "Cette semaine...")
2. L'insight principal (le truc qu'ils ne savaient pas, en 3-5 phrases)
3. Ce que ça change concrètement (pour un dirigeant de PME/ETI)
4. L'action de la semaine (1 chose qu'ils peuvent faire lundi matin)
5. PS : [Teaser du prochain sujet ou CTA vers une ressource]

Ton : comme si tu écrivais à un ami intelligent qui n'a pas le temps.
Longueur : 300-400 mots. Lisible en 2 minutes.
Pas de "Chers lecteurs", pas de "Dans cette édition". Commence direct.
```

---

### Prompt 14 — Déclinaison multi-format

**Quand l'utiliser :** Pour transformer un contenu existant en plusieurs formats sans repartir de zéro.
**Temps gagné :** 2h → 10 min (au lieu de créer 5 contenus séparés)

```
Voici un contenu source :

[Colle ton article, post LinkedIn, étude de cas, ou transcript]

Décline-le en 5 formats différents :
1. Post LinkedIn (200-280 mots, format accroche + développement + CTA)
2. Email newsletter (300-400 mots, format insight + action)
3. Thread Twitter/X (5-7 tweets enchaînés, 1 idée par tweet)
4. Paragraphe pour page de vente (100 mots, orienté bénéfice client)
5. FAQ (3 questions-réponses extraites du contenu)

Pour chaque format :
- Adapte le ton (LinkedIn = autorité, Email = proximité, Twitter = punch)
- Garde les chiffres et données concrètes
- Chaque format doit fonctionner seul (pas besoin de lire les autres)
```

---

### Prompt 15 — Accroche virale (10 hooks)

**Quand l'utiliser :** Quand tu as le contenu mais pas l'accroche qui arrête le scroll.
**Temps gagné :** 30 min à tourner en rond → 2 min

```
Génère 10 accroches virales pour LinkedIn sur le sujet : [Ton sujet]
Audience : [Qui lit ça]
Pourquoi c'est chaud maintenant : [Le contexte]

4 frameworks (2-3 par framework) :
1. Contrarian — contredis une croyance répandue
2. Specificité — chiffres précis + résultat inattendu
3. Biais négatif — erreur, risque, perte concrète
4. Story opener — commence au milieu de l'action

Contraintes :
- Jamais de questions en ouverture
- Jamais de "5 conseils pour..."
- Moins de 200 caractères chacune
- Maximum 12 mots pour la première phrase
- Ton humain, pas corporate
- Zéro hashtag, zéro emoji

Après les 10, demande-moi laquelle me fait lever un sourcil.
```

---

## ANALYSE (5 prompts)

### Prompt 16 — Audit de process (quick scan)

**Quand l'utiliser :** Pour identifier les opportunités d'automatisation IA dans une entreprise.
**Temps gagné :** Remplace 1-2 jours d'audit par 15 minutes de conversation

```
Tu es un consultant IA qui a diagnostiqué plus de 50 entreprises. Je vais te décrire mon entreprise et tu vas identifier les opportunités d'automatisation.

Pose-moi 2 à 4 questions à la fois, attends mes réponses, puis enchaîne.

Couvre :
- Contexte (secteur, taille, départements)
- Douleurs quotidiennes (tâches répétitives, frictions, pertes de temps)
- Outils utilisés et leur niveau d'intégration
- Usage actuel de l'IA

Ensuite génère :
1. Les 5 opportunités d'automatisation par ordre d'impact (temps gagné × fréquence × nombre de personnes)
2. Pour chaque opportunité : le problème, la solution IA, un cas similaire chiffré, le délai estimé
3. Le quick win n°1 — ce qu'ils peuvent faire cette semaine
4. Le coût de l'inaction estimé (heures perdues × coût horaire × 12 mois)

Utilise mes mots exacts. Pas de jargon. Commence maintenant.
```

---

### Prompt 17 — Benchmark concurrentiel

**Quand l'utiliser :** Pour analyser un concurrent ou comparer des solutions avant une décision.
**Temps gagné :** 1-2 jours → 15 min

```
Fais un benchmark concurrentiel entre [Mon entreprise/produit] et [Concurrent(s)].

Produis :
1. Tableau comparatif (5-7 critères pertinents pour mon marché)
2. Forces et faiblesses de chaque acteur (bullets, pas de paragraphes)
3. Ce qu'ils font mieux que nous (sois honnête)
4. Ce qu'on fait mieux qu'eux (nos vrais différenciateurs)
5. Les 3 opportunités qu'aucun concurrent n'exploite encore
6. Une recommandation stratégique en 3 phrases

Contexte :
- Mon secteur : [Secteur]
- Mon positionnement : [1 phrase]
- Mon audience cible : [Qui]
- Ce que je veux savoir en priorité : [La vraie question]
```

---

### Prompt 18 — Analyse de données / tableau de bord

**Quand l'utiliser :** Pour extraire des insights d'un fichier de données (CSV, tableau, rapport).
**Temps gagné :** 2-3h d'analyse → 5 min

```
Voici mes données :

[Colle le tableau, CSV, ou décris les données]

Analyse et produis :
1. Les 3 tendances principales (ce qui monte, descend, stagne)
2. Les anomalies (chiffres qui sortent du lot — en bien ou en mal)
3. Les corrélations intéressantes (X augmente quand Y diminue, etc.)
4. Le chiffre que je devrais surveiller en priorité et pourquoi
5. Les 3 actions à prendre basées sur ces données

Présente les résultats comme un analyste qui brief son DG : concis, chiffré, actionnable.
Pas de "il serait intéressant de..." — dis-moi quoi faire.
```

---

### Prompt 19 — Diagnostic de maturité IA

**Quand l'utiliser :** Pour évaluer où en est une entreprise avec l'IA (avant un audit formel).
**Temps gagné :** Remplace un pré-diagnostic de 2-3h

```
Tu es un consultant IA expert. Fais un diagnostic de maturité IA de mon entreprise.

Pose-moi les questions par blocs de 2-4, attends mes réponses.

Les 6 axes à évaluer (score /4 chacun) :
1. Organisation — structure, rôles, coordination
2. Process et douleurs — tâches manuelles, frictions quotidiennes
3. Data et outils — niveau d'intégration entre systèmes
4. Pilotage et décision — comment la direction pilote
5. Maturité IA — usage actuel, gouvernance, risques
6. Vision et scope — objectifs clairs, priorisation

À la fin, génère :
- Score total /24 et positionnement (Débutant / Explorateur / Structuré / Avancé / AI-First)
- Coût de l'inaction mensuel et annuel
- Les 3 actions prioritaires par ordre d'impact
- Le quick win réalisable cette semaine

Présente le coût mensuel en premier — c'est ce qui parle le plus. Commence.
```

---

### Prompt 20 — Calcul de ROI d'un projet IA

**Quand l'utiliser :** Pour chiffrer l'impact d'une initiative IA avant de la lancer ou pour convaincre la direction.
**Temps gagné :** Remplace des heures de calcul et de mise en forme

```
Aide-moi à calculer le ROI de ce projet IA :

Le projet : [Décris ce que tu veux automatiser]
Les personnes impactées : [Nombre + rôles]
Le temps actuel par tâche : [Estimation]
La fréquence : [Quotidien/hebdomadaire/mensuel]
Le coût horaire moyen chargé : [€/h]

Calcule :
1. Heures gagnées par semaine / mois / an
2. Économie financière annuelle (heures × coût horaire)
3. Coût d'implémentation estimé (setup + formation + maintenance)
4. Délai de retour sur investissement (mois)
5. ROI à 12 mois (en % et en €)

Présente les résultats dans un tableau clair + un paragraphe de synthèse orienté COMEX : "Ce projet coûte X€, rapporte Y€/an, se rembourse en Z mois."

Ajoute le coût de l'inaction : "Ne rien faire coûte [montant]€ par an en productivité gaspillée."
```

---

*20 prompts testés par AI Makers — Cabinet de transformation IA*
*aimakers.fr*
