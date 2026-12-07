# Rapport technique — Wesynd

## 1. Objet de l’application

Wesynd est une application mobile Android réalisée avec Flutter et Dart. Cette
version de démonstration est destinée au syndic : suivi des appartements,
consultation des dépenses, confirmation des paiements et préparation d’un reçu
WhatsApp. Le propriétaire n’a pas besoin d’installer l’application.

Le code applicatif se trouve principalement dans
[`lib/main.dart`](lib/main.dart). Les tests de parcours sont dans
[`test/widget_test.dart`](test/widget_test.dart), et les dépendances ainsi que
la version Flutter/Dart figurent dans [`pubspec.yaml`](pubspec.yaml).

## 2. Parcours du code, étape par étape

### Étape 1 — Démarrage

La fonction `main()` de `lib/main.dart` est le point d’entrée.
Elle démarre l’application Flutter en affichant `WesyndApp`.

### Étape 2 — Configuration de l’application

`WesyndApp` configure le nom, le thème visuel, les couleurs,
les cartes et les champs de saisie. Sa page d’accueil est `SyndicHomePage`.

### Étape 3 — Modèles et statuts

Trois modèles décrivent les données de démonstration :

- `_Resident` : numéro de lot, nom, téléphone WhatsApp et statut.
- `_Expense` : libellé, catégorie, montant et date d’une dépense.
- `_Payment` : lot concerné, montant, date et état du paiement.

Les statuts de paiement sont `none` et `confirmed`, correspondant à « non
réglé » et « confirmé par le syndic ». Les coordonnées du résident servent à
préparer le lien WhatsApp.

### Étape 4 — État et données initiales

`_SyndicHomePageState` contient l’état de l’écran
et des listes de démonstration :

- neuf appartements d’exemple et leurs occupants ;
- quatre dépenses récurrentes ;
- cinq paiements confirmés d’exemple.

Les montants et occupants préchargés sont des exemples, pas les données d’une
résidence réelle.

Des getters calculent le mois affiché, le nombre de lots à jour, les dépenses
totales et le montant des paiements confirmés.

### Étape 5 — Navigation du syndic

La méthode `build()` de `_SyndicHomePageState` construit l’interface :

- la barre de navigation donne accès à l’accueil, aux résidents, aux charges et
  au suivi des paiements ;
- le bouton « Nouvelle action » ouvre les actions du syndic.

### Étape 6 — Écrans du syndic

Les méthodes suivantes créent les pages de l’application :

- `_dashboard()` : résumé de la résidence, encaissements, paiements récents et
  aperçu des dépenses ;
- `_residentPage()` : liste filtrable des résidents et accès à la saisie d’un
  paiement ;
- `_expensePage()` : total et détail des charges ;
- `_historyPage()` : suivi des paiements de la résidence ;

Les composants d’interface communs construisent les cartes, indicateurs,
lignes de dépenses, paiements, avatars et messages d’information.

### Étape 7 — Enregistrement d’une dépense

Depuis « Nouvelle action », `_showQuickActions()` propose d’ajouter une dépense
ou d’enregistrer un paiement.

`_showExpenseDialog()` demande un libellé et un montant. Il vérifie que le
libellé n’est pas vide et que le montant est supérieur à zéro. La dépense est
ensuite ajoutée à la liste en mémoire et l’écran est rafraîchi.

### Étape 8 — Confirmation d’un paiement par le syndic

`_showResidentPicker()` permet de sélectionner un lot.
`_showPaymentDialog()` demande le montant et refuse une valeur invalide. Après
validation par le syndic, le paiement est enregistré comme confirmé et le
statut du résident est mis à jour.

### Étape 9 — Préparation du reçu WhatsApp

`_showWhatsAppReceipt()` affiche le texte du reçu et le destinataire.
`_receiptMessage()` compose le récapitulatif du paiement.
`_moroccanWhatsAppPhone()` convertit un numéro marocain local commençant par
`0` au format international accepté par WhatsApp.
`_launchWhatsAppReceipt()` ouvre ensuite le lien WhatsApp prérempli avec
`url_launcher`. Le syndic doit vérifier le message puis appuyer sur « Envoyer ».
L’application ne peut pas confirmer que le message a effectivement été envoyé.

### Étape 10 — Présentation et formatage

Les widgets `_StatusChip` et `_EmptyState`
réutilisent l’affichage des statuts et des listes vides. Les fonctions
`_statusDetails()`, `_expenseIcon()`, `_money()`, `_frenchMonth()` et
`_formatDate()` centralisent l’affichage des statuts, icônes, montants en
dirhams et dates.

### Étape 11 — Tests

[`test/widget_test.dart`](test/widget_test.dart) vérifie deux parcours :

1. l’affichage du tableau de bord du syndic ;
2. la confirmation d’un paiement par le syndic et la préparation du reçu
   WhatsApp, y compris le montant affiché et l’avertissement d’envoi manuel.

Commandes de vérification :

```powershell
flutter analyze
flutter test
```

Les deux contrôles ont réussi lors de la génération de ce rapport.

### Étape 12 — Génération de l’APK

La commande de compilation de la version Android est :

```powershell
flutter build apk --release
```

Le fichier généré se trouve dans
`build/app/outputs/flutter-apk/app-release.apk`.

## 3. Ce que la version actuelle ne fait pas encore

Cette version est un prototype local :

- les données sont conservées en mémoire et sont perdues lorsque l’application
  est arrêtée ;
- les données affichées sont fictives et préchargées dans le code ;
- l’ouverture de WhatsApp ne prouve pas l’envoi du reçu ;
- aucun message WhatsApp n’est envoyé automatiquement ;
- l’automatisation nécessiterait l’API officielle WhatsApp Business et un
  backend ; les coûts et règles du fournisseur s’appliquent ;
- aucune base de données, sauvegarde, pièce justificative ou synchronisation
  entre téléphones n’est configurée.

## 4. Étapes nécessaires pour une vraie mise en service

1. Confirmer les règles de gestion : lots, périodes, montants et rôles.
2. Choisir et configurer le backend et la base de données.
3. Créer une authentification et contrôler les droits de chaque rôle et de
   chaque lot.
4. Remplacer les exemples locaux par des données persistées et synchronisées.
5. Si un envoi automatique est requis, connecter l’API WhatsApp Business via
   un backend et vérifier les modèles et règles applicables.
6. Protéger les données personnelles et tester les parcours sur appareils
   Android réels.
7. Préparer une version de production signée et la procédure de distribution.

