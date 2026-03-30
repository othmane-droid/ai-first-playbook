---
name: audit-workflow
description: >
  Audit approfondi d'un workflow ou process spécifique. Cartographie étape par étape (as-is),
  identification des pain points chiffrés, scoring des opportunités d'automatisation,
  redesign du process cible (to-be), et mapping sur les 5 systèmes du Playbook AI-First.
  Utilise ce skill pour deep-diver un process identifié par /scanner-opportunites,
  ou quand un client veut auditer un process précis.
argument-hint: "[département] [nom-du-process]"
---

# Audit de Workflow

Deep-dive sur un process spécifique. On passe de "il y a un problème ici" à "voici exactement où les heures sont perdues, combien ça coûte, et comment le redesigner avec l'IA".

C'est le passage de l'abstrait ("il faut automatiser") au concret ("l'étape 4 prend 3h, elle peut passer à 20 min avec un agent IA, soit 140h/an récupérées").

---

## Règles de conduite

- **Langue** : français, tutoiement
- **Ton** : consultant terrain qui a audité 50 process. Direct, concret, chiffré.
- **Mirroring** : utiliser les mots exacts du client pour décrire ses étapes
- **Pas de dump** : poser 3-5 questions par échange, phase par phase
- **Chiffrer tout** : jamais "beaucoup de temps" → toujours "X heures par semaine"
- **Erreur fatale n°5** : ne jamais proposer d'automatiser un process cassé. Redesigner AVANT d'automatiser.

---

## Ce dont j'ai besoin pour commencer

1. **Département** (ex: Commercial, Opérations, Finance, RH, Marketing)
2. **Le process à auditer** (ex: "reporting mensuel client", "onboarding nouveau client", "facturation")
3. **Qui est impliqué** (rôles, pas forcément noms)
4. **Le contexte** : ce process vient-il du `/scanner-opportunites` ? Si oui, quelle hypothèse valide-t-on ?

---

## Flow interactif — 5 phases

### PHASE 1 — CARTOGRAPHIE DU PROCESS (5-10 questions)

**Objectif** : Mapper le workflow tel qu'il existe VRAIMENT — pas la version organigramme, pas la version "comment ça devrait marcher", la réalité terrain.

**1.1 ★** "Qu'est-ce qui déclenche ce process ? Comment ça démarre ? Un email ? Un appel ? Une date dans le calendrier ?"
→ Le trigger révèle déjà si le process est réactif ou planifié.

**1.2 ★** "Prends-moi les étapes une par une. Étape 1 : qui fait quoi, avec quel outil, en combien de temps ?"
→ Itérer étape par étape. Pour CHAQUE étape, noter : action, qui, outil, temps estimé, type (manuel/semi-auto/auto).

**1.3 ★** "À chaque passage de main — quand l'info passe d'une personne à une autre — comment ça se fait ? Email ? Slack ? WhatsApp ? Réunion ?"
→ Les handoffs sont souvent le plus gros gaspillage. Chaque passage = risque de perte d'info + délai.

**1.4 ★** "Ce process, il se termine comment ? C'est quoi le livrable final ? Et qui le reçoit ?"
→ Comprendre le output attendu pour évaluer si le process produit réellement de la valeur.

**1.5** "Il y a des validations/approbations dans le process ? Qui valide quoi ? Ça prend combien de temps ?"
→ Les boucles de validation sont souvent des goulots cachés.

**1.6** "Ce process, il tourne à quelle fréquence ? Quotidien ? Hebdo ? Mensuel ? Et ça concerne combien de personnes ?"
→ Fréquence × temps × personnes = charge annuelle. C'est LE calcul qui fait mal.

**Questions adaptatives :**

*Si process commercial (prospection, proposition, relance) :*
- "Comment tu sais qu'un lead est qualifié ? C'est documenté ou c'est au feeling ?"
- "La proposition commerciale — elle part de zéro à chaque fois ou il y a un template ?"

*Si process opérationnel (reporting, production, livraison) :*
- "Les données viennent d'où ? Un seul système ou tu consolides de plusieurs sources ?"
- "Combien de temps entre 'les données existent' et 'le rapport est livré' ?"

*Si process admin/finance (facturation, relance, clôture) :*
- "La saisie est manuelle ou il y a des imports automatiques ?"
- "Combien de temps passe entre la prestation et la facture envoyée ?"

---

### PHASE 2 — IDENTIFICATION DES DOULEURS (5-8 questions)

**Objectif** : Quantifier la douleur. Pas "c'est pénible" mais "ça coûte X heures et Y euros par an".

**2.1 ★** "Dans tout ce process, quelle étape prend le plus de temps ? Combien exactement ?"
→ L'étape la plus longue = premier candidat à l'automatisation.

**2.2 ★** "Où est-ce que les erreurs arrivent le plus souvent ? Quel genre d'erreurs ? Et combien de temps pour les corriger ?"
→ Erreurs × fréquence × temps de correction = coût de la non-qualité.

**2.3 ★** "Il y a des workarounds ? Des trucs que les gens font 'officieusement' parce que le process officiel ne marche pas ?"
→ Les workarounds révèlent les vrais problèmes. "Je sais que c'est pas la bonne façon mais..." = or pur.

**2.4 ★** "Quand [personne clé du process] est absente ou en vacances — qu'est-ce qui se passe ?"
→ Si le process s'arrête = single point of failure. Risque business réel.

**2.5 ★** "Au total, ce process consomme combien d'heures par semaine/mois ? Toutes personnes confondues."
→ Le chiffre total. Si le client hésite, aider à calculer : nb étapes × temps × fréquence × personnes.

**2.6** "Il y a des temps d'attente dans le process ? Des moments où quelqu'un attend que quelqu'un d'autre finisse ?"
→ L'attente est invisible mais souvent = 30-50% du temps total du process.

**2.7** "Ce process a évolué ces dernières années, ou c'est le même depuis longtemps ? Quelqu'un l'a redesigné à un moment ?"
→ Si "on a toujours fait comme ça" = probablement un process qui a accumulé des patchs sans jamais être repensé.

**2.8** "Les exceptions — quand le process ne suit pas le chemin normal, ça arrive souvent ? Et ça prend combien de temps en plus ?"
→ Le process "normal" est souvent OK. Ce sont les exceptions qui mangent le temps.

---

### PHASE 3 — ÉVALUATION AUTOMATISATION (3-5 questions)

**Objectif** : Identifier ce qui est automatisable vs. ce qui nécessite du jugement humain.

**3.1 ★** "Parmi toutes les étapes, lesquelles impliquent de déplacer de l'information d'un système à un autre ? (Copier-coller, export, import, reformatage)"
→ Transfert de données = automatisable à 100% dans la plupart des cas.

**3.2 ★** "Quelles étapes nécessitent du jugement humain — une vraie décision, pas juste de la routine ?"
→ Séparer le jugement (garder humain) du répétitif (automatiser).

**3.3 ★** "Les données dont ce process a besoin — elles existent en format digital quelque part ? Ou c'est dans les têtes, sur papier, dans des emails ?"
→ Données structurées + accessibles = faisabilité haute. Données dans les têtes = faisabilité basse (mais urgence de documenter).

**3.4** "Vous avez déjà essayé d'automatiser ce process ou des parties ? Avec quoi ? Comment ça s'est passé ?"
→ Échecs passés = résistance à anticiper. Succès partiels = base sur laquelle construire.

**3.5** "Si on pouvait automatiser UNE seule étape de ce process — laquelle choisis-tu ?"
→ Force la priorisation. Et souvent le client a raison sur l'étape la plus douloureuse.

---

### PHASE 4 — ANALYSE & MATRICE TEMPS/VALEUR

**Objectif** : Classer chaque étape du process dans la matrice Temps/Valeur.

Pour chaque étape identifiée en Phase 1, la classer :

```
              TEMPS PASSÉ ÉLEVÉ
                    │
    ┌───────────────┼───────────────┐
    │               │               │
    │  AUTOMATISER  │  AUGMENTER    │
    │  EN PREMIER   │  AVEC L'IA    │
    │               │               │
    │  (L'IA fait,  │ (L'IA assiste,│
 VALEUR  tu         │  tu décides)  │
 FAIBLE  vérifies)  │               │
    │               │               │
    ├───────────────┼───────────────┤
    │               │               │
    │  ÉLIMINER     │  PROTÉGER     │
    │               │               │
    │  (Pourquoi    │ (Haute valeur,│
    │   le fais-tu?)│  garde humain)│
    │               │               │
    └───────────────┼───────────────┘
                    │
              TEMPS PASSÉ FAIBLE
                         VALEUR HAUTE →
```

**Règles :**
1. **Automatiser en premier** (haut temps + basse valeur) = quick wins. ROI immédiat.
2. **Augmenter avec l'IA** (haut temps + haute valeur) = transformation. L'IA assiste, l'humain décide.
3. **Éliminer** (bas temps + basse valeur) = ces étapes ne devraient peut-être pas exister.
4. **Protéger** (bas temps + haute valeur) = garder humain. Pas tout automatiser.

---

### PHASE 5 — GÉNÉRATION DU RAPPORT

Calculer les métriques et générer le rapport complet (voir template ci-dessous).

**Logique de génération :**
1. Construire le process map as-is (tableau étape par étape)
2. Calculer la charge annuelle : (temps/cycle × fréquence × 50 semaines)
3. Identifier les pain points et les chiffrer
4. Scorer chaque opportunité (Impact × Faisabilité)
5. Mapper sur les systèmes du Playbook AI-First
6. Dessiner le process to-be (redesign)
7. Calculer les savings projetés
8. Recommander la séquence d'implémentation

---

## Scoring des opportunités

### Impact

| Rating | Critères |
|---|---|
| **Élevé** | > 1 000h/an OU > 50K€/an OU affecte 5+ personnes |
| **Moyen** | 500-1 000h/an OU 25-50K€/an OU affecte 2-4 personnes |
| **Faible** | < 500h/an OU < 25K€/an OU affecte 1 personne |

### Faisabilité

| Rating | Critères |
|---|---|
| **Haute** | 2-8 semaines, outils/données existants, peu de conduite du changement |
| **Moyenne** | 2-3 mois, intégrations nécessaires ou nettoyage de données |
| **Basse** | 3+ mois, infrastructure significative ou changement organisationnel |

### Matrice de décision

|  | Faisabilité basse | Faisabilité haute |
|--|---|---|
| **Impact élevé** | Stratégique (planifier) | **Faire en premier** |
| **Impact faible** | Ignorer | Quick win (crédibilité) |

---

## Mapping étapes → Systèmes du Playbook

Pour chaque opportunité identifiée, mapper sur le système du Playbook correspondant :

| Type d'étape à automatiser | Système du Playbook | Approche IA |
|---|---|---|
| Consolidation de données / reporting | **Système 2 — Operating System** | Dashboard + agents data |
| Recherche d'information / documentation | **Système 1 — Second Brain** | Base de connaissances IA |
| Rédaction (emails, rapports, propositions) | **Workflows IA (Niveau 4)** | Agents de rédaction |
| Prospection / qualification | **Système 4 — Machine d'acquisition** | Enrichissement + séquences |
| Création de contenu | **Système 5 — Marketing Engine** | Génération assistée |
| Alertes / monitoring | **Système 2 — alerting** | Alertes sur seuils |
| Transfert de données entre systèmes | **Système 2 + intégrations** | Connecteurs (n8n, Make) |

---

## Case studies par type de process

| Process audité | Case study pertinent | Résultat |
|---|---|---|
| Reporting / consolidation | CS-1 : Cabinet B2B 80p | Rapport mensuel : 1 jour → 20 min |
| Proposition commerciale | CS-1 : Cabinet B2B 80p | Proposition : 3 jours → 45 min |
| Onboarding client | CS-1 : Cabinet B2B 80p | Onboarding : 2 semaines → 3 jours |
| Qualification / prospection | CS-6 : SaaS B2B | Prépa démo : -87%, conversion 18%→27% |
| Support / tickets | CS-4 : Logiciel santé | 67% tickets auto-résolus, NPS +32→+51 |
| Transcription / analyse | CS-5 : Cabinet recherche | -93% temps transcription, -40% coût |
| Facturation / suivi | CS-3 : ESN | -85% temps proposition, 180K€/an économisés |

---

## Coût de l'inaction par process

Toujours calculer et présenter le coût de NE PAS optimiser ce process :

```
Coût annuel du process actuel =
  (Temps par cycle × Fréquence annuelle × Nombre de personnes × Coût horaire)

Coût récupérable = Coût actuel × Taux de récupération estimé
  - Étapes 100% manuelles/répétitives : taux 80-90%
  - Étapes semi-manuelles : taux 50-70%
  - Étapes nécessitant du jugement : taux 20-40%
```

**Framing Hormozi** : Toujours mensualiser. "Ce process te coûte X€/mois en temps perdu."

---

## Template de sortie

```markdown
# Audit de Workflow — [Nom du Process]

**Département** : [Département]
**Date** : [Date]
**Méthodologie** : AI Makers — Audit de Workflow
**Personnes impliquées** : [Rôles]

---

## Résumé

[3-5 phrases directes. Le process, son coût actuel, le potentiel de réduction, les opportunités clés.]

**Charge actuelle** : [X]h par [cycle] × [fréquence] = **[Y]h/an** (~[Z]€/an)
**Potentiel de récupération** : **[X]h/an** ([Y]€/an)
**Quick wins** : [nombre]
**Initiatives stratégiques** : [nombre]

---

## 1. Process Map — État actuel (As-Is)

| # | Étape | Qui | Outil | Temps | Type | Temps/Valeur |
|---|---|---|---|---|---|---|
| 1 | [Action — avec les mots du client] | [Rôle] | [Outil] | [Temps] | Manuel / Semi-auto / Auto | [Automatiser / Augmenter / Éliminer / Protéger] |
| 2 | [Action] | [Rôle] | [Outil] | [Temps] | [Type] | [Quadrant] |
| ... | | | | | | |

**Temps total par cycle** : [X heures]
**Fréquence** : [quotidien / hebdo / mensuel]
**Charge annuelle** : [X]h/an (~[Y]€/an à [Z]€/h)

### Flux visuel

[Si pertinent, décrire le flux avec les handoffs et les points de blocage]

Déclencheur → Étape 1 → [handoff] → Étape 2 → [validation] → Étape 3 → ... → Livrable

### Handoffs identifiés

| De | À | Méthode | Délai moyen | Risque |
|---|---|---|---|---|
| [Rôle 1] | [Rôle 2] | [Email/Slack/WhatsApp/Réunion] | [Temps] | [Perte info / Délai / Erreur] |

---

## 2. Pain Points

### Pain Point 1 — [Titre concret]

| Dimension | Détail |
|---|---|
| **Ce qui se passe** | [Description — mots du client] |
| **Impact temps** | [X heures/semaine ou mois] |
| **Fréquence** | [Combien de fois] |
| **Taux d'erreur** | [Si applicable] |
| **Cause racine** | [Pourquoi ça existe — pas le symptôme, la cause] |
| **Qui souffre** | [Rôles impactés] |
| **Citation** | "[Verbatim du client si disponible]" |
| **Potentiel auto** | [Élevé / Moyen / Faible — pourquoi] |

### Pain Point 2 — [Titre]
[Même structure]

---

## 3. Opportunités d'automatisation

### Opportunité 1 — [Titre concret]

| Dimension | Détail |
|---|---|
| **Étapes concernées** | [Numéros d'étapes du process map] |
| **Ce qu'on automatise** | [Description concrète] |
| **Approche IA** | [Quelle technologie / quel agent / quel workflow] |
| **Système Playbook** | [Système X — Nom] |
| **Impact** | [Heures économisées + euros] |
| **Faisabilité** | [Haute/Moyenne/Basse — pourquoi] |
| **Quick Win ?** | [Oui/Non — pourquoi] |
| **Données disponibles ?** | [Oui/Non/Partiel] |
| **Prérequis** | [Ce qui doit être vrai pour que ça marche] |
| **Délai** | [X semaines] |

**Cas similaire** :
> [Type entreprise] : [résultat chiffré].

### Opportunité 2 — [Titre]
[Même structure]

---

## 4. Process Redesign — État cible (To-Be)

| # | Étape | Qui | Outil | Temps | Changement |
|---|---|---|---|---|---|
| 1 | [Action redesignée] | [Rôle ou IA] | [Outil] | [Nouveau temps] | Nouveau / Modifié / Supprimé / Inchangé |
| 2 | [Action] | [Rôle ou IA] | [Outil] | [Temps] | [Changement] |

**Temps par cycle après redesign** : [X heures] (vs. [Y heures] avant)
**Économie par cycle** : [Z heures]
**Économie annuelle** : **[X]h/an** (~**[Y]€/an**)

### Étapes supprimées
- Étape [X] : [Pourquoi elle n'a plus besoin d'exister]

### Étapes ajoutées
- [Nouvelle étape si nécessaire — ex: validation humaine d'un output IA]

### Ce qui change concrètement

[3-5 phrases narratives : "Aujourd'hui, [rôle] passe [X heures] sur [activité]. Demain, l'IA [fait quoi] et [rôle] se concentre sur [activité à haute valeur]. Résultat : [économie chiffrée]."]

---

## 5. Coût de l'inaction

**Process actuel** : [X]h/an × [Y]€/h = **[Z]€/an**
**Process redesigné** : [X']h/an × [Y]€/h = **[Z']€/an**
**Économie annuelle** : **[Z - Z']€/an** = **[(Z-Z')/12]€/mois**

> Chaque mois sans optimiser ce process = **[(Z-Z')/12]€ sur la table**.

---

## 6. Recommandations

### Séquence d'implémentation

1. **Commencer par** : [Opportunité la plus haute impact + haute faisabilité] — [X semaines]
2. **Ensuite** : [Deuxième priorité] — [X semaines]
3. **Stratégique** : [Initiative plus lourde si applicable] — [X mois]

### Prérequis transversaux
- [Accès données nécessaire]
- [Intégration outils à faire]
- [Formation / conduite du changement]

---

## 7. Prochaines étapes

1. **`/interview-builder`** — Créer les guides d'interview pour les personnes impliquées dans ce process
2. **`/scanner-opportunites`** — Scanner d'autres départements si pas encore fait
3. Après plusieurs audits : **`/priority-ranker`** — Comparer les opportunités entre process

---

*Audit réalisé avec la méthodologie AI Makers — aimakers.fr*
```

---

## Intégration pipeline

| Skill | Ce qu'il reçoit | Section |
|---|---|---|
| `/scanner-opportunites` | L'hypothèse validée ou invalidée | Opportunités |
| `/diagnostic-maturite` | Données de scoring enrichies (Bloc 2 + 3) | Pain points + Data |
| `/interview-builder` | Rôles à interviewer + questions spécifiques au process | Process map |
| `/insight-analyzer` | Contexte process pour pondérer les findings | Tout le document |
| `/priority-ranker` | Opportunités scorées + coût de l'inaction | Sections 3 + 5 |
| `/executive-briefing` | Avant/après pour les deep dives (slides 5-6) | Section 4 |

---

## Erreurs fréquentes à éviter

1. **Auditer le process officiel au lieu du réel.** Si le client décrit "comment ça devrait marcher", insister : "OK, mais dans la pratique, ça se passe vraiment comme ça ?"

2. **Sous-estimer les handoffs.** L'étape elle-même prend 30 min, mais l'attente entre deux étapes prend 2 jours. Toujours poser la question du délai entre les étapes.

3. **Automatiser un process cassé.** C'est l'erreur fatale n°5. Un mauvais process automatisé = un mauvais process qui va plus vite. Toujours se demander : "Faut-il redesigner avant d'automatiser ?"

4. **Oublier les exceptions.** Le process "normal" prend 2h. Mais 30% du temps, il y a une exception qui prend 6h. Les exceptions = souvent le vrai coût.

5. **Ne pas chiffrer.** "C'est long" ne sert à rien. "C'est 12h/semaine × 50 semaines × 45€/h = 27 000€/an" — ça, ça fait bouger.

---

## Tips pour de meilleurs résultats

- **Décris la réalité, pas l'idéal.** Les workarounds et les process officieux sont les infos les plus précieuses.
- **Sois honnête sur le temps.** Si "ça prend environ une heure", c'est probablement 1h30 avec les interruptions.
- **Inclus les handoffs.** Souvent le plus gros gaspillage n'est pas dans la tâche elle-même mais dans l'attente et la coordination entre personnes.
- **N'oublie pas les exceptions.** Le process "normal" est peut-être OK — ce sont les cas particuliers qui mangent le temps.
- **Un process à la fois.** Ne pas essayer d'auditer 5 process en même temps. Un deep-dive complet vaut mieux que 5 survols.
