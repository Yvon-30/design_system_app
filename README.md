# 🎨 Design System Mobile — Formulaires & Widgets Réutilisables

## 🎯 Objectif
Réalisation d'une application mobile démontrant la création d'un Design System sous Flutter : composants réutilisables, gestion de formulaires et navigation entre écrans.

## 📂 Structure du projet

```
lib/
├── widgets/           # 🧩 Composants réutilisables du Design System
│   ├── champ_texte_personnalise.dart
│   └── bouton_principal.dart
├── views/             # 🖼️ Écrans de l'application
│   └── formulaire_page.dart
└── main.dart
```

## 🧩 Composants du Design System

### ChampTextePersonnalise
Champ de saisie réutilisable avec style uniforme, gestion du label et de la validation.

### BoutonPrincipal
Bouton d'action principal réutilisable, avec largeur pleine et style cohérent.

## ✅ Fonctionnalités implémentées
- ✅ Formulaire complet avec `GlobalKey<FormState>` et validation
- ✅ Récupération des valeurs avec `TextEditingController`
- ✅ Widgets personnalisés et réutilisables
- ✅ Gestion des états et messages de confirmation
- ✅ Libération correcte des contrôleurs avec `dispose()`

## 🛠️ Technologies utilisées
- Flutter
- Dart
- Git / GitHub

## ▶️ Lancer le projet

```
flutter pub get
flutter run
```
