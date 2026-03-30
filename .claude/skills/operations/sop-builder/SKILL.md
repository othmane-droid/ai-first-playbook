# Skill: SOP Builder — Générateur de SOPs AI Makers

## Description
Génère une SOP (Standard Operating Procedure) complète et standardisée pour AI Makers, à partir d'un sujet et d'un département. La SOP est sauvegardée au bon endroit dans le second brain.

## Trigger
`/sop-builder`

## Instructions

Quand l'utilisateur déclenche ce skill, suis ces étapes dans l'ordre :

### Étape 1 — Comprendre la demande

Demande à l'utilisateur (si non précisé) :
1. **Quel SOP ?** — le sujet exact (ex: "relance commerciale", "onboarding client A→Z", "process audit complet")
2. **Quel département ?** — parmi : Sales, Onboarding Client, Delivery Audit IA, Delivery Formation, Delivery Implémentation, Offboarding, RH, Finance, Marketing, Gouvernance

### Étape 2 — Rechercher le contexte

1. Lis le `CLAUDE.md` à la racine pour comprendre les offres, la structure, et les conventions
2. Lis la page SOPs dans Notion (`2fbc2daa-75c7-8046-b669-f5dc83da67ac`) pour voir ce qui existe déjà
3. Si pertinent, lis la page Offre AI Makers (`27ec2daa-75c7-8058-becb-f27577e946b4`) ou le Blueprint OS (`31dc2daa-75c7-80a9-83ca-d7be3ad64225`) pour enrichir le contexte

### Étape 3 — Déterminer le chemin de sauvegarde

Utilise ce mapping pour ranger le SOP au bon endroit :

| Département | Dossier |
|---|---|
| Sales / Avant-vente | `02_Areas/Commercial/` → sous-dossier selon le sujet (Prospection, Pricing, Propositions, Relances) |
| Onboarding Client | `02_Areas/Operations_Delivery/Onboarding_Client/` |
| Delivery Audit IA | `02_Areas/Operations_Delivery/Delivery_Audit_IA/` |
| Delivery Formation | `02_Areas/Operations_Delivery/Delivery_Formation/` |
| Delivery Implémentation | `02_Areas/Operations_Delivery/Delivery_Implementation/` |
| Offboarding | `02_Areas/Operations_Delivery/Offboarding_Satisfaction/` |
| RH / Équipe | `02_Areas/RH_Equipe/` → sous-dossier selon le sujet |
| Finance | `02_Areas/Finance_Admin/` → sous-dossier selon le sujet |
| Marketing | `02_Areas/Marketing_Contenu/` → sous-dossier selon le sujet |
| Gouvernance | `02_Areas/Operations_Delivery/Gouvernance_Interne/` |

Nommage : `sop-[sujet-en-kebab-case].md`

### Étape 4 — Générer le SOP

Utilise exactement ce format standardisé :

```markdown
# SOP — [Titre du process]

> **Département** : [département]
> **Responsable** : [rôle principal]
> **Dernière mise à jour** : [date du jour]
> **Statut** : Draft — à valider par Othmane

---

## Objectif

[1-2 phrases : pourquoi ce process existe, quel problème il résout]

## Déclencheur

[Qu'est-ce qui déclenche ce process ? Quel événement, quelle demande, quel signal ?]

## Pré-requis

- [Ce qui doit être en place avant de commencer]
- [Accès, documents, informations nécessaires]

## Étapes

### Étape 1 — [Nom de l'étape]
**Qui** : [responsable]
**Quand** : [timing par rapport au déclencheur]
**Actions** :
1. [Action concrète]
2. [Action concrète]

**Output** : [ce que cette étape produit]

### Étape 2 — [Nom de l'étape]
[même format...]

[...autant d'étapes que nécessaire]

## Templates associés

| Template | Chemin |
|----------|--------|
| [Nom du template] | `03_Resources/Templates_Livrables/[dossier]/template-[nom].md` |

## Points de vigilance

- [Erreur courante à éviter]
- [Cas limite à gérer]

## KPIs de suivi

| KPI | Cible | Comment mesurer |
|-----|-------|-----------------|
| [métrique] | [objectif] | [méthode] |

## Automatisations possibles

- [ ] [Tâche qui pourrait être automatisée via n8n ou Claude]
- [ ] [Autre tâche automatisable]

---

> **Prochaine revue** : [date + 3 mois]
```

### Étape 5 — Règles de rédaction

- **Langue** : Français
- **Ton** : Direct, opérationnel, zéro fluff
- **Chaque étape** doit avoir un responsable (Othmane, Walid, Houcine, ou "Système")
- **Chaque étape** doit avoir un output concret
- **Les templates référencés** doivent pointer vers les vrais chemins dans `03_Resources/Templates_Livrables/`
- **Les automatisations** doivent être réalistes par rapport à la stack (n8n, Claude API, Notion API, Gmail)
- Ne pas inventer de données ou de chiffres
- Penser comme un COO qui standardise le delivery

### Étape 6 — Sauvegarder et confirmer

1. Sauvegarde le fichier au bon chemin
2. Confirme à l'utilisateur :
   - Le chemin du fichier créé
   - Un résumé du SOP (nombre d'étapes, templates associés, automatisations identifiées)
   - Les templates qu'il faudra créer si ils n'existent pas encore
3. Propose de créer le template associé le plus important

### Étape 7 — Suggestion d'amélioration

Toujours terminer par une suggestion concrète pour améliorer le process ou un SOP connexe à construire ensuite.
