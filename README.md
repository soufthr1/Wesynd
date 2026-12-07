<<<<<<< HEAD
# Wesynd — gestion de copropriété

Application Flutter Android en français pour suivre les dépenses de résidence,
les appartements et les paiements déclarés par le syndic.

L’interface utilise un fond bleu nuit `#0A1245`, des boutons dorés et la police
Lora intégrée à l’application. La licence de la police est fournie dans
`assets/fonts/OFL.txt`.

## Fonctionnalités de démonstration

- Espace de gestion réservé au syndic ; le propriétaire n’a pas besoin
  d’installer l’application.
- Tableau de bord de résidence, résidents et paiements confirmés.
- Ajout de dépenses mensuelles et de besoins ponctuels.
- Confirmation d’un paiement par le syndic et préparation d’un reçu à envoyer
  par WhatsApp.
- Depuis l’application, le syndic peut ouvrir une conversation WhatsApp avec
  le reçu prérempli. Il doit vérifier le message puis appuyer lui-même sur
  « Envoyer ».

Les données sont actuellement des exemples conservés en mémoire pendant la
session. L’ouverture de WhatsApp ne garantit pas que le message a été envoyé :
le syndic doit le faire dans WhatsApp. L’automatisation, la sauvegarde, les
comptes, les justificatifs et la synchronisation entre téléphones nécessitent
un backend. L’envoi WhatsApp automatique nécessiterait aussi l’API officielle
WhatsApp Business.

## Vérification et lancement

```powershell
flutter test
flutter run
flutter build apk --release
```
=======
# Wesynd
application de gestion syndic
>>>>>>> 19fa124e566e8014c315f22267d1cf68727a0a5e
