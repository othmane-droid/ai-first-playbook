---
name: meeting-prep-brief
description: "Brief complet avant n'importe quel meeting. Contexte entreprise, profils contacts, résumé des échanges email, approche stratégique COO, talking points, objections, questions de qualification/conversion. Crée une page Notion PAR meeting + met à jour le CRM avec les infos contacts. Utilise la recherche web + Google Calendar + Gmail + Notion."
---

# Meeting Prep Brief — Préparation de réunion AI Makers

Brief complet avant tout meeting commercial, partenariat, investisseur ou client. Résumé des échanges, contexte entreprise, profils contacts, approche stratégique, talking points, objections anticipées, questions de closing, et plan d'action.

## Quand utiliser ce skill

L'utilisateur dit : "prépare-moi pour [entreprise]", "meeting prep", "brief-moi sur [entreprise]", "j'ai un call avec [personne] chez [entreprise]", "prépare mon meeting", "prépare mes meetings d'aujourd'hui", "prépare mes réunions", ou toute demande de recherche pré-meeting.

## Trigger batch — "Meetings du jour"

Si l'utilisateur dit "prépare mes meetings d'aujourd'hui" ou "prépare mes réunions" :

1. **Checker Google Calendar** via MCP (`gcal_list_events`) pour la journée en cours (avec `condenseEventDetails: false` pour avoir les attendees)
2. **Filtrer** les meetings pertinents (exclure les blocs perso : morning routine, deep work, sport, LinkedIn, etc.)
3. **Lister** les meetings trouvés et demander confirmation : "J'ai trouvé [N] meetings aujourd'hui : [liste]. Je prépare tous les briefs ?"
4. **Lancer le workflow** (Étapes 1-8) pour chaque meeting en parallèle
5. **Créer une page Notion par meeting** (pas une page commune — une page distincte par réunion)

## Contexte AI Makers

- **Types de meetings** : call découverte (prospect), kick-off client, suivi mensuel, partenariat, investisseur
- **Offres à adapter** : AI FIRST™, AI PARTNER™, AI WAREHOUSE™ selon le contexte
- **Objections fréquentes** : "pas le budget", "pas convaincu", "on attend de voir ailleurs", "on prend le temps de décider", "on a déjà ChatGPT", "quels résultats concrets ?"
- **Concurrents** : Mister IA, AI Sisters, AI Partners, freelances IA, interne ChatGPT
- **Direction offre** : Phase 1 (Audit/Setup/Roadmap) + Phase 2 (Implémentation/Formation)
- **Clients existants** : Toyota, Empruntis, Bonzai Agency, Addictest, Fondation Force

## Workflow

### Étape 1 — Collecter les inputs

Extraire du calendrier et/ou du message :
- **Entreprise** (obligatoire)
- **Nom(s) des contacts** + emails (depuis les attendees du calendrier)
- **Durée du meeting** (impacte la structure du call : 30 min ≠ 60 min)
- **Contexte du meeting** (optionnel) : de quoi il s'agit, stade commercial, historique

Si pas clair, demander : "C'est avec quelle entreprise ? Et qui exactement — les noms m'aident à creuser."

Vérifier aussi dans le CRM Notion (`a34b9c7f-b758-443c-aac4-9dfa42f66599`) et le pipeline (`29ac2daa-75c7-80fc-88fe-000bac16841a`) si cette entreprise est déjà un client ou prospect.

### Étape 2 — Rechercher les échanges email

**Chercher dans Gmail** via MCP (`gmail_search_messages`) :
- `from:[domaine-entreprise] OR to:[domaine-entreprise]`
- `from:[email-contact] OR to:[email-contact]`
- `[nom-entreprise]` (recherche large)

**Lire les emails complets** (`gmail_read_message`) pour reconstruire :
- La chronologie des échanges (qui a écrit quoi, quand)
- Les verbatims clés (ce qu'ils ont dit exactement sur leur besoin)
- Le ton de la relation (vouvoiement/tutoiement, formel/informel)
- Le canal d'acquisition (cold inbound, referral, post-formation, événement, LinkedIn)
- Les engagements pris de part et d'autre

### Étape 3 — Rechercher l'entreprise

3-4 recherches web :

1. **Overview :** `"[Entreprise]"` — activité, taille, stade, produits
2. **Actualités :** `"[Entreprise] [année]"` — levées, lancements, partenariats, changements de direction
3. **Concurrence :** `"[Entreprise] vs OR alternative OR concurrent"` — positionnement
4. **Challenges :** `"[Entreprise] défis OR problèmes OR recrutement OR scaling"` — douleurs

Construire :
- Ce que l'entreprise fait (description narrative, pas juste des bullets)
- Taille et stade (employés, funding, CA si public)
- Actualités récentes (3-5 bullets, plus récent en premier)
- Paysage concurrentiel
- Challenges probables (basé sur le stade, le secteur, l'activité récente)

### Étape 4 — Rechercher les contacts

Pour chaque contact, 1-2 recherches web :

`"[Personne] [Entreprise]"` — rôle, parcours, activité LinkedIn, talks, citations

Par contact :
- Rôle actuel et responsabilités
- Parcours (entreprises précédentes, évolution)
- Activité publique récente (posts, talks, interviews)
- Style de communication probable (formel ? data-driven ? visionnaire ?)
- Ce qui les intéresse probablement (rôle + stade entreprise)
- **Qui est le décideur vs. le porteur de projet** — identifier la dynamique de pouvoir

Pas de noms ? Identifier le décideur probable selon la taille et le type de produit/service.

### Étape 5 — Synthétiser le brief

Le brief doit être **narratif et stratégique**, pas une liste de bullets générique. Écrire comme un COO qui prépare son CEO pour un meeting de closing.

**IMPORTANT — Détection automatique du type de meeting :**
- **R1 prospect (premier call)** → utiliser le format **Brief + Trame Pré-Diagnostic** (format complet ci-dessous)
- **Client existant / suivi / partenariat** → utiliser le format **Brief classique** (sans la trame diagnostic)

Pour détecter si c'est un R1 : vérifier dans le CRM Notion si l'entreprise existe déjà avec un statut post-call. Si c'est un nouveau prospect ou un prospect au stade "À qualifier" → c'est un R1.

```markdown
# Meeting Brief [+ Trame d'interview-diagnostic si R1]: [Nom entreprise]
> Préparé le [date] | Meeting avec : [noms + titres contacts]
> [heure] – [heure] · [plateforme : Teams/Meet/Zoom/physique]
> **Format : [durée] — Call de découverte + pré-diagnostic de maturité IA** [si R1]
> **Côté AI Makers** : Othmane Halim (CEO) + Houcine Idrissi (Biz Dev)
> **Frameworks utilisés** : 9 niveaux de maturité IA · Auto-diagnostic 10 questions · 5 systèmes du Playbook AI-First · Coût de l'inaction [si R1]

## Company Snapshot

[Description narrative de l'entreprise — pas juste des bullets. Expliquer ce qu'ils font, comment ils se positionnent, ce qui les rend uniques. Ton informatif mais vivant.]

- **Fondée :** [année, localisation]
- **Siège :** [adresse si connue]
- **Taille :** [employés, stade, AUM/CA si pertinent]
- **Financement :** [tours, montants, investisseurs]
- [Autres données clés selon le secteur]

## Signaux récents

- **[Date]** — [Signal + pourquoi c'est important pour le meeting]
- **[Date]** — [Signal]
- **[Date]** — [Signal]

## Profils contacts

### [Nom] — [Titre]
- **Background :** [Parcours narratif — pas juste une liste de boîtes. Raconter l'évolution.]
- **Priorités probables :** [Ce qui les drive dans leur rôle actuel]
- **Style :** [Comment communiquer avec cette personne — formel/direct/data-driven/visionnaire]
- **Rôle dans la décision :** [Décideur / Porteur de projet / Influenceur]

## Contexte — Résumé des échanges

**Chronologie complète :**

1. **[Date + heure]** — [Qui → Qui] : *"[Verbatim clé ou résumé de l'échange]"*
2. **[Date]** — [Suite des échanges]
3. ...

**Ce qu'on sait de leur besoin (verbatim) :**
- *"[Citation exacte de ce qu'ils ont dit sur leur besoin]"*
- *"[Autre citation]"*

**Signaux à noter :**
- [Type de lead : inbound/outbound/referral/post-formation]
- [Niveau de sérieux : exploratoire / qualifié / prêt à closer]
- [Dynamique relationnelle : formel/informel, vouvoiement/tutoiement]
- [Budget : mentionné / non mentionné / capacité estimée]

## Why Now

[2-3 phrases connectant les signaux récents, le stade de l'entreprise, et le contexte des échanges pour expliquer pourquoi CE meeting arrive MAINTENANT. Pas de généralités — du spécifique.]

---

# TRAME D'INTERVIEW-DIAGNOSTIC [SECTION R1 UNIQUEMENT]

> **Posture :** On n'est pas là pour poser des questions. On est là pour **diagnostiquer en direct** avec nos frameworks propriétaires (9 niveaux, 10 questions, 5 systèmes), identifier des quick wins concrets, et montrer qu'on est déjà en train de bosser pour eux.
>
> **Référence complète du framework :** `02_Areas/Commercial/SOPs/sop-call-r1-pre-diagnostic.md`
> **Template trame vierge :** `03_Resources/Templates_Livrables/Propositions_Commerciales/template-trame-r1-pre-diagnostic.md`

## Structure du call (60 min)

| Temps | Phase | Objectif | Framework utilisé |
|---|---|---|---|
| 0-5 min | Ouverture & recadrage | Surprendre : on annonce un pré-diagnostic, pas un call commercial | — |
| 5-15 min | Axe 1 — Maturité IA | Situer sur les 9 niveaux : usage actuel, IA fantôme, gouvernance, vision DG | 9 niveaux de maturité IA |
| 15-30 min | Axe 2 — Départements & process | Tour de table des départements, zoom sur les plus douloureux, tâches répétitives, quick wins | 5 systèmes du Playbook |
| 30-40 min | Axe 3 — Pilotage & décision | Cockpit DG, le chiffre qui manque, coût de la lenteur, décisions anticipables | Coût de l'inaction |
| 40-45 min | Axe 4 — Capacité d'exécution | Sponsor, ressources, réaction des équipes, circuit de décision | 5 erreurs fatales |
| 45-55 min | Restitution en direct + quick wins | Livrer le scoring, situer sur la pyramide, présenter les quick wins par département | 5 systèmes + coût de l'inaction |
| 55-60 min | Proposition & closing | Proposer l'audit Phase 1, caler la date | Méthode AI FIRST |

## PHASE 1 — OUVERTURE & RECADRAGE (0-5 min)

**Script d'ouverture :**
> *"[Prénom(s)] — merci pour votre temps [+ référence personnalisée].*
>
> *On a fait nos devoirs de notre côté. On a étudié votre contexte [+ mention spécifique]. Plutôt qu'un call commercial classique, ce que je vous propose c'est de transformer cette heure en mini-diagnostic.*
>
> *Chez AI Makers, on utilise un framework propriétaire — les 9 niveaux de maturité IA — qu'on a développé sur la base de nos audits terrain et des données McKinsey et BCG. On va parcourir ensemble 4 dimensions : votre maturité IA, vos départements et process, votre pilotage décisionnel, et votre capacité d'exécution. À la fin du call, je vous donne un premier scoring et 2-3 quick wins concrets par département. Ça vous va ?"*

## PHASE 2 — AXE 1 : MATURITÉ IA DE L'ORGANISATION (5-15 min)
*S'adresser au décideur d'abord, puis le profil opérationnel*

**Q1 — Déclencheur :** *"Qu'est-ce qui vous a poussé à réfléchir à l'IA maintenant ? Il y a eu un événement déclencheur — une conférence, un concurrent, une frustration interne ?"*
→ Révèle le signal d'achat réel : FOMO, douleur, vision, pression board

**Q2 — État des lieux IA :** *"Aujourd'hui, l'IA chez vous, ça ressemble à quoi concrètement ? Il y a des gens qui utilisent ChatGPT, des outils IA dans certains process, ou c'est encore à zéro ?"*
→ Situe sur la pyramide : Niveau 1 (Conscience) / Niveau 2 (IA fantôme) / Niveau 3 (Outils standardisés) / Niveau 4+ (Workflows IA)

**Q3 — Gouvernance et cadre :** *"Il y a un cadre aujourd'hui ? Une personne référente sur l'IA ? Des règles sur ce qu'on peut ou ne peut pas mettre dans ces outils ?"*
→ Si non : IA fantôme, risque RGPD + AI Act. Si oui : valoriser, scoring plus haut.

**Q4 — Le test en 10 secondes :** *"Si on retirait l'IA de votre entreprise demain matin — qu'est-ce qui se passe ?"*
→ "Rien ne change" = Niv 1-2 / "Quelques personnes ralenties" = Niv 3-4 / "Process entiers s'arrêtent" = Niv 5-6 / "L'entreprise ne peut plus fonctionner" = Niv 7+

**Q5 — Vision DG :** *"Si dans 12 mois l'IA a transformé votre entreprise — ça ressemble à quoi ? Qu'est-ce qui a changé concrètement ?"*
→ Vague = besoin d'éducation (l'audit apporte la vision). Précis = mode exécution.

### Hypothèse pré-call Axe 1
Score estimé : [1-4] — [Conscience (Niv 1-2) / Exploration (Niv 3-4) / Intégration (Niv 5-6) / Transformation (Niv 7-9)]
Justification : [basé sur la recherche]

## PHASE 3 — AXE 2 : CARTOGRAPHIE DES DÉPARTEMENTS & PROCESS (15-30 min)
*Alterner entre le décideur (vue macro) et l'opérationnel (vue terrain)*

**Transition :** *"Maintenant je vais passer département par département pour comprendre comment vos équipes travaillent au quotidien. L'objectif : identifier où l'IA peut avoir un impact immédiat."*

**Q6 — Tour de table des départements :** *"Donnez-moi la liste de vos principaux départements / fonctions. Pour chacun, dites-moi en une phrase : c'est quoi leur quotidien ?"*
→ Cartographie complète pour identifier les départements prioritaires

**Q7 — Le département qui souffre le plus :** *"Si je vous demande : quel département perd le plus de temps sur des tâches répétitives, manuelles, à faible valeur — lequel vous vient en tête immédiatement ?"*
→ C'est le département pilote. Quick win n°1 se cache ici.

**Q8 — Zoom sur le process le plus douloureux :** *"Prenons [ce département]. Décrivez-moi une journée type. Du matin au soir — les étapes, les outils, les décisions à prendre, les informations qui circulent."*
→ On cherche : handoffs manuels, ressaisies, points d'attente

**Q9 — Les tâches que personne n'aime faire :** *"Quelles sont les tâches que vos équipes font mais que personne n'aime faire ? Les trucs ingrats, répétitifs, chronophages."*
→ Mapper aux 5 systèmes : Rédaction/synthèse = S1 / Reporting = S2 / Traitement de masse = S3 / Prospection/relance = S4 / Prévisions/alertes = S5

**Q10 — Le deuxième département :** *"Et le deuxième département où vous voyez le plus de potentiel ?"*
→ 2 quick wins dans 2 départements différents = impact plus large

**Q11 — L'information qui circule mal :** *"Est-ce qu'il y a des situations où l'information arrive trop tard, est incomplète, ou doit être cherchée dans 3 endroits différents ?"*
→ Si oui = Quick win Système 1 (Second Brain)

**Q12 — Le problème des départs :** *"Quand quelqu'un quitte l'entreprise — est-ce que son savoir-faire part avec lui ? Combien de temps pour reformer la personne suivante ?"*
→ Si > 1 mois = Quick win Système 1. Montée en compétence de 3 mois à 3 semaines.

### Hypothèse pré-call Axe 2
Score estimé : [1-4] — [Artisanal / Structuré / Outillé / Augmenté]

## PHASE 4 — AXE 3 : PILOTAGE & DÉCISION (30-40 min)
*S'adresser au décideur*

**Q13 — Le cockpit de pilotage :** *"Aujourd'hui, pour piloter votre activité — vous regardez quoi, à quelle fréquence ? Comité de direction ? Tableau Excel ? WhatsApp ?"*
→ WhatsApp/intuition = Niv 1-2 (Quick win S2) / Excel/reporting hebdo = Niv 3-4 / Dashboard en place = Niv 5+

**Q14 — Le chiffre qui manque :** *"Quel est LE chiffre ou L'indicateur que vous aimeriez avoir sous les yeux tous les matins, mais que vous n'arrivez pas à obtenir facilement ?"*
→ **La question magique.** La réponse = le cas d'usage n°1 du Système 2 (Operating System).

**Q15 — Le coût de la lenteur :** *"Quand un problème surgit — qualité, retard, insatisfaction client — en combien de temps vous êtes au courant ? Et combien de temps pour prendre la décision ?"*
→ Chaque jour de retard = coût mesurable. Chiffrer le coût de l'inaction.

**Q16 — Les décisions qu'on pourrait anticiper :** *"Y a-t-il des situations qui se répètent et que vous pourriez anticiper si vous aviez les bonnes données au bon moment ?"*
→ Si oui = prêt pour Système 5 (Intelligence Layer). Si non : éduquer sur le Niveau 6.

**Q17 — L'expérience de transformation passée :** *"Vous avez déjà vécu un projet de transformation — digitale, organisationnelle ? Qu'est-ce qui a bien marché ? Qu'est-ce qui a coincé ?"*
→ Calibre la vitesse d'exécution et les pièges à éviter.

### Hypothèse pré-call Axe 3
Score estimé : [1-4] — [À l'aveugle / Périodique / Temps réel / Prédictif]

## PHASE 5 — AXE 4 : CAPACITÉ D'EXÉCUTION & SPONSOR (40-45 min)
*S'adresser aux deux*

**Q18 — Le sponsor :** *"Qui porte le sujet IA chez vous ? C'est un projet de la direction, d'un département, ou c'est encore informel ?"*
→ Erreur fatale n°2 : pas de sponsor C-suite. Le soulever directement si absent.

**Q19 — La capacité d'exécution :** *"Vous avez des ressources en interne pour accompagner un projet IA ? Un profil tech, un chef de projet, ou c'est justement ce qui manque ?"*
→ Si pas de ressource : "C'est exactement notre modèle AI PARTNER."

**Q20 — Les équipes sur le terrain :** *"Vos équipes — comment elles réagiraient si demain on leur mettait un outil IA entre les mains ? Enthousiasme, méfiance, résistance ?"*
→ Résistance = conduite du changement + AI Champions / Curiosité = aller vite / Enthousiasme = attention IA fantôme

**Q21 — L'adoption passée :** *"Dernier outil que vous avez déployé — combien de temps avant que les équipes l'utilisent vraiment au quotidien ?"*
→ 2 semaines = agile. 6 mois = formation AI Champions obligatoire.

**Q22 — La décision :** *"Au-delà de vous, qui serait impliqué dans la décision de lancer un premier projet IA ? Et quel serait le process de validation ?"*
→ BANT Authority. Cartographier le circuit de décision.

### Hypothèse pré-call Axe 4
Score estimé : [1-4] — [Pas prêt / Curieux / Prêt / Mobilisé]

## PHASE 6 — RESTITUTION EN DIRECT + QUICK WINS (45-55 min)

### Scoring de maturité (hypothèse pré-call à ajuster en direct)

| Axe | Score estimé /4 | Signification |
|---|---|---|
| Maturité IA de l'organisation | [X] | [1 phrase] |
| Process & départements | [X] | [1 phrase] |
| Pilotage & décision | [X] | [1 phrase] |
| Capacité d'exécution | [X] | [1 phrase] |
| **TOTAL** | **[X] / 16** | **Niveau [X/9] — Phase [X/4]** |

### Coût de l'inaction estimé
[Basé sur le score : 4-6 = 300-500K€/an | 7-9 = 150-300K€/an | 10-12 = 50-150K€/an | 13-16 = <50K€/an]

### Quick wins pré-identifiés par département (à valider pendant le call)

[Identifier 2-4 quick wins basés sur la recherche. Chacun rattaché à un département précis + un Système du Playbook :]

**Quick Win 1 — Département [X] : [Titre] (Système [N] : [Nom])**
> *"Dans votre département [X], vos équipes passent [Y heures/semaine] à [tâche identifiée]. Avec notre [Système N], on automatise ça en [délai]. Résultat : [impact concret]. Chez [client similaire], c'est exactement ce qu'on a fait."*

**Quick Win 2 — Département [X] : [Titre] (Système [N] : [Nom])**
> *"[Description avec le même format]"*

**Quick Win 3 — Département [X] : [Titre] (Système [N] : [Nom])**
> *"[Description avec le même format]"*

Mapping systèmes :
- Système 1 — Second Brain : centraliser la connaissance, éliminer les "tu sais où je trouve...?"
- Système 2 — Operating System : dashboard DG, alerting, vue unifiée de l'activité
- Système 3 — AI Workforce : agents IA qui font les tâches que personne n'aime
- Système 4 — Growth Engine : automatiser la prospection, les relances, le contenu
- Système 5 — Intelligence Layer : prédire, anticiper, détecter les signaux faibles

## PHASE 7 — PROPOSITION & CLOSING (55-60 min)

[Script de closing + questions dans le SOP : `02_Areas/Commercial/SOPs/sop-call-r1-pre-diagnostic.md`]

---

## Objections à préparer

| Objection probable | Contexte spécifique | Réponse (avec framework) |
|---|---|---|
| "[Objection 1]" | [Pourquoi ils la soulèveraient, basé sur leur contexte] | [Réponse concrète avec framework AI Makers] |
| "[Objection 2]" | [Contexte] | [Réponse] |
| "[Objection 3]" | [Contexte] | [Réponse] |

## Ce qu'il faut faire / ne pas faire

### FAIRE
- **Utiliser leurs mots** : [extraire 3-5 mots clés de leurs échanges/brief]
- **Montrer qu'on comprend leur secteur** : [points spécifiques]
- **Valoriser leur maturité** : "Votre [réflexion/brief/démarche] montre [X]. C'est rare."
- **Nommer les frameworks** : "9 niveaux", "5 systèmes", "Playbook AI-First"
- **Mentionner un cas client similaire** : [lequel et pourquoi]
- **Chiffrer le coût de l'inaction**

### NE PAS FAIRE
- [Anti-pattern spécifique au contexte]
- [Anti-pattern]
- Proposer une solution technique trop tôt
- Jargonner IA (parler business)
- Donner un prix avant d'avoir diagnostiqué

## Offre recommandée

**Option 1 (recommandée) : [AI FIRST™ Phase 1 / AI PARTNER™ / AI WAREHOUSE™]**
[Description adaptée — pourquoi cette offre pour ce prospect, périmètre estimé, fourchette de prix, garantie applicable.]

**Option 2 (plan B budget) : [alternative]**
[Description allégée.]

**Graine long terme :** [offre à ne PAS proposer maintenant mais à laisser émerger après l'audit]

**Next step idéal :** [action concrète post-meeting]

## Préparation debrief post-call

- Score BANT : Budget [1-3] | Authority [1-3] | Need [1-3] | Timeline [1-3] = [total]/12
- Score maturité IA : [X/16] → Niveau [X/9] → Phase [X/4]
- Quick wins validés par le prospect
- Dynamique du call
- Objections apparues (prédites vs nouvelles)
- Prochaine étape validée ou à relancer
- Proposition à envoyer : contenu, timing, montant
```

### Étape 6 — Créer la page Notion

Créer automatiquement **une page Notion PAR meeting** via MCP :
- **Titre** : "Brief Meeting — [Entreprise] — [date]"
- **Parent** : Page "Préparation meeting" (`31ec2daa-75c7-8008-ac13-e74e99210377`)
- **Contenu** : le brief complet (Étape 5)

**Règle : toujours 1 page par meeting.** Même en batch mode, chaque meeting a sa propre page Notion. Ça permet de retrouver, mettre à jour et archiver indépendamment.

Confirmer : "Brief créé dans Notion : [lien vers la page]."

### Étape 7 — Mettre à jour le CRM

Après la création du brief, **mettre à jour automatiquement les infos contacts** dans le CRM Notion :

**Pour chaque contact identifié :**

1. **Chercher dans le CRM** (`a34b9c7f-b758-443c-aac4-9dfa42f66599`) et le pipeline (`29ac2daa-75c7-80fc-88fe-000bac16841a`) si l'entreprise existe déjà
2. **Si elle existe** → mettre à jour les infos manquantes (email, téléphone, rôle, notes)
3. **Si elle n'existe pas** → créer une fiche avec les infos collectées :
   - Nom de l'entreprise
   - Nom(s) des contacts + emails + téléphones (extraits des emails et du calendrier)
   - Source du lead (inbound / outbound / referral / événement)
   - Stade : "Appel de découverte" ou le stade approprié
   - Lien vers le brief Notion
   - Date du premier contact

**Infos à capturer automatiquement :**
- **Email** : depuis les attendees du calendrier ou les headers des emails
- **Téléphone** : depuis les signatures d'email (chercher les patterns +33, 06, 07)
- **Adresse** : depuis les signatures d'email ou la recherche web
- **Rôle/Titre** : depuis la recherche web ou les signatures
- **Site web** : depuis le domaine email ou la recherche

Confirmer : "CRM mis à jour : [entreprise] — [infos ajoutées]."

### Étape 8 — Présenter le brief

Afficher inline dans la conversation. Demander : "Quelque chose à ajouter ? Un historique avec cette entreprise que je devrais intégrer ?"

Si contexte supplémentaire → mettre à jour talking points, objections et questions dans la page Notion.

### Étape 9 — Sauvegarder dans le second brain

En plus de Notion, sauvegarder le fichier markdown :
- Client existant → `01_Projects/Clients_Actifs/[entreprise-slug]/brief-meeting-[date].md`
- Prospect → `02_Areas/Commercial/Prospection/brief-[entreprise]-[date].md`

### Étape 10 — Feedback Loop (Debrief post-call)

Se déclenche quand : "debrief le call", "comment s'est passé le meeting", "notes post-call".

1. Poser 3 questions (une par une) :
   - "Qu'est-ce qui est sorti que tu n'attendais pas ? Des surprises ?"
   - "Quels talking points ont atterri ? Lesquels sont tombés à plat ?"
   - "C'est quoi la prochaine étape ? (Follow-up, proposition, dead, besoin d'info)"

2. Mettre à jour le brief sauvegardé (Notion + second brain) avec une section debrief :

```markdown
## Debrief post-call — [date]

**Résultat :** [Prochaine étape]
**Surprises :** [Ce qui n'était pas anticipé]
**Talking points qui ont marché :** [Lesquels et pourquoi]
**Talking points qui n'ont pas marché :** [Lesquels et pourquoi]
**Nouvelles objections apparues :** [Non prédites]
**Questions qui ont bien marché :** [Lesquelles et pourquoi]
**Notes contact mises à jour :** [Insights personnalité, préférences]
**Score BANT :** Budget [1-3] | Authority [1-3] | Need [1-3] | Timeline [1-3] = [total]/12
```

3. **Mettre à jour le CRM** avec :
   - Le résultat du call (next step, statut pipeline)
   - Les notes de personnalité/préférences du contact
   - Le score BANT

4. Si follow-up prévu → préparer les talking points pour le prochain call
5. Si le deal est actif, chaque debrief s'ajoute au même fichier → historique complet

## Principes de qualité du brief

1. **Narratif > Bullets** — Écrire des paragraphes qui racontent une histoire, pas des listes sèches. Le brief doit se lire comme un memo de COO, pas comme un template rempli.
2. **Spécifique > Générique** — Chaque talking point, objection et question doit être ancré sur le contexte SPÉCIFIQUE de ce prospect. Pas de formules passe-partout.
3. **Verbatims > Résumés** — Citer les mots exacts du prospect quand possible. "Stratégie IA version Startups US" est 10x plus puissant que "il veut une stratégie IA".
4. **Closer move obligatoire** — Chaque brief doit avoir UNE phrase de closing prête à l'emploi, adaptée au contexte.
5. **Adapter au format** — Un call de 30 min n'a pas la même structure qu'un meeting d'1h. Adapter le nombre de questions et la profondeur du brief.
6. **Identifier la dynamique de pouvoir** — Qui est le décideur ? Qui est le porteur ? Qui est l'influenceur ? Adapter le discours en conséquence.

## Fichiers clés

| Fichier | Chemin / ID |
|---------|-------------|
| Briefs prospects | `02_Areas/Commercial/Prospection/brief-[entreprise]-[date].md` |
| Briefs clients | `01_Projects/Clients_Actifs/[entreprise]/brief-meeting-[date].md` |
| CRM Notion | Base Clients `a34b9c7f-b758-443c-aac4-9dfa42f66599` |
| Pipeline Notion | Suivi des pipelines `29ac2daa-75c7-80fc-88fe-000bac16841a` |
| QG Préparation meeting | `31ec2daa-75c7-8008-ac13-e74e99210377` |
| Google Calendar | Via MCP `gcal_list_events` (toujours `condenseEventDetails: false`) |
| Gmail | Via MCP `gmail_search_messages` + `gmail_read_message` |
