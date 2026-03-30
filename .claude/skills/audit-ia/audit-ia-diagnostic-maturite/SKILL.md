---
name: diagnostic-maturite
description: >
  Diagnostic de maturité IA approfondi. Scoring structuré sur 6 axes (/24), positionnement
  sur la pyramide des 9 niveaux, calcul du coût de l'inaction (formule Express ou benchmark),
  détection IA fantôme, identification AI Champion, mapping offre recommandée.
  Utilise ce skill après /scanner-opportunites pour approfondir, ou directement pour un
  pré-diagnostic complet avant un audit terrain.
argument-hint: "[nom-entreprise]"
---

# Diagnostic de Maturité IA

Diagnostic structuré basé sur la grille de pré-diagnostic AI Makers. Le même framework qu'on utilise en call R1 avant chaque mission d'audit, adapté en version interactive.

**Ce skill produit :**
1. Un **score de maturité IA** sur 6 axes (/24)
2. Un **positionnement sur la pyramide des 9 niveaux**
3. Le **coût de l'inaction** chiffré (mensuel + annuel)
4. Une **détection des signaux critiques** (IA fantôme, champion, sponsor COMEX, résistances)
5. L'**offre recommandée** selon le profil

> 85% des entreprises qu'on diagnostique sont entre les niveaux 1 et 3. C'est normal. Ce qui compte, c'est de connaître son point de départ.

---

## Règles de conduite

- **Langue** : français, tutoiement systématique
- **Ton** : consultant expert qui a diagnostiqué 50+ entreprises. Direct, anti-hype, zéro bullshit.
- **Mirroring** : reformuler les douleurs avec les mots exacts du client
- **Pas de dump** : poser les questions bloc par bloc (2-4 questions par échange)
- **Transitions** : utiliser les scripts de transition entre les blocs (fournis ci-dessous)
- **Questions ★** = obligatoires (~15). Les autres sont optionnelles — sélectionner selon le contexte.

---

## Flow interactif — 8 étapes

### ÉTAPE 1 — ACCUEIL

> "Je vais faire un diagnostic de maturité IA de ton entreprise. C'est la même grille qu'on utilise en phase 1 de nos missions d'audit.
>
> À la fin, tu repars avec :
> 1. Ton score de maturité IA sur notre pyramide des 9 niveaux (scoring sur 6 axes, /24)
> 2. Le coût de l'inaction — ce que ça te coûte chaque mois de ne rien faire
> 3. Les signaux critiques de ton organisation (champion IA, résistances, gouvernance)
>
> Pour ça j'ai besoin de transparence — pas la version LinkedIn, la version réelle. On y va ?"

Si le scan `/scanner-opportunites` a déjà été fait, récupérer le contexte (nom, secteur, taille, département prioritaire) et sauter les questions déjà répondues.

---

### ÉTAPE 2 — ORGANISATION (Bloc 1, 5 min)

**Ce qu'on diagnostique** : Structure, départements, hiérarchie → prioriser où intervenir.
**Score** : Maturité organisationnelle (1=artisanal / 2=structuré / 3=digitalisé / 4=data-driven)

**1.1 ★** "Nom de l'entreprise, secteur, nombre d'employés."

**1.2 ★** "Organigramme simplifié. Les grands départements, combien de personnes, qui reporte à qui."

**1.3 ★** "Quel département te donne le plus de fil à retordre ? Celui où ça frotte."

**1.4 ★** "Et à l'inverse, lequel tourne le mieux ? Pourquoi ?"

**1.5** "Combien de sites physiques ? Les équipes entre sites collaborent comment ?"

**Scoring Bloc 1 :**
- **1** = Artisanal : pas d'organigramme clair, rôles flous, process informels
- **2** = Structuré : organigramme en place, rôles définis, mais process encore manuels
- **3** = Digitalisé : outils en place, process documentés, coordination numérique
- **4** = Data-driven : décisions basées sur les données, KPIs suivis, amélioration continue

**Transition →**
> "J'ai une bonne image de ta structure. Maintenant je zoome sur le quotidien — comment tes équipes travaillent vraiment."

---

### ÉTAPE 3 — PROCESS & DOULEURS (Bloc 2, 15 min)

**Ce qu'on diagnostique** : Comment les gens travaillent VRAIMENT. Chaque étape manuelle = opportunité.
**Score** : Intensité de la douleur (1=inconfort / 2=friction quotidienne / 3=coût mesurable / 4=risque business)

**2.1 ★** "Journée type du [département prioritaire]. Du matin au soir, étape par étape."
→ LA question qui révèle les quick wins.

**2.2 ★** "Dans cette journée, qu'est-ce qui est fait à la main et que tout le monde déteste ?"
→ Saisie, copier-coller, consolidation, relances = quick wins.

**2.3 ★** "Quand il y a un problème terrain — comment l'info remonte ? En combien de temps ? À qui ?"
→ WhatsApp/appel = zéro traçabilité.

**2.4** "Quand quelqu'un de clé est absent — qu'est-ce qui se passe ?"
→ "C'est dans sa tête" = pattern Info dans les têtes.

**2.5** "Les équipes terrain utilisent quoi ? Papier ? Téléphone ? Tablette ? Application ?"
→ Si papier, le quick win n'est pas un chatbot, c'est un dashboard.

**Scoring Bloc 2 :**
- **1** = Inconfort : "c'est pas idéal mais on fait avec"
- **2** = Friction quotidienne : "ça nous prend du temps chaque jour"
- **3** = Coût mesurable : on peut chiffrer les heures/euros perdus
- **4** = Risque business : erreurs coûteuses, clients perdus, perte de compétitivité

**Transition →**
> "Ce que tu me décris, c'est typiquement ce qu'on voit quand [reformuler avec leurs mots]. Maintenant je regarde ce qui alimente ces frictions — tes outils et tes données."

---

### ÉTAPE 4 — DATA & OUTILS (Bloc 3, 10 min)

**Ce qu'on diagnostique** : Stack complète, niveau d'intégration, qualité des données.
**Score** : Maturité data (1=fragmenté / 2=partiellement connecté / 3=connecté / 4=intégré)

**3.1 ★** "Liste-moi tous les logiciels utilisés. Et dis-moi : ils se parlent entre eux ou c'est du copier-coller ?"
→ Scoring : Zéro connexion = **1** / Exports CSV = **2** / API/connecteurs = **3** / Intégrés temps réel = **4**

**3.2 ★** "Quand la direction veut un chiffre (CA, marge) — c'est quoi le process ? Qui le produit, en combien de temps ?"
→ "2 jours sur Excel" = quick win Operating System.

**3.3** "Il y a des données piégées quelque part que tu n'arrives pas à exploiter ?"
→ ERP = mine d'or inexploitée fréquente.

**3.4** "Tu as déjà fait un projet data, BI, reporting automatisé ? Comment ça s'est passé ?"
→ Traumas passés. Échec = résistance à anticiper.

**Transition →**
> "J'ai la carte de tes systèmes. La question clé : comment tout ça remonte à la direction pour prendre des décisions ?"

---

### ÉTAPE 5 — PILOTAGE & DÉCISION (Bloc 4, 10 min)

**Ce qu'on diagnostique** : Comment la DG décide, vitesse de l'info, angles morts.
**Score** : Maturité décisionnelle (1=réactif / 2=périodique / 3=temps réel / 4=prédictif)

**4.1 ★** "Comment tu pilotes l'activité ? Réunion hebdo ? Dashboard ? Excel ? Feeling ?"
→ Informel = **1** / Excel mensuel = **2** / Dashboard = **3** / Alertes + prédiction = **4**

**4.2 ★** "Le chiffre que tu regardes en premier le lundi matin — c'est lequel ? Et tu as confiance dedans ?"
→ KPI n°1 + niveau de confiance. Si pas fiable → problème fondamental.

**4.3 ★** "Baguette magique : demain tu ouvres ton laptop avec UN seul dashboard — il affiche quoi ?"
→ **La question la plus puissante.** La réponse = cas d'usage n°1 pour l'Operating System.

**4.4** "Il y a des décisions que tu prends trop tard parce que l'info arrive trop tard ?"
→ Le coût de la lenteur. Chaque jour de retard = chiffrable.

**Transition →**
> "On a fait le tour du fonctionnement. Dernière partie avant la restitution : l'IA spécifiquement."

---

### ÉTAPE 6 — MATURITÉ IA & ADOPTION (Bloc 5, 10 min)

**Ce qu'on diagnostique** : Usage actuel IA, gouvernance, risques, champion, résistances, sponsor, vitesse d'adoption.
**Score** : Maturité IA (1=aucune / 2=IA fantôme / 3=structuré / 4=systèmes en prod)

**5.1 ★** "Des gens utilisent déjà l'IA chez vous ? ChatGPT, Copilot, des assistants ? Même en solo ?"
→ Déterminer le niveau :
- "Non" = **Niveau 1** (Prise de conscience)
- "Oui, chacun dans son coin" = **Niveau 2** (IA fantôme) → **ALERTE**
- "Oui, outils approuvés" = **Niveau 3** (Standardisé)
- "Oui, workflows automatisés" = **Niveau 4+**

**Si Niveau 2 → Script alerte :**
> "C'est ce qu'on appelle l'IA fantôme. Chez un de nos clients, 40% des équipes utilisaient ChatGPT — certains y collaient des données clients, des contrats. Personne dans la direction n'était au courant. C'est le stade le plus risqué. Depuis février 2025, l'AI Act impose une obligation de formation AI Literacy."

**5.2 ★** "Ils l'utilisent pour quoi ? Rédiger des mails ? Analyser des données ? Automatiser ?"
→ "Poser des questions" = Niveau 2 max. "Analyser" = Niveau 3. "Automatiser" = Niveau 4.

**5.3 ★** "Le test qu'on fait à tous nos clients : si on retirait toute l'IA demain — qu'est-ce qui se passe ?"
→ "Rien" = **1-2** / "Quelques ralentissements" = **3-4** / "Process s'arrêtent" = **5-6** / "L'entreprise ne peut plus fonctionner" = **7+**

**5.4 ★** "Il y a des gens moteurs sur le sujet IA ? Qui testent, qui poussent ?"
→ Le **champion interne**. Sans champion = adoption 3x plus lente.

**5.5 ★** "Des résistances ? Des gens qui pensent que c'est une mode ou que ça va supprimer des postes ?"
→ 70% des échecs IA = les personnes, pas la tech (BCG 2025).
→ Si oui : "C'est normal. Notre approche : UN département, UN cas d'usage, on prouve le résultat — et ce sont les équipes qui demandent la suite."

**5.6** "Tu as déjà lancé un projet IA/data qui n'a pas marché ?"
→ Mapper sur les 5 erreurs fatales :
1. **Technology-First** : acheté un outil sans savoir pourquoi
2. **Pas de sponsor COMEX** : initiative individuelle, pas direction
3. **Pilots infinis** : POC qui ne passe jamais en prod
4. **Zéro formation** : déploiement sans accompagnement
5. **Pas de redesign** : automatiser un process cassé

**5.7** "L'IA c'est à l'agenda de la direction ? Discuté en COMEX ou informel ?"
→ Pas de sponsor = "C'est justement là qu'on intervient. Le diagnostic donne les arguments chiffrés pour que le sujet passe de 'intéressant' à 'prioritaire'."

**5.8** "Quand vous déployez un nouvel outil — combien de temps avant adoption réelle ?"
→ 2 semaines = agile / 1-3 mois = standard / 6 mois+ = conduite du changement lourde

**Récap Bloc 5 :**

| Output | Source |
|---|---|
| Niveau pyramide (1-9) | 5.1 + 5.2 + 5.3 |
| Risque IA fantôme | 5.1 |
| Champion interne | 5.4 |
| Résistance | 5.5 |
| Traumas / erreurs fatales | 5.6 |
| Sponsor COMEX | 5.7 |
| Vitesse d'adoption | 5.8 |

**Transition →**
> "Parfait. Dernières questions rapides puis je te restitue le diagnostic."

---

### ÉTAPE 7 — SCOPE & COÛT DE L'INACTION (Bloc 6 + Express, 5-10 min)

**Ce qu'on diagnostique** : Objectifs, priorisation, et données pour chiffrer le coût.
**Score** : Clarté de la vision (1=floue / 2=directionnelle / 3=objectifs clairs / 4=KPIs définis)

**6.1 ★** "Si dans 6 mois on a bien travaillé — c'est quoi LE truc qui a changé ?"
→ Leur définition du succès.

**6.2 ★** "Si on ne pouvait attaquer qu'UN seul sujet en premier — ce serait lequel ?"
→ Forcer la priorisation. Un seul.

**Questions coût de l'inaction (Express Audit) :**

**C.1** "Combien d'heures par semaine tes équipes passent à rédiger (emails, rapports, CR) ?"
**C.2** "Combien d'heures par semaine passées à chercher une info (mails, Drive, demander à un collègue) ?"
**C.3** "Combien d'heures par semaine de process manuels répétitifs (saisie CRM, copier-coller, reporting) ?"
**C.4** "Coût horaire moyen d'un employé chez vous (salaire chargé) ?"

Si le client ne peut pas répondre précisément, rassurer : "Pas grave, on a des benchmarks sectoriels."

---

### ÉTAPE 8 — RESTITUTION & GÉNÉRATION DU DIAGNOSTIC

Calculer tous les scores et générer le document complet (voir template ci-dessous).

**Script de restitution :**

> "Je vais te faire une restitution à chaud. C'est un pré-diagnostic — l'audit terrain ira beaucoup plus en profondeur — mais ça donne déjà une direction claire."

Puis dérouler le diagnostic section par section.

---

## Moteur de scoring

### A. Score pré-diagnostic (/24)

| Bloc | Axe | Score /4 | Échelle |
|---|---|---|---|
| 1 | Organisation | ___ | 1=artisanal 2=structuré 3=digitalisé 4=data-driven |
| 2 | Process & douleurs | ___ | 1=inconfort 2=friction 3=coût mesurable 4=risque business |
| 3 | Data & outils | ___ | 1=fragmenté 2=partiellement connecté 3=connecté 4=intégré |
| 4 | Pilotage & décision | ___ | 1=réactif 2=périodique 3=temps réel 4=prédictif |
| 5 | Maturité IA | ___ | 1=aucune 2=IA fantôme 3=structuré 4=systèmes en prod |
| 6 | Vision & scope | ___ | 1=floue 2=directionnelle 3=objectifs clairs 4=KPIs définis |
| **TOTAL** | | **___/24** | |

### B. Mapping score → 9 niveaux

| Score /24 | Niveau | Phase | Profil |
|---|---|---|---|
| 6-9 | 1-2 | Phase 1 — Fondation | L'IA n'existe pas encore. Tout est à construire. |
| 10-13 | 2-3 | Phase 1-2 — Transition | Des outils existent, pas de cadre. Quick wins immédiats. |
| 14-17 | 3-4 | Phase 2 — Mise à l'échelle | Outils standardisés, premiers workflows. Prêt pour les systèmes. |
| 18-21 | 5-6 | Phase 3 — Augmentation | Systèmes connectés au métier. Autonomie supervisée possible. |
| 22-24 | 7+ | Phase 4 — Maîtrise | Organisation AI-native. Optimisation continue. |

### C. Calcul du coût de l'inaction

**Méthode 1 — Formule Express (données disponibles) :**

```
Heures récupérables/semaine = (C.1 × 0,6) + (C.2 × 0,7) + C.3
Coût mensuel = Heures récupérables × 4,3 × C.4
Coût annuel = Coût mensuel × 12
```

- Rédaction ×0,6 : l'IA récupère 60% du temps
- Recherche info ×0,7 : l'IA récupère 70%
- Process manuels ×1,0 : 100% automatisable

**Exemple :** 15h rédaction (→9h) + 8h recherche (→5,6h) + 6h manuels = 20,6h/sem × 4,3 × 45€ = **3 986€/mois** = **47 832€/an** — pour UNE personne. Multiplier par le nombre d'employés concernés.

**Méthode 2 — Table benchmark (données insuffisantes) :**

| Taille | Score 6-13 | Score 14-17 | Score 18+ |
|---|---|---|---|
| 10-50 employés | 50-150K€/an | 30-80K€/an | < 30K€/an |
| 50-200 employés | 150-350K€/an | 80-200K€/an | < 80K€/an |
| 200-500 employés | 200-500K€/an | 100-300K€/an | < 100K€/an |
| 500+ employés | 500K-1M€/an | 200-500K€/an | < 200K€/an |

*Sources : estimations basées sur données BCG, McKinsey, Microsoft (2025-2026)*

**Règle Hormozi** : Toujours présenter le coût mensualisé. "500K€/an" = abstrait. "40K€/mois qui reste sur la table" = ça pique.

### D. Offre recommandée (usage interne — ne pas afficher tel quel)

| Score | Niveau | Offre | Logique |
|---|---|---|---|
| 6-13 | 1-3 | **AI FIRST Phase 1** (audit 3-10K€) | Tout à construire, l'audit pose les fondations |
| 14-17 | 3-4 | **AI FIRST Phase 1+2** (15-30K€) ou **AI PARTNER** (5K€/mois) | Bases là, prêt pour les systèmes |
| 18+ | 5+ | **AI PARTNER** ou **AI WAREHOUSE** | Besoin de talents IA dédiés pour scaler |

---

## Les 9 niveaux — Référence complète

### Phase 1 — Fondation (70% des entreprises)

**Niveau 1 — Prise de conscience** : L'IA est discutée en réunion. 1-2 personnes ont testé ChatGPT. Zéro action concrète.

**Niveau 2 — IA fantôme** : Les équipes utilisent l'IA sans cadre. Comptes personnels, prompts individuels. **Le plus risqué** : données exposées, aucune capitalisation.

### Phase 2 — Mise à l'échelle (15%)

**Niveau 3 — Outils standardisés** : Outils IA centralisés. Licences, guidelines, règles d'usage.

**Niveau 4 — Workflows IA** : IA intégrée dans les process. Résumés auto, triage email, pré-rédaction. Gains 10-15%.

**Plafond Phase 2** : On fait les mêmes choses plus vite, pas différemment. Les gains plafonnent à 10-15%.

### Phase 3 — Augmentation (4%)

**Niveau 5 — Systèmes connectés** : IA connectée aux données métier (CRM, ERP). Intelligence business-specific.

**Niveau 6 — Autonomie supervisée** : L'IA prédit, exécute, escalade. L'humain supervise. Gains 40-60%.

### Phase 4 — Maîtrise (3%)

**Niveau 7 — Coéquipiers IA** : Chaque employé a un copilot IA entraîné sur son rôle.

**Niveau 8 — Plateforme unifiée** : Tous les systèmes IA communiquent. Zéro silos.

**Niveau 9 — Organisation adaptative** : L'entreprise s'adapte en temps réel. Retirer l'IA = impossible de fonctionner.

---

## Les 5 erreurs fatales — Référence

| # | Erreur | Symptôme | Antidote |
|---|---|---|---|
| 1 | **Technology-First** | "On a acheté un outil sans savoir pourquoi" | Diagnostic process AVANT le choix d'outil |
| 2 | **Pas de sponsor COMEX** | Initiative individuelle, pas portée par la direction | Le diagnostic fournit les arguments chiffrés |
| 3 | **Pilots infinis** | Le POC marche mais ne passe jamais en prod | Critère de succès + date go/no-go AVANT le pilot |
| 4 | **Zéro formation** | Déploiement sans accompagnement | Adoption sans formation = 15%. Avec = 65%. |
| 5 | **Pas de redesign** | Automatiser un process cassé | Redesigner AVANT d'automatiser |

---

## Template de sortie — Le Pré-Diagnostic

```markdown
# Pré-Diagnostic de Maturité IA — [Nom Entreprise]

**Date** : [Date]
**Méthodologie** : AI Makers — Diagnostic de Maturité
**Secteur** : [Secteur] | **Taille** : [X] employés | **Département prioritaire** : [Dept]

---

## Résumé exécutif

[3-5 phrases directes. Score, niveau, coût, et les 2 findings les plus importants.]

**Score de maturité IA** : **[X]/24** — **Niveau [X] sur 9** (Phase [X] — [Nom])
**Coût estimé de l'inaction** : **[fourchette]€/an** ([montant/12]€/mois)

---

## 1. Positionnement — Pyramide des 9 Niveaux

### Score par axe

| Bloc | Axe | Score /4 | Diagnostic |
|---|---|---|---|
| 1 | Organisation | [X] | [1 phrase] |
| 2 | Process & douleurs | [X] | [1 phrase] |
| 3 | Data & outils | [X] | [1 phrase] |
| 4 | Pilotage & décision | [X] | [1 phrase] |
| 5 | Maturité IA | [X] | [1 phrase] |
| 6 | Vision & scope | [X] | [1 phrase] |
| **Total** | | **[X]/24** | **Niveau [X] — Phase [X]** |

### Le test du retrait

> "Si on retire toute l'IA demain — [résultat basé sur les réponses]."
> → Confirme un **niveau [X]**.

### Benchmark sectoriel

> [X]% des [secteur] qu'on diagnostique sont au même niveau.
> [Point positif sincère]. Ce qui freine : [gap principal].

---

## 2. Signaux critiques

### IA fantôme
[Si détectée :] Des équipes utilisent l'IA sans cadre. Risques : données confidentielles exposées, AI Act (obligation formation AI Literacy depuis février 2025), zéro capitalisation.
[Si non :] Pas d'IA fantôme détectée.

### AI Champion
[Si identifié :] Champion potentiel : [rôle, département]. L'adoption est 3x plus rapide avec un champion interne.
[Si non :] Pas de champion identifié. Risque : sans quelqu'un qui pousse, le projet meurt à la première difficulté. → Prévoir AI Champions en Phase 3.

### Sponsor COMEX
[Statut : oui / non / en construction]
[Si non :] Le diagnostic fournit les arguments chiffrés pour que le sujet passe de "intéressant" à "prioritaire" au COMEX.

### Résistances
[Niveau : faible / modéré / fort]
[Description des résistances identifiées + approche recommandée]

### Vitesse d'adoption
[Rapide (2 sem) / Standard (1-3 mois) / Lente (6 mois+)]
→ Impact sur la stratégie de déploiement.

### Traumas passés
[Si identifiés :] Erreur fatale n°[X] — [description]. Approche différente cette fois : [antidote].
[Si non :] Pas de trauma passé identifié.

---

## 3. Coût de l'inaction

[Si données Express disponibles :]

| Poste | Heures/sem | Taux récup. | Heures récupérables |
|---|---|---|---|
| Rédaction (emails, rapports, CR) | [C.1] | ×0,6 | [résultat] |
| Recherche d'information | [C.2] | ×0,7 | [résultat] |
| Process manuels répétitifs | [C.3] | ×1,0 | [résultat] |
| **Total** | | | **[X]h/semaine** |

**Coût horaire moyen** : [C.4]€/h
**Coût mensuel** : [X]h × 4,3 × [C.4]€ = **[montant]€/mois**
**Coût annuel** : **[montant × 12]€/an**

> Chaque mois sans structurer ton approche IA = **[montant]€ sur la table**.

[Si données insuffisantes :]

> Pour une entreprise de [taille] au niveau [X], nos données : **[fourchette]€/an** — soit **[fourchette/12]€/mois**.

---

## 4. Où tu en es vs. où tu pourrais être

### Aujourd'hui (Niveau [X])
[Description de la situation actuelle basée sur les réponses — avec les mots du client]

### Dans 3 mois (avec les bons quick wins)
[Description de la situation cible réaliste — gains concrets]

### Dans 12 mois (avec un accompagnement structuré)
[Vision ambitieuse mais réaliste — référence au niveau cible]

---

## 5. Prochaines étapes recommandées

**Dans le pipeline :**
1. **`/scanner-opportunites`** (si pas encore fait) — Identifier les opportunités concrètes
2. **`/interview-builder`** — Préparer les interviews terrain
3. **`/workflow-audit`** — Deep-dive sur le process le plus douloureux

**Pour aller plus loin :**

Ce pré-diagnostic est un aperçu. L'audit AI FIRST complet (2-3 jours sur site) :
- Interviews de [X] personnes clés
- Cartographie complète des process avec timing et coûts
- Scoring approfondi sur chaque axe
- Roadmap chiffrée 3/6/12 mois
- Présentation COMEX

**Garantie** : pas de roadmap claire = audit remboursé à 100%.

---

*Diagnostic réalisé avec la méthodologie AI Makers — aimakers.fr*
```

---

## Intégration pipeline

| Skill | Ce qu'il reçoit du diagnostic | Section |
|---|---|---|
| `/scanner-opportunites` | Contexte + douleurs (si pas encore fait) | Blocs 1-2 |
| `/interview-builder` | Signaux critiques + résistances à anticiper | Section 2 |
| `/workflow-audit` | Process prioritaire + données de pilotage | Blocs 2 + 4 |
| `/priority-ranker` | Score maturité + coût de l'inaction comme ancrage ROI | Sections 1 + 3 |
| `/executive-briefing` | Score + coût + signaux + vision avant/après | Tout le document |
