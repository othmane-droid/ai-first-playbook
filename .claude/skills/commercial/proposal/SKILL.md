---
name: proposal
description: "Génère une proposition commerciale AI Makers pré-remplie en HTML/PDF à partir des infos prospect. Recherche Gmail + Notion (CRM/pipeline), calcule le coût de l'inaction, sélectionne les case studies par secteur, applique le template Hormozi 8 pages (value stack, garanties, urgence). Ce skill devrait être utilisé quand l'utilisateur dit 'prépare la propo', 'proposition pour [client]', 'crée un devis', ou '/proposal'."
---

# Proposal — Générateur de propositions commerciales AI Makers

Génère une proposition commerciale complète et brandée AI Makers en 8 pages, style Hormozi (value stack, coût de l'inaction, garanties, urgence), pré-remplie à partir des infos du prospect et des échanges existants.

## Quand utiliser ce skill

L'utilisateur dit : "prépare la propo pour [client]", "proposition commerciale [client]", "crée un devis pour [client]", "proposal [client]", "/proposal", ou toute demande de création de proposition commerciale.

## Workflow

### Étape 1 — Collecter les infos

Extraire du message ou demander **une info à la fois** :

| Info | Obligatoire | Exemple |
|---|---|---|
| Nom de l'entreprise | Oui | "BrightSense Diagnostics" |
| Contact principal (nom + rôle + email) | Oui | "John Volke — CEO — john@brightsense.com" |
| Type de mission | Oui | Audit IA / Formation / Agent IA / AI Engine / AI PARTNER / AI WAREHOUSE |
| Montant envisagé | Oui | "5 000€ HT" |
| Contexte / besoin (verbatims du call) | Oui | Ce que le client a dit pendant le call discovery |
| Durée estimée | Non | "3 jours" / "12 semaines" |
| Secteur d'activité | Non | MedTech / Agence de com / Retail / etc. |

Si l'utilisateur donne tout d'un coup, ne pas reposer les questions.
Si certaines infos manquent et ne sont pas trouvables, marquer "[À compléter]" et continuer.

### Étape 2 — Rechercher le contexte existant

Lancer ces recherches **en parallèle** :

**2a. Gmail** — via MCP `gmail_search_messages` :
- `from:[domaine-entreprise] OR to:[domaine-entreprise]`
- `[nom-entreprise]`
- Lire les emails pertinents (`gmail_read_message`) pour extraire :
  - Verbatims du prospect (mots exacts)
  - Historique des échanges (chronologie)
  - Ton de la relation (vouvoiement/tutoiement)
  - Canal d'acquisition (inbound, referral, masterclass, LinkedIn)

**2b. Notion CRM** — via MCP `notion-search` ou `notion-fetch` :
- Chercher dans le CRM (`a34b9c7f-b758-443c-aac4-9dfa42f66599`) si l'entreprise existe
- Chercher dans le pipeline (`29ac2daa-75c7-80fc-88fe-000bac16841a`)
- Chercher dans les projets (`244c2daa-75c7-809f-affd-d3dae42c4a50`) si déjà client

**2c. Second brain** — chercher dans :
- `01_Projects/Clients_Actifs/` — si dossier client existant
- `02_Areas/Commercial/Prospection/` — si brief meeting existant

### Étape 3 — Préparer le contenu des 8 pages

Consulter le fichier de référence `references/proposal-content-guide.md` pour le détail de chaque page.

**Page 1 — Couverture** :
- Titre : "[Type de mission] pour [NomClient]"
- Accroche : 1-2 phrases de promesse de résultat (pas de description)
- Métas : préparé par Othmane Halim, pour [Contact], date du jour, validité 15 jours

**Page 2 — Le problème & coût de l'inaction** :
- Paragraphe de contexte business (mots du client)
- Citation verbatim du call discovery — **sauf pour les clients existants** qui connaissent déjà AI Makers (dans ce cas, aller droit au contexte et au besoin)
- **Coût de l'inaction** : calculer à partir du temps perdu × coût horaire, ou des opportunités manquées
- Tableau Avant / Après (4 points de chaque côté)

**Page 3 — Notre approche** :
- Adapter les phases selon le type de mission (voir section "Adaptation par offre")
- Timeline visuelle
- Mention du prochain créneau disponible

**Page 4 — Value Stack** :
- Lister chaque composant avec sa valeur unitaire
- La somme des composants doit être 1.5x à 2x le prix réel
- Valeurs basées sur le prix marché ou le temps consultant (pas inventées)
- Afficher : valeur totale (barrée) vs investissement réel

**Page 5 — Les preuves** :
- Sélectionner 2-3 case studies pertinents selon le secteur du prospect (voir section "Sélection des case studies")
- **Pour les clients existants** : cette section peut être allégée voire supprimée — le client connaît déjà AI Makers
- Logos clients : Toyota, Empruntis, Sage, AS Monaco, IBM, ThinkONE, Tribal DDB, BioValley
- Chiffres : 500+ professionnels formés, 95% satisfaction, ROI <30 jours

**Page 6 — Investissement + Garanties** :
- Prix + ROI estimé face à face
- Conditions de paiement : 50% signature, 50% livraison (ou mensuel selon offre)
- Les 5 garanties AI Makers (voir section "Garanties")
- Inclus / Non inclus

**Page 7 — FAQ / Objections** :
- 5 objections standard (voir section "Objections") + 1 spécifique au prospect
- Adapter les réponses au contexte du prospect

**Page 8 — Prochaines étapes** :
- 4 étapes : valider → signer → kick-off → c'est parti
- Urgence : "Nous accompagnons un nombre limité de clients par trimestre"
- Coordonnées Othmane

### Étape 4 — Générer le HTML

Lire le template HTML de référence :
`03_Resources/Templates_Livrables/Propositions_Commerciales/template-proposition-commerciale.html`

**Le template HTML contient déjà :**
- Le logo AI Makers encodé en **base64** (data URI) — ne jamais utiliser de chemin relatif vers un fichier image, Chrome headless ne les résout pas
- Le CSS complet avec les couleurs AI Makers (#2563EB, #1E40AF, #DBEAFE, #0F172A), la typo Inter, et les composants (pricing card, timeline, guarantee box, why cards, signature block, tableaux, highlight/alert/success boxes)
- Les règles de **saut de page** (`page-break-inside: avoid`, `break-inside: avoid`) sur tous les blocs pour éviter les coupures
- Un **bloc signature** double (AI Makers + Client) en dernière page
- **Aucun footer** sur les pages (pas de répétition logo/URL en bas de page)

Dupliquer le template et remplacer tous les placeholders `[...]` par les données réelles collectées aux étapes 1-3.

**Règles de mise en page :**
- La **page de couverture** doit avoir `height: 270mm; overflow: hidden` pour ne pas déborder sur la page 2
- Chaque section majeure doit commencer par `page-break-before: always` si elle risque d'être coupée
- Les tableaux, boxes de garantie, et blocs signature doivent avoir `page-break-inside: avoid`
- Tester visuellement le PDF après génération et ajuster les sauts de page si nécessaire

**Clause de flexibilité (standard pour offres mensuelles) :**
Ajouter systématiquement pour les offres AI PARTNER ou mensuelles : "Vous gardez la liberté d'ajuster le périmètre chaque mois selon vos priorités, lors du monthly report."

**Formation unifiée :**
Si la proposition inclut de la formation, proposer un programme unique pour tous les profils (pas de niveaux séparés). Adapter la profondeur selon le niveau de chaque participant, mais tout le monde suit le même programme.

Sauvegarder le HTML rempli :
- **Prospect** : `02_Areas/Commercial/Propositions/proposition-[nom-client-kebab]-[YYYY-MM-DD].html`
- **Client existant** : `01_Projects/Clients_Actifs/[NomClient_TypeMission]/proposition-[YYYY-MM-DD].html`

### Étape 5 — Convertir en PDF

Exécuter via Bash :

```bash
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --disable-gpu --no-pdf-header-footer --print-to-pdf="[chemin-sortie].pdf" "[chemin-html]"
```

**Important :**
- Utiliser `--no-pdf-header-footer` (pas `--no-margins` ni `--print-to-pdf-no-header` qui sont obsolètes) — c'est le seul flag qui supprime le chemin de fichier en bas de chaque page PDF
- Le PDF est sauvegardé au même emplacement que le HTML, avec extension `.pdf`
- Toujours ouvrir le PDF pour vérification avant de le présenter à l'utilisateur

### Étape 6 — Présenter et confirmer

Afficher un résumé :
- Lien vers le HTML et le PDF
- Les 3 points clés de la proposition (montant, durée, ROI estimé)
- Les éléments marqués "[À compléter]" qui nécessitent une action d'Othmane

Proposer : "Tu veux que j'ajuste quelque chose avant envoi ?"

## Adaptation par offre

### AI FIRST™ (12 semaines)
**Phases :**
- Phase 1 : Audit & Roadmap (3 jours sur site, 2 consultants)
- Phase 2 : Développement & Implémentation (3-6 semaines, 3 agents Quick Wins)
- Phase 3 : AI Champions (3 mois, 8h coaching/mois, 2 500€/mois)

**Value Stack type :**
| Composant | Valeur |
|---|---|
| Audit IA sur site (3 jours, 2 consultants) | 5 000€ |
| Roadmap IA personnalisée 6-12 mois | 3 000€ |
| Cahier des charges + dossier stratégie IA | 2 000€ |
| 3 agents IA Quick Wins en production | 9 000€ |
| Documentation technique + guides d'usage | 2 000€ |
| Dashboard ROI + 15j support post-livraison | 1 500€ |
| Programme AI Champions 12 semaines | 7 500€ |
| Playbook IA personnalisé | 2 000€ |
| **Valeur totale** | **32 000€** |

**Garantie principale :** "Facturation au résultat : +20% de productivité ou remboursé"

### AI PARTNER™ (abonnement mensuel)
**Pas de phases** — service continu :
- 1 ingénieur IA full-time dédié
- 4 agents IA/mois en production
- 8h formation/mois
- 6h consulting stratégique/mois
- Support jour même garanti
- Accès 1500+ automatisations

**Prix :** 5 000€/mois HT, sans engagement, min. 3 mois

**Value Stack type :**
| Composant | Valeur mensuelle |
|---|---|
| Ingénieur IA dédié full-time | 4 500€ |
| 4 agents IA développés et mis en prod | 3 200€ |
| 8h formation/mois | 1 600€ |
| 6h consulting stratégique | 1 200€ |
| Support jour même garanti | 500€ |
| Accès 1500+ automatisations internes | 800€ |
| Playbook IA personnalisé | 500€ |
| **Valeur mensuelle totale** | **12 300€** |

### AI WAREHOUSE™ (talents dédiés)
**Profils et prix :**
- Expert n8n : 3 200€/mois
- Full-Stack IA : 3 600€/mois
- AI Engineer : 4 100€/mois

**Garantie :** "Impact concret en 30 jours ou prolongation gratuite"

## Garanties AI Makers

Toujours inclure les garanties pertinentes selon l'offre :

| Offre | Garantie |
|---|---|
| Audit | "Pas de roadmap claire = audit remboursé à 100%" |
| Implémentation | "Aucun agent non adopté = on retravaille jusqu'à validation" |
| AI Champions | "Aucun champion sans impact = prolongation gratuite 30 jours" |
| AI WAREHOUSE | "Impact concret en 30 jours ou prolongation gratuite" |
| AI FIRST global | "Facturation au résultat : +20% de productivité ou remboursé" |

## Sélection des case studies

Choisir les 2-3 case studies les plus pertinents selon le **secteur** et le **type de mission** du prospect :

| Secteur prospect | Case studies prioritaires |
|---|---|
| Agence de com / Marketing | Bonzai Agency (Toyota), Tribal DDB, Shem's Publicité |
| Santé / Biotech / MedTech | Fondation Force (BioValley), Amgen, BioValley |
| Tech / SaaS | ThinkONE, Engit, Addictest |
| Finance / Assurance | Empruntis, Sage |
| Industrie / Auto | Toyota, AS Monaco |
| Gouvernement / Institutionnel | Qatar Tourism, Capital Grand Est |

**Témoignages nommés disponibles :**
- Mickael Mina (IA-Sage)
- Eric Solal (Engit)
- Mariem Lahlou (ThinkONE)
- Ziyad El Mouniri (Addictest)

Choisir le témoignage le plus pertinent pour le secteur du prospect.

## Objections standard

Les 5 objections pré-remplies dans le template. Adapter les réponses au contexte du prospect :

1. **"Et si ça ne marche pas chez nous ?"** → Garanties (risque partagé)
2. **"On a déjà ChatGPT en interne"** → Outil vs système (tournevis vs chaîne de montage)
3. **"Quelle différence avec un freelance IA ?"** → Système + formation + autonomie + ROI mesuré
4. **"Pas le temps de s'y mettre maintenant"** → Coût de l'inaction + rapidité de déploiement
5. **"Comment vous mesurez le ROI ?"** → KPIs dès le kick-off, dashboard, mesure avant/après

Toujours ajouter une 6e objection spécifique au prospect basée sur le call discovery.

## Calcul du coût de l'inaction

Utiliser l'une de ces méthodes selon les données disponibles :

**Méthode 1 — Temps perdu :**
`(Heures perdues/semaine) × (Coût horaire chargé) × 52 = Coût annuel`

**Méthode 2 — Opportunités manquées :**
`(Nombre d'opportunités manquées/mois) × (Valeur moyenne) × 12 = Coût annuel`

**Méthode 3 — Coût de l'erreur :**
`(Nombre d'erreurs/mois) × (Coût moyen par erreur) × 12 = Coût annuel`

Si les données ne sont pas disponibles, utiliser une estimation conservatrice basée sur le secteur et la taille de l'entreprise. Toujours afficher le raisonnement pour que le prospect puisse vérifier.

Ne jamais inventer de chiffres — si l'estimation est incertaine, l'indiquer clairement.

## Données de référence AI Makers

**Positionnement :** Cabinet de Transformation AI-First (pas "agence")
**Tagline :** "We don't sell AI. We build AI-first companies."
**Différenciation :**
- vs Cabinets conseil : implémentation garantie en prod, facturation au résultat
- vs Agences tech : business-first (70% People, 20% Process, 10% Tech), transfert de compétences
- vs SaaS : sur-mesure, experts dédiés, accompagnement stratégique

**Données marché :**
- 87% utilisent l'IA mais 6% voient un impact (McKinsey)
- 94% des projets IA échouent (Deloitte)
- 74% des CEOs sont décideurs IA (BCG)

**Équipe présentée :**
- Othmane Halim — Fondateur & CEO, Ambassadeur IA EM Lyon, Ambassadeur IA Gouvernement Français
- Walid Boulanouar — CTO, 250+ systèmes développés
- Othmane Khadri — Expert GTM & Growth, YC Startup
- Adel Dahani — Ex IBM Lead Tech IA
- Edouard Willemsen — Ex Capgemini et EM Lyon
- Houcine Idrissi — Ex Polytechnique, Data et IA
- 15+ experts, 25+ années d'expérience, 30+ certifications, 2 bureaux (Paris & Rabat)

## Fichiers clés

| Ressource | Chemin / ID |
|---|---|
| **Template HTML (principal)** | `03_Resources/Templates_Livrables/Propositions_Commerciales/template-proposition-commerciale.html` |
| Template Markdown (obsolète, remplacé par le HTML) | `03_Resources/Templates_Livrables/Propositions_Commerciales/template-proposition-commerciale.md` |
| Brochure commerciale | `03_Resources/brochure-commerciale-aimakers-2026.md` |
| Propositions sauvegardées (prospects) | `02_Areas/Commercial/Propositions/` |
| Propositions sauvegardées (clients) | `01_Projects/Clients_Actifs/[Client]/` |
| CRM Notion | `a34b9c7f-b758-443c-aac4-9dfa42f66599` |
| Pipeline Notion | `29ac2daa-75c7-80fc-88fe-000bac16841a` |
| Projets Notion | `244c2daa-75c7-809f-affd-d3dae42c4a50` |
| Chrome (PDF) | `/Applications/Google Chrome.app/Contents/MacOS/Google Chrome` |

## Principes de qualité

1. **Le prix arrive APRÈS la valeur** — le prospect doit voir le value stack avant le montant
2. **Verbatims > descriptions** — citer les mots exacts du client, pas les reformuler
3. **Chiffres conservateurs** — mieux vaut sous-promettre que sur-promettre le ROI
4. **Garanties collées au prix** — elles détruisent les objections au moment où le prix crée la tension
5. **Urgence réelle** — validité 15 jours, créneaux limités (pas 30 jours)
6. **Case studies pertinents** — même secteur ou même problème que le prospect
7. **Les instructions orange disparaissent à l'impression** — elles servent uniquement de guide
