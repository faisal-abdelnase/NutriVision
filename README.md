&#x20;\<div align="center">

# 🥗 NutriVision

### AI-Driven Dietary Health Assistant

**An intelligent nutrition companion powered by AI to help users make healthier food choices, track their meals, and achieve their dietary goals.**




\


\</div>

---

## 📑 Table of Contents

- [Overview](#-overview)
- [Problem Statement](#-problem-statement)
- [Key Features](#-key-features)
- [Screenshots](#-screenshots)
- [Technology Stack](#-technology-stack)
- [Architecture](#-architecture)
- [Project Structure](#-project-structure)
- [Installation](#-installation)
- [Team Members](#-team-members)

---

## 📌 Overview

**NutriVision** is an AI-powered dietary health assistant built with Flutter. It helps users understand their eating habits, monitor daily nutrition, and make more informed food choices.

The application combines meal tracking, AI-powered food analysis, personalized nutrition guidance, and recipe generation in one experience.

NutriVision is designed with a cross-platform approach, supporting Android and Web, with Arabic and English localization and both light and dark themes.



## 🎯 Problem Statement

Maintaining a healthy diet and tracking daily nutrition can be challenging. Many people struggle to understand the nutritional value of their meals, monitor their daily dietary goals, and discover healthier alternatives to their favorite foods.

**NutriVision aims to solve these challenges** by providing an accessible AI-powered application that simplifies nutrition tracking, delivers personalized dietary insights, and helps users make healthier everyday food decisions.

## ✨ Key Features

| Feature                             | Description                                                                                 |
| ----------------------------------- | ------------------------------------------------------------------------------------------- |
| 📊 Personalized Nutrition Dashboard | View daily nutrition summaries, calorie intake, and meal activity.                          |
| 🍽️ Meal Tracking                   | Record meals and monitor daily food consumption.                                            |
| 🤖 AI Meal Analysis                 | Analyze meals using descriptions or supported image input and receive nutritional insights. |
| 💬 AI Nutrition Coach               | Get personalized nutrition guidance through AI-powered conversations.                       |
| 🥗 AI Recipe Generator              | Generate recipes based on dietary preferences and restrictions.                             |
| 🔄 Healthier Food Alternatives      | Discover healthier alternatives to favorite snacks and meals.                               |
| 📈 Nutrition Progress               | Monitor nutritional trends and progress over time.                                          |
| 🛒 Smart Grocery List               | Organize ingredients and manage grocery items.                                              |
| 🌍 Localization                     | Support for Arabic and English languages.                                                   |
| 🌙 Theme Modes                      | Light and dark theme support.                                                               |
| 📱 Cross-Platform                   | Responsive application targeting Android and Web.                                           |

## 🖼️ Screenshots

The following screenshots demonstrate the application's main interfaces and features.

### Authentication

/<p align="center">   /<img src="assets/screenshots/Auth.jpg" width="45%" alt="Auth"/> /</p>

### Dashboard & Nutrition Tracking

/<p align="center">   /<img src="assets/screenshots/dashobard.png" width="45%" alt="NutriVision Dashboard"/>   /<img src="assets/screenshots/meal traking.jpg" width="45%" alt="Meal Tracking"/> /</p>

### AI-Powered Features

/<p align="center">   /<img src="assets/screenshots/ai coach.png" width="45%" alt="AI Nutrition Coach"/> /</p>

### Recipes & Progress

/<p align="center">   /<img src="assets/screenshots/create recipe.png" width="45%" alt="AI Recipe Generator"/>   /<img src="assets/screenshots/progrees.png" width="45%" alt="Nutrition Progress"/> /</p>



## 🧰 Technology Stack

| Category                 | Technology         |
| ------------------------ | ------------------ |
| UI Framework             | Flutter            |
| Programming Language     | Dart               |
| State Management         | Bloc / Cubit       |
| Architecture             | Clean Architecture |
| Dependency Injection     | GetIt              |
| Backend Services         | Firebase           |
| Cloud Database           | Cloud Firestore    |
| AI Integration           | Firebase AI Logic  |
| Local Database & Caching | Hive CE            |
| Local Preferences        | SharedPreferences  |
| Networking               | Dio                |
| Localization             | Arabic & English   |

## 🏗️ Architecture

NutriVision follows **Clean Architecture** principles to separate presentation, business logic, and data access.

### Architecture Layers

```text
┌──────────────────────────────────┐
│        Presentation Layer        │
│                                  │
│     Screens & Widgets            │
│     Bloc / Cubit                 │
│     UI States                    │
└────────────────┬─────────────────┘
                 │
                 ▼
┌──────────────────────────────────┐
│           Domain Layer           │
│                                  │
│     Entities                     │
│     Use Cases                    │
│     Repository Contracts         │
└────────────────┬─────────────────┘
                 │
                 ▼
┌──────────────────────────────────┐
│            Data Layer            │
│                                  │
│     Models & Mappers             │
│     Repository Implementations   │
│     Remote Data Sources          │
│     Local Data Sources           │
└──────────────────────────────────┘
```

### Architecture Principles

- Separation of concerns.
- Feature-based project organization.
- Repository Pattern.
- Dependency Injection using GetIt.
- State management using Bloc / Cubit.
- Separation between local and remote data sources.

## 📁 Project Structure

```text
lib/
│
├── core/
│   ├── di/
│   ├── localization/
│   ├── adaptive/
│   ├── responsive/
│   ├── errors/
│   ├── theme/
│   ├── routing/
│   ├── utils/
│   ├── widgets/
│   └── extensions/
│
├── features/
│   ├── authentication/
│   ├── onboarding/
│   ├── nutrition_profile/
│   ├── dashboard/
│   ├── meal_tracking/
│   ├── meal_analysis/
│   ├── ai_coach/
│   ├── recipes/
│   ├── notifications/
│   ├── progress/
│   └── profile/
│
├── app.dart
└── main.dart
```

Each feature is organized into its own layers and components according to its implementation.


## 👥 Team Members

NutriVision was developed as a graduation project by a team of five members.

| Team Member                         | Role & Responsibilities                                                    |
| ----------------------------------- | -------------------------------------------------------------------------- |
| **Faisal Abdelnaser** (Team Leader) | Project Leadership, AI Integration, Prompt Engineering, and Meal Analysis. |
| **Mohamed Essam**                   | Dashboard, Add Meal, Progress, and Meal Details.                           |
| **Mohamed Ragab**                   | Splash Screen and Authentication.                                          |
| **Nagy**                            | Onboarding and User Information.                                           |
| **Mohamed Khaled**                  | User Profile and Recipe Features.                                          |



\<div align="center">

**Made with ❤️ using Flutter**

\</div>
