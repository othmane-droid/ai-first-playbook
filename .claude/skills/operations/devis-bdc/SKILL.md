---
name: devis-bdc
description: "Genere un bon de commande (BDC) AI Makers en PDF avec logo. Reprend le template exact signe par les clients. Ce skill devrait etre utilise quand l'utilisateur dit 'devis', 'bon de commande', 'BDC', 'facture pro forma', '/devis', ou '/bdc'."
---

# Devis / Bon de Commande — AI Makers

Genere un bon de commande professionnel au format PDF avec le logo AI Makers, pret a envoyer par email.

## Quand utiliser ce skill

L'utilisateur dit : "devis pour [client]", "bon de commande [client]", "BDC [client]", "/devis", "/bdc", ou toute demande de creation de devis ou bon de commande.

## Workflow

### Etape 1 — Collecter les infos

Extraire du message ou de la conversation. Si des infos manquent, demander **une info a la fois** :

| Info | Obligatoire | Exemple |
|---|---|---|
| Nom du client (raison sociale complete) | Oui | "Fondation Force pour l'Innovation et la Recherche en Sante" |
| Adresse du client | Oui | "10 Place du Temple-Neuf, 67000 STRASBOURG" |
| SIREN / SIRET du client | Non | "351 982 707 / 351 982 707 00454" |
| Designation de la prestation | Oui | "Formation IA — 1 journee en presentiel" |
| Lieu de la prestation | Oui | "Strasbourg" / "Sur site client" |
| Date(s) de la prestation | Oui | "28/04/2026" |
| Quantite | Oui | 1 |
| Prix unitaire HT ou forfait | Oui | "2 000,00 EUR" |
| Livrables inclus | Non | "Supports de formation, fiches memo, attestations" |

Si l'utilisateur donne tout d'un coup, ne pas reposer les questions.

### Etape 2 — Generer le numero de BDC

Format : `BDC-YYYY-XX-NNN` ou :
- `YYYY` = annee en cours
- `XX` = code client (2 lettres, initiales ou abreviation)
- `NNN` = numero sequentiel (chercher le dernier BDC existant pour ce client)

Exemples : BDC-2026-FF-002 (Fondation Force, 2e BDC), BDC-2026-GP-001 (Geopromede, 1er BDC)

### Etape 3 — Generer le HTML puis le PDF

1. Ecrire le fichier HTML dans : `01_Projects/Clients_Actifs/[NomClient]/bdc-[numero].html`
   - Si le dossier client n'existe pas, le creer.
   - Le logo AI Makers est embarque en base64 dans le HTML (voir section Logo).

2. Convertir en PDF automatiquement via la commande :
   ```bash
   cd "/Users/othmane/Desktop/second brain" && \
   /Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome \
     --headless --disable-gpu --no-pdf-header-footer \
     --print-to-pdf="01_Projects/Clients_Actifs/[NomClient]/bdc-[numero].pdf" \
     "01_Projects/Clients_Actifs/[NomClient]/bdc-[numero].html"
   ```
   Si Chrome n'est pas disponible, essayer avec `wkhtmltopdf` ou indiquer a l'utilisateur d'ouvrir le HTML et faire Cmd+P.

3. Le livrable final est le **PDF**. Le HTML est un intermediaire.

### Etape 4 — Confirmer a l'utilisateur

Dire :
1. Ce qui a ete cree (resume en 1 ligne)
2. Ou le PDF se trouve (chemin exact)
3. "Le PDF est pret — tu peux l'envoyer directement par email."

---

## Template HTML

Informations fixes du prestataire (NE JAMAIS MODIFIER) :

```
PRESTATAIRE : AI MAKERS
Adresse : 60 rue Francois 1er, 75008 Paris, France
SIRET : 990 511 412 00019
Email : othmane@aimakers.fr
Tel : +33 6 67 03 77 87
IBAN : FR76 1695 8000 0124 8798 1662 961
BIC : QNTOFRP1XXX
TVA : Non applicable — Article 293 B du Code General des Impots
CEO : Othmane HALIM
```

Conditions standard (modifiables si besoin) :

```
Validite de l'offre : 30 jours a compter de la date d'emission
Modalites de paiement : Virement bancaire a reception de facture
Livrables inclus : Supports de formation, fiches memo, attestations de formation, acces plateforme e-learning
Annulation : Toute annulation doit etre notifiee au moins 7 jours ouvres avant la date de formation
```

### Structure HTML exacte

```html
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>BDC [NUMERO] — AI Makers x [CLIENT]</title>
<style>
  @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&display=swap');
  * { margin:0; padding:0; box-sizing:border-box; }
  body { font-family:'Inter',sans-serif; color:#0F172A; background:#fff; line-height:1.6; max-width:800px; margin:0 auto; padding:40px; font-size:13px; }

  /* Header */
  .header { display:flex; justify-content:space-between; align-items:center; margin-bottom:40px; }
  .header-left { font-size:11px; color:#64748B; }
  .header-right { font-size:11px; font-weight:700; color:#0F172A; }

  /* Title */
  .title { text-align:center; margin-bottom:48px; }
  .title h1 { font-size:28px; font-weight:800; color:#0F172A; margin-bottom:8px; }
  .title .ref { font-size:13px; color:#64748B; }

  /* Section headings */
  h2 { font-size:18px; font-weight:700; color:#2563EB; margin:32px 0 16px 0; padding-bottom:8px; border-bottom:2px solid #DBEAFE; }

  /* Parties grid */
  .parties { display:grid; grid-template-columns:1fr 1fr; gap:32px; margin:16px 0 32px 0; }
  .partie { background:#F8FAFC; border:1px solid #E2E8F0; border-radius:8px; padding:20px; }
  .partie-label { font-size:11px; font-weight:700; color:#2563EB; text-transform:uppercase; letter-spacing:0.1em; margin-bottom:12px; }
  .partie-name { font-size:15px; font-weight:700; margin-bottom:8px; }
  .partie p { font-size:12px; color:#475569; margin:2px 0; }

  /* Objet */
  .objet { background:#EFF6FF; border-left:4px solid #2563EB; padding:16px 20px; border-radius:0 8px 8px 0; margin:16px 0 32px 0; font-size:13px; color:#1E293B; }

  /* Table */
  table { width:100%; border-collapse:collapse; margin:16px 0; }
  th { background:#1E40AF; color:white; padding:10px 14px; text-align:left; font-size:11px; font-weight:600; text-transform:uppercase; letter-spacing:0.5px; }
  th:last-child, td:last-child { text-align:right; }
  td { padding:10px 14px; border-bottom:1px solid #E2E8F0; font-size:12px; }
  .total-row td { font-weight:700; background:#F1F5F9; font-size:13px; }
  .tva-note { font-size:11px; color:#64748B; font-style:italic; margin:8px 0 24px 0; }

  /* Conditions */
  .conditions { margin:16px 0; }
  .conditions table { font-size:12px; }
  .conditions td:first-child { font-weight:600; color:#0F172A; width:200px; }
  .conditions td:last-child { text-align:left; color:#475569; }
  .conditions td { padding:8px 14px; }

  /* Signature */
  .signatures { display:grid; grid-template-columns:1fr 1fr; gap:32px; margin:48px 0 32px 0; border:1px solid #E2E8F0; border-radius:8px; overflow:hidden; }
  .sig-block { padding:24px; }
  .sig-block:first-child { border-right:1px solid #E2E8F0; }
  .sig-label { font-size:11px; font-weight:700; color:#2563EB; text-transform:uppercase; letter-spacing:0.1em; margin-bottom:12px; }
  .sig-name { font-size:14px; font-weight:700; }
  .sig-role { font-size:11px; color:#64748B; margin-bottom:8px; }
  .sig-field { font-size:11px; color:#94A3B8; margin:4px 0; }
  .sig-space { height:60px; }

  /* Footer */
  .footer-note { text-align:center; color:#2563EB; font-size:12px; font-style:italic; margin:32px 0 16px 0; }
  .footer { text-align:center; color:#94A3B8; font-size:10px; border-top:1px solid #E2E8F0; padding-top:16px; margin-top:16px; }

  @media print {
    body { padding:20px; }
    .signatures { break-inside:avoid; }
  }
</style>
</head>
<body>

<div class="header">
  <div class="header-left" style="font-size:16px;font-weight:800;color:#2563EB;">AI MAKERS</div>
  <div class="header-right">AI MAKERS | Bon de Commande</div>
</div>

<div class="title">
  <h1>BON DE COMMANDE</h1>
  <div class="ref">N&deg; [NUMERO_BDC]</div>
  <div class="ref">Date : [DATE_EMISSION]</div>
</div>

<h2>Parties</h2>
<div class="parties">
  <div class="partie">
    <div class="partie-label">Prestataire</div>
    <div class="partie-name">AI MAKERS</div>
    <p>60 rue Fran&ccedil;ois 1er</p>
    <p>75008 Paris, France</p>
    <p>SIRET : 990 511 412 00019</p>
    <p>Email : othmane@aimakers.fr</p>
    <p>T&eacute;l : +33 6 67 03 77 87</p>
  </div>
  <div class="partie">
    <div class="partie-label">Client</div>
    <div class="partie-name">[NOM_CLIENT]</div>
    <p>[ADRESSE_LIGNE_1]</p>
    <p>[CODE_POSTAL] [VILLE]</p>
    <p>SIREN : [SIREN]</p>
    <p>SIRET : [SIRET]</p>
  </div>
</div>

<h2>Objet de la commande</h2>
<div class="objet">
  [DESCRIPTION_OBJET]
</div>

<h2>D&eacute;tail des prestations</h2>
<table>
  <thead>
    <tr>
      <th>D&eacute;signation</th>
      <th>Quantit&eacute;</th>
      <th>Prix unitaire HT</th>
      <th>Total HT</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>
        <strong>[DESIGNATION_LIGNE]</strong><br>
        <span style="font-size:11px;color:#64748B;">
          [DETAILS_LIGNE]
        </span>
      </td>
      <td>[QUANTITE]</td>
      <td>[PRIX_UNITAIRE]</td>
      <td>[TOTAL_LIGNE]</td>
    </tr>
    <tr class="total-row">
      <td colspan="3">TOTAL HT</td>
      <td>[TOTAL_HT]</td>
    </tr>
  </tbody>
</table>
<p class="tva-note">TVA non applicable &mdash; Article 293 B du Code G&eacute;n&eacute;ral des Imp&ocirc;ts.</p>

<h2>Conditions</h2>
<table class="conditions">
  <tr><td>Validit&eacute; de l'offre</td><td>30 jours &agrave; compter de la date d'&eacute;mission</td></tr>
  <tr><td>Modalit&eacute;s de paiement</td><td>Virement bancaire &agrave; r&eacute;ception de facture</td></tr>
  <tr><td>IBAN</td><td>FR76 1695 8000 0124 8798 1662 961</td></tr>
  <tr><td>BIC</td><td>QNTOFRP1XXX</td></tr>
  <tr><td>Livrables inclus</td><td>[LIVRABLES]</td></tr>
  <tr><td>Annulation</td><td>Toute annulation doit &ecirc;tre notifi&eacute;e au moins 7 jours ouvr&eacute;s avant la date de formation</td></tr>
</table>

<h2>Acceptation et signature</h2>
<p style="font-size:12px;color:#475569;margin-bottom:16px;">En signant ce bon de commande, le client accepte les conditions d&eacute;crites ci-dessus et confirme la commande des prestations d&eacute;taill&eacute;es.</p>

<div class="signatures">
  <div class="sig-block">
    <div class="sig-label">Le Prestataire</div>
    <div class="sig-name">Othmane HALIM</div>
    <div class="sig-role">CEO &mdash; AI Makers</div>
    <div class="sig-field">Date :</div>
    <div class="sig-space"></div>
    <div class="sig-field">Signature :</div>
  </div>
  <div class="sig-block">
    <div class="sig-label">Le Client</div>
    <div class="sig-name">[NOM_ENTITE_CLIENT]</div>
    <div class="sig-field">Nom et fonction du signataire :</div>
    <div class="sig-field">Date :</div>
    <div class="sig-space"></div>
    <div class="sig-field">Signature et cachet :</div>
  </div>
</div>

<div class="footer-note">Bon pour accord &mdash; &Agrave; retourner sign&eacute; &agrave; othmane@aimakers.fr</div>

<div class="footer">
  AI Makers | 60 rue Fran&ccedil;ois 1er, 75008 Paris | SIRET : 990 511 412 00019<br>
  othmane@aimakers.fr | +33 6 67 03 77 87
</div>

</body>
</html>
```

## Variables a remplacer

| Variable | Description |
|---|---|
| `[NUMERO_BDC]` | Ex: BDC-2026-GP-001 |
| `[DATE_EMISSION]` | Date du jour, format JJ mois AAAA |
| `[NOM_CLIENT]` | Raison sociale complete |
| `[ADRESSE_LIGNE_1]` | Rue |
| `[CODE_POSTAL]` `[VILLE]` | Code postal et ville |
| `[SIREN]` `[SIRET]` | Numeros d'identification (ou retirer les lignes si inconnus) |
| `[DESCRIPTION_OBJET]` | Phrase descriptive de la mission |
| `[DESIGNATION_LIGNE]` | Nom de la prestation (gras) |
| `[DETAILS_LIGNE]` | Sous-details (lieu, dates, type) |
| `[QUANTITE]` | Nombre de jours/unites |
| `[PRIX_UNITAIRE]` | Prix par unite ou "Forfait" |
| `[TOTAL_LIGNE]` | Total de la ligne |
| `[TOTAL_HT]` | Total general HT |
| `[LIVRABLES]` | Liste des livrables inclus |
| `[NOM_ENTITE_CLIENT]` | Nom pour la zone signature |

## Regles

1. **TVA** : AI Makers est en franchise de base (Article 293 B). Toujours afficher "TVA non applicable". NE JAMAIS ajouter de TVA.
2. **IBAN/BIC** : toujours les memes, ne jamais modifier.
3. **Adresse AI Makers** : 60 rue Francois 1er, 75008 Paris. Ne jamais modifier.
4. **Format prix** : utiliser le format francais avec espace insecable et virgule. Ex: `2 000,00 &euro;`
5. **Fichier de sortie** : generer le HTML puis convertir en PDF via Chrome headless. Le PDF est le livrable final.
6. **Plusieurs lignes** : si la prestation a plusieurs lignes, dupliquer le `<tr>` dans le tableau.
7. **SIREN/SIRET inconnu** : retirer les lignes correspondantes du bloc client plutot que mettre "[inconnu]".
