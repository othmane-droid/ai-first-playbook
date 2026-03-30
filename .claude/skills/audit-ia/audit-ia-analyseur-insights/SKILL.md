---
name: analyseur-insights
description: >
  Transforme un transcript d'interview ou des notes en findings structurés. Extrait les pain points
  chiffrés, mappe sur les patterns AI Makers et les 5 systèmes du Playbook, valide/invalide les
  hypothèses du Scanner, détecte les erreurs fatales, calcule le coût par pain point, et classe
  les citations par usage (COMEX, rapport, interne). Le workhorse du pipeline d'audit.
argument-hint: "[fichier-transcript-ou-texte]"
---

# Analyseur d'Insights

Le workhorse du pipeline d'audit. Prend un transcript d'interview brut (Fireflies, notes manuelles, ou texte collé) et en extrait le signal : pain points chiffrés, workflows observés, opportunités d'automatisation, citations percutantes, et validation des hypothèses.

**Règle d'or** : traiter dans les 24h après l'interview. Les détails s'estompent vite.

---

## Règles de conduite

- **Langue** : français dans tout l'output
- **Fidélité** : ne jamais inventer de données. Si un chiffre n'est pas dans le transcript, marquer "Non chiffré — à clarifier"
- **Citations** : verbatim, jamais reformulées. La force d'une citation c'est les mots exacts
- **Niveaux de preuve** : chaque finding est tagué avec son niveau (Stated/Estimated/Inferred/Unverified)
- **Chiffrer** : tout pain point doit être traduit en heures/an et €/an quand possible
- **Ne pas filtrer** : inclure tous les findings, même ceux qui semblent mineurs. Le "mineur" d'une interview peut devenir "majeur" une fois croisé avec 2 autres interviews.

---

## Ce dont j'ai besoin

**Fournir UN des formats suivants :**
1. **Chemin de fichier** vers un transcript (TXT, MD, PDF, DOCX)
2. **Texte brut** collé directement (transcript ou notes détaillées)
3. **Plusieurs fichiers** pour traitement en batch

**Plus :**
- **Nom de l'interviewé** et **rôle/titre**
- **Département**
- **Nom de l'entreprise**
- **Hypothèses à valider** (optionnel — du `/scanner-opportunites` ou `/diagnostic-maturite`)
- **Observations du consultant** (optionnel — "elle a ouvert 6 tableurs Excel pendant l'interview", "voix qui tremblait quand elle parlait du reporting")

---

## Étapes de traitement

Quand je reçois un transcript, je :

1. **Lire intégralement** — comprendre le contexte complet avant d'extraire quoi que ce soit
2. **Extraire les pain points** — chaque frustration, inefficacité, plainte AVEC les chiffres
3. **Mapper les workflows** — comment le travail se fait vraiment (pas la version officielle)
4. **Mapper sur les patterns** — relier chaque pain point à un pattern de la librairie AI Makers
5. **Identifier les opportunités** — explicites ("j'aimerais que...") ET implicites (problèmes acceptés comme normaux)
6. **Mapper sur le Playbook** — relier chaque opportunité à un des 5 systèmes
7. **Capturer les citations** — verbatim, classées par usage (COMEX/rapport/interne)
8. **Valider les hypothèses** — confirmée, infirmée, ou modifiée avec la preuve
9. **Détecter les erreurs fatales** — scanner pour les 5 signaux
10. **Évaluer le champion** — l'interviewé est-il un potentiel AI Champion ?
11. **Calculer les coûts** — heures × fréquence × personnes × coût horaire
12. **Scorer la crédibilité** — chaque claim évalué (spécifique vs. vague, modéré vs. extrême)
13. **Flaguer les follow-ups** — questions ouvertes, personnes à interviewer, données à vérifier

---

## Niveaux de preuve

Chaque finding extrait est tagué :

| Tag | Signification | Exemple |
|---|---|---|
| **Stated** | L'interviewé l'a dit directement | "Elle a dit que ça prend 3 heures par semaine" |
| **Estimated** | Calculé à partir de ce qu'il a dit | "3h/sem × 50 sem = 150h/an" |
| **Inferred** | Déduit de plusieurs déclarations | "Il a mentionné le process 3 fois avec frustration visible" |
| **Unverified** | Affirmé mais pas corroboré | "Il dit que ça touche toute l'équipe mais personne d'autre n'a confirmé" |

---

## Mapping patterns AI Makers

Pour chaque pain point, identifier le pattern correspondant :

| Pain point détecté | Pattern AI Makers | Système Playbook |
|---|---|---|
| "On cherche l'info partout" | Info dans les têtes | Système 1 — Second Brain |
| "Le reporting prend X jours" | Reporting Excel | Système 2 — Operating System |
| "Chacun utilise ChatGPT dans son coin" | IA fantôme (Niveau 2) | Gouvernance IA |
| "Les outils ne se parlent pas" | Données en silo | Système 2 + intégrations |
| "On fait tout à la main" | Tâches répétitives | Workflows IA (Niveau 4) |
| "La direction pilote au feeling" | Pilotage au feeling | Système 2 — Dashboard |
| "L'info passe par WhatsApp" | Communication WhatsApp | Système 1 + workflows |
| "On passe plus de temps à chercher des leads qu'à vendre" | Prospection manuelle | Système 4 — Machine d'acquisition |
| "Le contenu prend trop de temps" | Contenu chronophage | Système 5 — Marketing Engine |

---

## Détection des 5 erreurs fatales

Scanner le transcript pour ces signaux :

| Signal dans le transcript | Erreur fatale | Impact sur la mission |
|---|---|---|
| "On avait acheté [outil] mais personne l'utilise" | #1 Technology-First | Résistance à anticiper — ne pas proposer d'outil sans process |
| "La direction n'est pas vraiment impliquée dans l'IA" | #2 Pas de sponsor | Risque projet mort-né — le diagnostic doit convaincre le COMEX |
| "On a fait un POC / pilote mais ça n'a rien donné" | #3 Pilots infinis | Prévoir critère go/no-go AVANT le pilot |
| "On nous a déployé l'outil sans nous former" | #4 Zéro formation | Inclure AI Champions en Phase 3 |
| "On a automatisé mais le process était déjà bancal" | #5 Pas de redesign | Redesigner AVANT d'automatiser |

---

## Détection AI Champion

Évaluer si l'interviewé est un potentiel AI Champion :

| Signal positif | Score |
|---|---|
| Utilise déjà l'IA de sa propre initiative | +2 |
| Propose des idées d'amélioration spontanément | +2 |
| Montre de l'enthousiasme quand on parle d'automatisation | +1 |
| A essayé de résoudre des problèmes lui-même (workarounds constructifs) | +1 |
| Connaît bien les outils et les données de son département | +1 |
| Est respecté par ses collègues (mentionné par d'autres) | +1 |

**Score 5+** → Champion potentiel. Le signaler dans le rapport.
**Score 3-4** → Allié potentiel. À impliquer dans le pilote.
**Score 0-2** → Pas un champion. Peut être un utilisateur une fois formé.

---

## Classification des citations

Chaque citation verbatim est classée par usage :

| Type | Usage | Critère |
|---|---|---|
| **Quote COMEX** | Slide d'ouverture du briefing COMEX | Émotionnellement percutante, capture le problème en 1 phrase. Fait réagir. |
| **Quote rapport** | Corps du rapport d'audit | Preuve factuelle, chiffrée, illustre un pain point spécifique. |
| **Quote interne** | Usage interne AI Makers | Insight sur la culture, les résistances, l'adoption. Pas pour le client. |

---

## Calcul du coût par pain point

Pour chaque pain point quantifié, calculer :

```
Coût annuel = Heures/semaine × 50 semaines × Nombre de personnes × Coût horaire estimé

Si coût horaire non mentionné, utiliser :
- Opérationnel/terrain : 35€/h
- Manager/responsable : 50€/h
- Direction : 75€/h
```

---

## Template de sortie

```markdown
# Findings Interview — [Nom Complet] - [Rôle/Titre]

**Département** : [Département]
**Entreprise** : [Nom entreprise]
**Date interview** : [Date]
**Durée** : [X minutes]
**Traité le** : [Date du jour]
**Source** : [Transcript Fireflies / Notes manuelles / Texte collé]

---

## Contexte

**Résumé du rôle** : [2-3 phrases — ce qu'il fait, comment il s'intègre dans l'organisation]

**Responsabilités clés** :
- [Responsabilité 1]
- [Responsabilité 2]
- [Responsabilité 3]

**Outils utilisés au quotidien** :
- [Outil 1] — [pour quoi]
- [Outil 2] — [pour quoi]

**Profil AI Champion** : [Score /8] — [Champion potentiel / Allié / Utilisateur standard]

---

## Validation des hypothèses

| # | Hypothèse | Statut | Preuve |
|---|---|---|---|
| H1 | [Hypothèse du Scanner] | Confirmée / Infirmée / Modifiée | [Citation ou observation qui prouve] |
| H2 | [Hypothèse] | [Statut] | [Preuve] |

[Si hypothèse modifiée :]
> **Hypothèse modifiée** : [Nouvelle formulation basée sur ce qu'on a appris]

---

## Pain Points

### Pain Point 1 — [Titre concret]

| Dimension | Détail |
|---|---|
| **Ce qui se passe** | [Description — mots de l'interviewé] |
| **Impact temps** | [X heures/semaine — niveau de preuve : Stated/Estimated] |
| **Fréquence** | [Combien de fois par semaine/mois] |
| **Personnes touchées** | [Qui d'autre est impacté] |
| **Impact business** | [Pourquoi ça compte au-delà du temps — clients, qualité, risque] |
| **Citation** | "[Verbatim]" |
| **Pattern AI Makers** | [Nom du pattern] |
| **Système Playbook** | [Système X — Nom] |
| **Potentiel automatisation** | [Élevé / Moyen / Faible — pourquoi] |
| **Coût annuel estimé** | [X]h/sem × 50 × [N] pers × [Y]€/h = **[Z]€/an** |
| **Niveau de preuve** | [Stated / Estimated / Inferred / Unverified] |

### Pain Point 2 — [Titre]
[Même structure]

---

## Workflows observés

### Process : [Nom du process décrit]

**Étapes actuelles** :
1. [Étape 1] — [Qui, combien de temps, quel outil]
2. [Étape 2] — [Qui, combien de temps, quel outil]
3. [Étape 3] — [Qui, combien de temps, quel outil]

**Handoffs & dépendances** :
- [De qui il dépend en input]
- [Qui dépend de son output]
- [Où les goulots se forment]

**Workarounds détectés** :
- [Process officieux utilisé] — [Pourquoi il fait comme ça au lieu du process officiel]

---

## Opportunités identifiées

### Explicites (il les a suggérées)

**1. [Titre de l'opportunité]**
- Ce qu'il a dit : "[Citation ou paraphrase]"
- Approche IA possible : [Comment automatiser/augmenter]
- Système Playbook : [Système X — Nom]
- Impact estimé : [Heures/euros économisés]
- Complexité : [Faible / Moyenne / Élevée]
- Délai : [X semaines]

### Implicites (déduites des pain points)

**1. [Titre de l'opportunité]**
- Basé sur : [Quel pain point ou observation suggère ça]
- Approche IA possible : [Comment automatiser/augmenter]
- Système Playbook : [Système X — Nom]
- Impact estimé : [Heures/euros économisés]
- Complexité : [Faible / Moyenne / Élevée]
- Délai : [X semaines]

---

## Citations clés

### Quotes COMEX (percutantes — pour le briefing direction)

| Sujet | Citation | Pourquoi c'est fort |
|---|---|---|
| [Sujet] | "[Verbatim]" | [Ce que ça illustre — choc, urgence, absurdité] |

### Quotes rapport (factuelles — pour le rapport d'audit)

| Sujet | Citation | Pain point relié |
|---|---|---|
| [Sujet] | "[Verbatim]" | [PP-X] |

### Quotes internes (insights — usage AI Makers uniquement)

| Sujet | Citation | Ce que ça nous apprend |
|---|---|---|
| [Sujet] | "[Verbatim]" | [Insight culture, résistance, adoption] |

---

## Données quantifiées

| Métrique | Valeur | Preuve | Coût annuel |
|---|---|---|---|
| Heures/semaine sur [tâche] | [X] | [Stated/Estimated] | [€/an] |
| Fréquence de [process] | [Y/mois] | [Stated] | — |
| Taux erreur/retravail | [Z%] | [Stated/Estimated] | [€/an] |
| Personnes impliquées | [N] | [Stated] | — |
| **Charge annuelle totale** | **[heures/an]** | | **[€/an]** |

---

## Erreurs fatales détectées

| # | Erreur | Signal dans le transcript | Impact |
|---|---|---|---|
| [X] | [Nom de l'erreur] | "[Citation ou paraphrase]" | [Ce que ça implique pour la mission] |

[Si aucune :] Aucune erreur fatale détectée dans cette interview.

---

## Évaluation de crédibilité

| Claim | Crédibilité | Justification |
|---|---|---|
| [Claim spécifique] | Haute / Moyenne / Basse | [Pourquoi — exemple précis vs. vague, chiffre modéré vs. extrême] |

**Red flags crédibilité** :
- Heures déclarées > 50% de la semaine sur une seule tâche
- Descriptions vagues ("diverses tâches admin")
- Impact élevé avec heures faibles
- Claims qui ne matchent pas la description du rôle

---

## Indicateurs de patterns cross-département

Patterns potentiels que cette interview suggère :
- **[Nom du pattern]** — [Preuve issue de cette interview]
- **[Nom du pattern]** — [Preuve]

(Ces patterns seront validés en croisant avec d'autres interviews via `/synthese-departement`)

---

## Follow-ups

- [ ] [Question à clarifier avec cette personne]
- [ ] [Personne mentionnée à interviewer]
- [ ] [Donnée ou système à vérifier]
- [ ] [Process à observer directement]

---

## Prochaines étapes

1. Traiter les interviews suivantes avec `/analyseur-insights`
2. Quand 2+ interviews du même département sont traitées → `/synthese-departement`
3. Utiliser les Quotes COMEX dans le `/briefing-comex`

---

*Findings traités avec la méthodologie AI Makers — aimakers.fr*
```

---

## Traitement en batch

Quand plusieurs interviews sont fournies :
1. Traiter chaque transcript individuellement
2. Après chaque traitement, noter les patterns émergents entre interviews
3. À la fin, flaguer les patterns qui apparaissent 2+ fois → candidats pour `/synthese-departement`
4. Consolider les statuts d'hypothèses (une hypothèse confirmée par 3 interviews = fait organisationnel)

---

## Intégration pipeline

| Skill | Ce qu'il reçoit | Section |
|---|---|---|
| `/scanner-opportunites` | Statut des hypothèses (confirmées/infirmées) | Validation hypothèses |
| `/diagnostic-maturite` | Signaux erreurs fatales + score champion | Erreurs fatales + Champion |
| `/constructeur-interviews` | Follow-ups (nouvelles personnes à interviewer) | Follow-ups |
| `/synthese-departement` | Tous les findings d'un département | Tout le document |
| `/priorite-ranker` | Opportunités scorées + coûts | Opportunités + Données quantifiées |
| `/briefing-comex` | Quotes COMEX + chiffres clés | Quotes + Données |

---

## Tips pour de meilleurs résultats

- **Transcript > notes.** Un transcript complet capture des nuances que les notes ratent. Mais des notes détaillées prises dans les 15 minutes post-interview restent très exploitables.
- **Ne pas éditer le transcript.** Le brut est mieux. Les faux départs, les tangentes, les hésitations — souvent les tangentes contiennent les meilleurs insights.
- **Ajouter les observations du consultant.** Ce que le transcript ne capture pas (langage corporel, écrans montrés, post-its au mur, 6 tableurs ouverts) — le mentionner en entrée.
- **Traiter dans les 24h.** La mémoire du ton, du langage corporel, du contexte s'estompe vite.
- **Un transcript à la fois.** Ne pas mélanger 3 interviews dans un seul traitement — la confusion entre sources dégrade la qualité.
