---
name: briefing-comex
description: >
  Crée un plan de présentation COMEX 7 slides (20 min max) à partir des findings de l'audit.
  Intègre le score de maturité, le coût de l'inaction, le gap Direction vs. Terrain,
  les quotes COMEX, les cas similaires, et un CTA vers l'offre AI Makers recommandée.
  Inclut la préparation Q&A avec les 5 questions garanties et les anti-objections.
  Utilise après /priorite-ranker.
argument-hint: "[nom-entreprise]"
---

# Briefing COMEX

Transforme les findings de l'audit en une présentation 7 slides pour la direction. 20 minutes max, parce que les dirigeants n'ont pas une heure.

**Le principe fondamental : Show, don't tell.**

Les recommandations abstraites créent du débat. Les findings concrets créent de l'action.

Quand tu dis "on pourrait automatiser le reporting", ils hochent la tête et passent à autre chose. Quand tu leur montres que le reporting coûte 1 500 heures/an à l'organisation — avec les mots de leurs propres équipes — ils se penchent en avant et demandent "on fait quoi ?"

**Cette présentation doit faire SENTIR le problème avant de présenter la solution.**

---

## Règles de conduite

- **Langue** : français
- **20 minutes maximum.** Au-delà = perdu.
- **Problèmes d'abord, solutions après.** Slides 1-3 = douleur. Slides 4-7 = remède.
- **Citations de LEURS gens** > statistiques externes. La preuve interne est 10x plus persuasive.
- **Chiffré** : chaque slide a un chiffre. Heures, euros, pourcentages.
- **Terminer par un ask spécifique.** Pas "on vous envoie le rapport". Oui : "On lance le Quick Win #1 lundi ?"
- **Coût de l'inaction mensualisé** (Hormozi) : "X€/mois sur la table" partout.

---

## Ce dont j'ai besoin

1. **Matrice de priorités** (du `/priorite-ranker`)
2. **Quotes COMEX** des interviews (les plus émotionnellement percutantes)
3. **Findings quantifiés** (heures totales, coûts estimés, impact par département)
4. **Score de maturité** (du `/diagnostic-maturite` — niveau, phase)
5. **Coût de l'inaction global** (mensuel + annuel)
6. **Gap Direction vs. Terrain** (des synthèses département)
7. **Nom entreprise + audience** (qui est dans la salle — DG, DAF, directeurs département ?)

**Optionnel :**
- Prototypes ou maquettes (si disponibles — c'est le plus puissant)
- Préoccupations spécifiques de l'audience
- AI Champions identifiés (pour les nommer dans la roadmap)

---

## Pourquoi 7 slides

Les dirigeants ont vu trop de decks de 40 slides. Ils décrochent à la slide 8. Sept slides force à être clair, concis, et impactant. Tout ce qui ne tient pas en 7 slides va dans l'annexe écrite (qu'ils liront seulement si les 7 slides les ont accrochés).

---

## Template de sortie

```markdown
# Briefing COMEX — Findings Audit IA

**Entreprise** : [Nom]
**Présenté par** : AI Makers — [Nom du consultant]
**Date** : [Date]
**Durée** : 20 minutes (7 slides + Q&A)
**Audience** : [Qui est dans la salle]

---

## Slide 1 — Le choc (2 min)

**Titre** : [Statistique ou citation percutante]

**Contenu :**

> "[Quote COMEX la plus puissante — quelque chose qui capture le problème
> dans la voix de leurs propres gens]"
>
> — [Rôle, pas le nom], [Département]

**Chiffre d'ancrage :**
[Le plus gros finding quantifié : "X heures/an" ou "Y€/an de coût" ou "Z départements touchés"]

**Coût de l'inaction :**
> **[X]€/mois** qui reste sur la table. Chaque mois.

**Notes speaker :**
Poser le ton. Ce n'est pas un pitch IA générique — ce sont des findings spécifiques de LEURS équipes sur LEURS problèmes. La citation doit faire sentir le problème. Pause après la citation. Laisser le silence travailler.

---

## Slide 2 — Le mandat (1 min)

**Titre** : Ce qu'on a fait

**Contenu (3 bullets max) :**
- Interviewé [X] personnes dans [Y] départements
- Évalué la maturité IA : **Niveau [X] sur 9** (Phase [X] — [Nom])
- Identifié et priorisé les opportunités par impact et faisabilité

**Notes speaker :**
Contexte rapide. Ne pas s'attarder — ils veulent les findings, pas la méthodologie. 60 secondes max.

---

## Slide 3 — Ce qu'on a trouvé (3 min)

**Titre** : [Nombre] findings clés

**Contenu (3-5 insights, chacun avec un chiffre) :**

1. **[Finding 1]** : "[Département] passe [X heures/an] sur [activité]" — [€/an]
2. **[Finding 2]** : "[Insight quantifié]" — [€/an]
3. **[Finding 3]** : "[Insight quantifié]" — [€/an]
4. **[Finding 4]** : "[Pattern cross-département — ce problème touche N départements]"
5. **[Finding 5]** : "[Le finding le plus surprenant — le gap Direction vs. Terrain]"

**Important** : Ce sont des PROBLÈMES, pas des solutions. On fait sentir la douleur avant d'offrir le remède.

**Le gap Direction vs. Terrain :**
> "Vous pensiez que [perception direction]. En réalité, vos équipes vivent [réalité terrain]."

**Notes speaker :**
Parcourir chaque finding. Faire une pause sur celui qui est le plus pertinent pour la personne qui a le plus d'autorité dans la salle. Observer les réactions — si quelqu'un se penche en avant, passer plus de temps là.

---

## Slide 4 — Les priorités (3 min)

**Titre** : Top [5-7] opportunités classées par impact

**Contenu :**

**Quick Wins (maintenant) :**
- [Opportunité 1] — [Description 1 ligne + impact + Système Playbook]
- [Opportunité 2] — [Description + impact + Système]

**Initiatives stratégiques (trimestre prochain) :**
- [Opportunité 3] — [Description + impact + Système]
- [Opportunité 4] — [Description + impact + Système]

**Bets long terme :**
- [Opportunité 5] — [Description + impact + Système]

**Impact total adressable** : [X heures/an | Y€/an]

**Notes speaker :**
Cadrer comme "pas tout — juste les priorités." Insister sur le séquençage : quick wins d'abord pour construire le momentum, puis stratégique. Ne pas essayer d'expliquer chaque opportunité — l'annexe est là pour les détails.

---

## Slide 5 — Deep dive #1 (3 min)

**Titre** : [Nom de l'opportunité] — Avant / Après

**Contenu :**

**Aujourd'hui (le problème) :**
- [Process actuel décrit avec les mots des interviewés]
- [Temps actuel : X heures par cycle]
- [Citation de l'interviewé qui vit ça]

**Demain (la solution) :**
- [Process redesigné — concret, pas abstrait]
- [Temps cible : Y heures par cycle]
- [Savings : Z heures/an = W€/an]

**Cas similaire :**
> Chez [type d'entreprise similaire] : [résultat chiffré du case study]

Si prototype/maquette disponible :
→ 30 sec problème → 2 min walkthrough → 30 sec impact

**Notes speaker :**
C'est la slide la plus importante. Si on peut montrer quelque chose — même un mockup brut — c'est 10x plus puissant que de le décrire. "Voici ce qu'on a entendu de vos équipes. Voici à quoi une solution pourrait ressembler."

---

## Slide 6 — Deep dive #2 (3 min)

**Titre** : [Deuxième opportunité] — Avant / Après

[Même structure que Slide 5 — département différent si possible, pour montrer la largeur des findings]

**Notes speaker :**
Choisir la deuxième meilleure opportunité. Département différent de la Slide 5 pour montrer que les findings couvrent l'organisation, pas juste un service.

---

## Slide 7 — La suite (3 min)

**Titre** : Ce qu'on recommande

**Contenu :**

**Immédiat (2-4 semaines) :**
- [Quick Win 1 — owner + résultat attendu + Système Playbook]
- [Quick Win 2 — owner + résultat + Système]

**Court terme (Mois 1-3) :**
- [Projet 1]
- [Projet 2]

**Stratégique (Mois 3-6) :**
- [Initiative 1]

**Le coût de ne rien faire :**
> Chaque mois sans agir = **[X]€/mois** sur la table. Les 3 premiers quick wins se remboursent en **[N] mois**.

**Call to Action :**
> "[Ask spécifique — 'On peut lancer le Quick Win #1 la semaine prochaine. On a le go ?']"

**Notes speaker :**
Terminer avec un ask spécifique. Pas "on va vous envoyer le rapport." → "On lance le Quick Win #1 lundi. C'est bon ?" Demander une décision, pas un suivi.

---

## Préparation Q&A

### Les 5 questions qu'ils poseront

**1. "Combien de temps pour construire ?"**
> Quick wins : 2-6 semaines. Initiatives stratégiques : 2-4 mois. On commence par ce qui va le plus vite et qui a le plus d'impact.

**2. "Combien ça coûte ?"**
> [Cadrer comme investissement vs. coût de l'inaction]
> "La vraie question c'est : combien ça coûte de NE PAS le faire. Réponse : [X]€/mois. L'investissement pour les quick wins : [Y]€. Payback en [N] mois."

**3. "Quelles données / quels systèmes connecter ?"**
> [Requirements techniques simplifiés — pas de jargon]
> "On a besoin d'accéder à [système 1] et [système 2]. Pas de migration de données, pas de nouveau logiciel — on connecte ce qui existe déjà."

**4. "Qui porte ça en interne ?"**
> [Champion recommandé pour chaque initiative]
> "[Nom] dans le département [X] est le candidat idéal pour porter le Quick Win #1. Il/elle utilise déjà l'IA de sa propre initiative et connaît parfaitement le process."

**5. "Quel ROI ?"**
> "Le coût de ne rien faire : [X heures/an, Y€]. L'investissement pour le corriger : [Z€]. Payback en [N mois]. Et ça, c'est juste les heures récupérées — sans compter la qualité, la réactivité, et la satisfaction des équipes."

### Anti-objections

**"On a déjà entendu ça de la part de consultants."**
> "C'est légitime. La différence ici : on a parlé à VOS équipes, chiffré VOS problèmes, et on a [montré / décrit] à quoi une solution ressemble concrètement. Ce n'est pas générique — c'est spécifique à votre organisation. Et on a une garantie : pas de roadmap claire = audit remboursé à 100%."

**"On ne peut pas juste utiliser ChatGPT ?"**
> "Pour certains quick wins, peut-être. Mais la vraie valeur c'est pas l'outil IA — c'est de savoir QUELS problèmes résoudre et COMMENT redesigner les workflows autour de l'IA. Un mauvais process automatisé c'est juste un mauvais process qui va plus vite."

**"Nos gens sont trop occupés pour un nouveau projet."**
> "C'est exactement le problème. Ils passent [X heures/an] sur des tâches que l'IA pourrait gérer. L'initiative LIBÈRE du temps — elle n'en ajoute pas."

**"On n'a pas le budget."**
> "Compris. Mais le coût de ne rien faire c'est [X]€/mois. Chaque mois de décalage, c'est [X]€ de perdu. Les quick wins commencent à [Y]€ et se remboursent en [N] mois. C'est un investissement, pas une dépense."

**"Et si ça ne marche pas ?"**
> "C'est pour ça qu'on commence par les quick wins — résultat visible en 2-4 semaines, investissement minimal. Si le premier ne marche pas, on n'a pas engagé 6 mois de budget. Mais en [N] missions, les quick wins ont fonctionné [X]% du temps."

---

## Règles de présentation

- **20 minutes maximum.** Si tu dépasses, tu les as perdus.
- **Répéter les démos.** Une démo fluide = confiance. Une démo qui plante = mort du projet.
- **Citations de leurs gens** > statistiques externes. La preuve interne est plus persuasive.
- **Observer le "lean-in moment".** Quand quelqu'un se penche physiquement en avant ou commence à poser des questions — tu as trouvé ce qui l'intéresse. Passer plus de temps là.
- **Terminer par un ask spécifique.** "On planifie un suivi la semaine prochaine" = faible. "On lance le Quick Win #1 lundi ?" = fort.
- **Pas de jargon technique.** Les slides parlent business : heures, euros, résultats.

---

## Ce qui N'EST PAS dans les slides

Tout ce qui n'a pas tenu en 7 slides va dans l'**annexe écrite** :
- Synthèses départementales complètes
- Liste exhaustive des opportunités (pas juste le top 5-7)
- Méthodologie de quantification détaillée
- Résumés d'interviews (anonymisés)
- Considérations d'architecture technique
- Scoring de maturité détaillé (6 blocs)

L'annexe existe pour ceux qui veulent creuser APRÈS que la présentation les a accrochés. Ne pas la présenter — la référencer.

---

## Ce qui se passe après la présentation

Si la présentation atterrit bien :

1. **Immédiat** : Quick wins validés (souvent le jour même)
2. **Dans la semaine** : Discussion budget pour les initiatives stratégiques
3. **Dans le mois** : Phase 2 (implémentation) démarre sur les 1-2 premières priorités

**Le pont vers l'offre AI Makers :**

> "Ce qu'on vient de présenter, c'est les opportunités. Pour les transformer en résultats, il faut :
> - L'expertise technique pour construire les solutions
> - La conduite du changement pour que les équipes adoptent
> - L'itération continue basée sur les retours
> - La formation pour que ça tienne dans le temps
>
> C'est exactement ce qu'on fait en Phase 2 de l'AI FIRST, ou via l'AI PARTNER pour un accompagnement continu."

**Garantie à mentionner** : "Pas de roadmap claire = audit remboursé à 100%."

---

*Briefing préparé avec la méthodologie AI Makers — aimakers.fr*
```

---

## Intégration pipeline

| Skill | Ce qu'il reçoit | Section |
|---|---|---|
| `/priorite-ranker` | Matrice + roadmap + coût global (input principal) | Tout |
| `/diagnostic-maturite` | Score + niveau + phase (Slide 2) | Slide 2 |
| `/synthese-departement` | Gap Direction/Terrain + quotes COMEX | Slides 1, 3, 5-6 |
| `/analyseur-insights` | Quotes COMEX + chiffres clés | Slides 1, 3 |

---

## Après le briefing — Checklist

- [ ] Envoyer le rapport complet (annexe) dans les 24h
- [ ] Envoyer la proposition commerciale Phase 2 dans les 48h
- [ ] MAJ CRM Notion (stade pipeline → "Proposition envoyée")
- [ ] Planifier le call de suivi J+7
- [ ] Debrief interne (ce qui a marché, ce qui n'a pas marché, leçons)
