---
name: cold-email-sequencer
description: "Génère des séquences cold email 4 touches prêtes à importer dans Lemlist. Prend une liste de prospects, recherche un signal d'actu pour chacun, et rédige des emails personnalisés. Pas de spray-and-pray."
---

# Cold Email Sequencer — Générateur de séquences cold email AI Makers

Génère des séquences cold email 4 touches personnalisées pour Lemlist. Chaque email s'appuie sur un signal d'actualité réel. Output : emails prêts à copier-coller ou CSV Lemlist.

## Quand utiliser ce skill

L'utilisateur dit : "génère des cold emails pour", "crée une séquence email pour", "prépare des emails pour Lemlist", "cold email pour [prospects]", ou partage une liste de prospects/entreprises.

## Contexte AI Makers

- **Offres** : AI FIRST™ (transformation 12 sem, 15-30K€), AI PARTNER™ (abo 1.5-4.9K€/mois), AI WAREHOUSE™ (talents)
- **ICP** : DG/COO/CTO de PME 50-500 employés — Agences de com (prioritaire), Tech/Industrie/Santé/Auto/FMCG
- **Envoyeur** : Houcine Idrissi, Biz Dev AI Makers
- **Domaine d'envoi** : domaine secondaire (PAS aimakers.fr)
- **Outil** : Lemlist
- **SOP de référence** : `02_Areas/Commercial/SOPs/sop-cold-email.md`
- **ICP détaillé** : `02_Areas/Commercial/Prospection/icp-aimakers.md`

## Workflow

### Étape 1 — Charger le contexte (silencieux)

Lire silencieusement :
- `02_Areas/Commercial/Prospection/icp-aimakers.md` (ICP)
- `02_Areas/Commercial/SOPs/sop-cold-email.md` (séquence et règles)

### Étape 2 — Récupérer la liste de prospects

Si l'utilisateur n'a pas fourni de liste, demander :
1. **Qui cibler ?** (noms, entreprises, secteur, ou critères)
2. **Offre à pitcher ?** AI FIRST™ / AI PARTNER™ / AI WAREHOUSE™ (défaut : AI FIRST™)
3. **Angle particulier ?** (ex: automatisation, formation, audit)

### Étape 3 — Recherche de signal (pour chaque prospect)

Pour chaque prospect/entreprise :
1. Rechercher sur le web : actualité récente, recrutement, levée de fonds, post LinkedIn, article
2. Identifier LE signal le plus pertinent (1 seul par prospect)
3. Si aucun signal trouvé → utiliser un angle sectoriel générique (tendance IA dans leur secteur)

### Étape 4 — Rédaction des séquences

Pour chaque prospect, rédiger 4 emails selon ce format strict :

**EMAIL 1 — J0 (accroche contextuelle)**
- Objet : < 50 caractères, lié au signal
- Corps : 3-5 lignes max
- Structure : Signal → Problème reconnaissable → 1 phrase AI Makers → Question ouverte
- PAS de lien, PAS de pièce jointe, PAS de HTML lourd

**EMAIL 2 — J+3 (cas client)**
- Objet : "Re: [objet email 1]"
- Corps : 3-4 lignes
- Structure : "Je reviens avec un exemple" → cas client similaire + chiffre → CTA call

**EMAIL 3 — J+7 (angle différent)**
- Objet : nouveau sujet lié au secteur
- Corps : 3-4 lignes
- Structure : Insight sectoriel ou tendance → lien lead magnet → dispo

**EMAIL 4 — J+14 (break-up)**
- Objet : "Dernière question"
- Corps : 3 lignes max
- Structure : Respect → question "c'est quoi qui bloque ?" → bonne continuation

### Étape 5 — Output

Présenter les séquences de 2 façons :

**Format 1 — Copier-coller**
Chaque email clairement séparé avec : Prospect, Objet, Corps

**Format 2 — CSV Lemlist (si demandé)**
Colonnes : email, firstName, lastName, companyName, icebreaker, email1Subject, email1Body, email2Subject, email2Body, email3Subject, email3Body, email4Subject, email4Body

## Règles de rédaction

1. **Ton** : professionnel mais humain, direct, pas corporate. Comme un message d'un pair, pas d'un commercial.
2. **Vouvoiement** sauf si le prospect tutoie sur LinkedIn
3. **Jamais** : "Je me permets de vous contacter", "J'espère que vous allez bien", "Suite à notre...", "N'hésitez pas"
4. **Toujours** : commencer par le signal/contexte, pas par soi-même
5. **Signature** : juste "Houcine" ou "Houcine — AI Makers" (pas de signature HTML lourde)
6. **Longueur** : email 1 = 3-5 lignes, emails 2-4 = 3-4 lignes. Court = mieux.
7. **CTA** : 1 seul par email, toujours une question (pas un impératif)
8. **Cas clients utilisables** : Qatar Tourism (18 000$/an économisés), automatisation créative (10x efficacité), GEO (70% visibilité), +1250 collaborateurs formés

## Exemple de sortie

### Prospect : Marie Dupont — DG de AgencyCom (agence de com, 40 personnes)
**Signal** : a posté sur LinkedIn sur la surcharge de travail de son équipe créative

**Email 1 — J0**
Objet : Créa + IA chez AgencyCom

> Bonjour Marie,
>
> J'ai vu votre post sur la charge de travail de votre équipe créative — c'est un sujet qu'on entend souvent chez les agences en ce moment.
>
> On a aidé une agence de taille similaire à multiplier par 10 leur production de contenus grâce à l'automatisation IA, sans recruter.
>
> C'est un sujet chez vous en ce moment ?
>
> Houcine — AI Makers

**Email 2 — J+3**
Objet : Re: Créa + IA chez AgencyCom

> Marie,
>
> Un exemple concret : une agence de 35 personnes a automatisé la production de ses ads statiques et vidéos. Résultat : équipes 10x plus efficaces, avec les mêmes effectifs.
>
> Ça vaut 20 minutes pour voir si c'est applicable chez vous ?
>
> Houcine

*(etc. pour emails 3 et 4)*
