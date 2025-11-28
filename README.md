# OMPAY Flutter

Une application mobile Flutter simulant les fonctionnalités d'Orange Money pour les transferts d'argent, paiements et gestion de compte.

## 📋 Table des Matières

- [Aperçu](#aperçu)
- [Fonctionnalités](#fonctionnalités)
- [Architecture](#architecture)
- [Installation](#installation)
- [Configuration](#configuration)
- [Utilisation](#utilisation)
- [API](#api)
- [Modèles de Données](#modèles-de-données)
- [Écrans](#écrans)
- [Services](#services)
- [Validation](#validation)
- [Cache Local](#cache-local)
- [Tests](#tests)
- [Déploiement](#déploiement)

## 🎯 Aperçu

OMPAY Flutter est une application mobile développée avec Flutter qui reproduit les principales fonctionnalités d'Orange Money :

- Authentification par numéro de téléphone et OTP
- Consultation du solde
- Transferts d'argent
- Paiements marchands
- Historique des transactions
- Gestion de profil

## ✨ Fonctionnalités

### Authentification
- Connexion par numéro de téléphone sénégalais
- Validation OTP
- Persistance de session
- Déconnexion sécurisée

### Gestion de Compte
- Consultation du solde en temps réel
- Historique des transactions
- Masquage/affichage du solde

### Transactions
- Transferts vers numéros de téléphone
- Transferts vers ID de compte
- Paiements marchands
- Validation des montants

### Interface Utilisateur
- Design moderne et intuitif
- Mode sombre/clair
- Navigation fluide
- Responsive design

## 🏗️ Architecture

### Structure du Projet
```
lib/
├── core/                 # Services core (API, injection, thème)
├── models/              # Modèles de données
│   ├── api/            # Modèles API
│   └── *.dart          # Modèles métier
├── screens/            # Écrans de l'application
├── services/           # Services métier
├── views/              # Vues spécialisées
└── widgets/            # Composants réutilisables
```

### Pattern Architecturaux
- **MVVM** : Séparation claire entre logique métier et UI
- **Repository Pattern** : Abstraction des sources de données
- **Dependency Injection** : Gestion des dépendances avec GetIt
- **Provider Pattern** : Gestion d'état pour le thème

## 🚀 Installation

### Prérequis
- Flutter SDK (version 3.0+)
- Dart SDK (version 2.19+)
- Android Studio ou VS Code
- JDK 11+ (pour Android)
- Device ou émulateur Android/iOS

### Installation des Dépendances
```bash
# Clone du repository
git clone <repository-url>
cd ompay_flutter

# Installation des dépendances
flutter pub get

# Vérification de l'environnement
flutter doctor
```

## ⚙️ Configuration

### Variables d'Environnement
Créer un fichier `.env` à la racine :
```env
# Configuration de l'API OMPAY
API_BASE_URL=https://ompay-wex1.onrender.com
```

### Configuration Android
- Mettre à jour `android/app/build.gradle` si nécessaire
- Configurer les permissions dans `android/app/src/main/AndroidManifest.xml`

## 📱 Utilisation

### Lancement en Mode Développement
```bash
# Web
flutter run -d chrome

# Android
flutter run -d <device-id>

# iOS (nécessite Mac)
flutter run -d <device-id>
```

### Construction pour Production
```bash
# APK Android
flutter build apk --release

# Bundle Android
flutter build appbundle --release

# iOS (nécessite Mac)
flutter build ios --release
```

## 🔗 API

### Endpoints Utilisés
- `POST /api/auth/send-otp` : Envoi d'OTP
- `POST /api/auth/verify-otp` : Vérification d'OTP
- `POST /api/auth/logout` : Déconnexion
- `GET /api/compte/dashboard` : Données du tableau de bord
- `GET /api/compte/solde` : Solde du compte
- `GET /api/compte/transactions` : Liste des transactions
- `POST /api/compte/transfert` : Transfert d'argent
- `POST /api/compte/paiement` : Paiement marchand

### Format des Requêtes
```json
// Envoi OTP
{
  "phone": "221771234567"
}

// Vérification OTP
{
  "otp": "123456"
}

// Transfert
{
  "montant": 5000,
  "to_phone": "221781234567"
}
```

## 📊 Modèles de Données

### Modèles Principaux
- **User** : Informations utilisateur
- **Compte** : Données du compte bancaire
- **Transaction** : Détails des transactions
- **QrCode** : Code QR pour paiements

### Modèles API
- **SendOtpRequest/Response** : Authentification
- **TransferResponse** : Résultat des transferts
- **TransactionListResponse** : Liste paginée des transactions

## 📱 Écrans

### Écrans Principaux
1. **SplashScreen** : Écran de démarrage
2. **LoginScreen** : Connexion par téléphone
3. **PinScreen** : Saisie du code PIN
4. **DashboardScreen** : Tableau de bord principal
5. **TransferScreen** : Transferts d'argent
6. **PaymentScreen** : Paiements marchands
7. **TransactionsScreen** : Historique détaillé
8. **ProfileScreen** : Gestion du profil

### Navigation
- Navigation basée sur les routes nommées
- Drawer menu pour la navigation secondaire
- Transitions fluides entre écrans

## 🔧 Services

### AuthService
- Gestion de l'authentification
- Stockage sécurisé du token
- Vérification de l'état de connexion

### CompteService
- Opérations sur le compte
- Gestion des transactions
- Cache local des données

### ApiService
- Client HTTP Dio configuré
- Gestion des intercepteurs
- Gestion des erreurs réseau

## ✅ Validation

### Validation des Téléphones
- Format sénégalais (9 chiffres)
- Préfixes valides : 77, 78, 70, 76, 75
- Validation côté client avant envoi

### Validation des Montants
- Montant positif
- Vérification des décimales
- Contrôle des limites (si applicable)

## 💾 Cache Local

### Données Mises en Cache
- **Transactions** : Historique complet
- **Solde** : Dernière valeur connue
- **Token d'authentification** : Session persistante

### Gestion du Cache
- Sauvegarde automatique après récupération API
- Chargement en cas d'erreur réseau
- Effacement à la déconnexion

## 🧪 Tests

### Tests Unitaires
```bash
flutter test
```

### Tests d'Intégration
```bash
flutter test integration_test/
```

### Tests sur Device
```bash
flutter drive --target=test_driver/app.dart
```

## 🚀 Déploiement

### Android
1. Générer le keystore :
   ```bash
   keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key
   ```

2. Configurer `android/key.properties`

3. Build release :
   ```bash
   flutter build appbundle --release
   ```

4. Upload sur Google Play Console

### iOS
1. Configurer les certificats Apple
2. Build avec Xcode :
   ```bash
   flutter build ios --release
   ```
3. Archive et upload via Xcode

## 🔒 Sécurité

### Mesures Implémentées
- Stockage sécurisé du token
- Validation côté client
- Nettoyage des données sensibles à la déconnexion
- Communications HTTPS

### Bonnes Pratiques
- Ne pas logger les tokens
- Validation des entrées utilisateur
- Gestion sécurisée des erreurs

## 🐛 Dépannage

### Erreurs Courantes
- **Erreur 422** : Données invalides (téléphone/montant)
- **Erreur réseau** : Vérifier la connexion internet
- **Cache corrompu** : Effacer les données locales

### Logs de Debug
```bash
flutter logs
```

## 📈 Performance

### Optimisations
- Cache local des données
- Lazy loading des listes
- Images optimisées
- Build en mode release

### Métriques
- Taille de l'APK : ~15MB
- Temps de démarrage : <2s
- Utilisation mémoire : Optimisée

## 🤝 Contribution

1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 Licence

Ce projet est sous licence MIT - voir le fichier [LICENSE](LICENSE) pour plus de détails.

## 📞 Support

Pour toute question ou problème :
- Créer une issue sur GitHub
- Contacter l'équipe de développement

---

**Développé avec ❤️ par l'équipe OMPAY**
# OMPAY_FLUTTER
