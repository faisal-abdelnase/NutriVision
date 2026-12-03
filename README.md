
# 📌 Overview
NutriVision is an AI-powered dietary health assistant built with
Flutter. It helps users understand their eating habits, monitor daily
nutrition, and make more informed food choices.

The application combines meal tracking, AI-powered food analysis,
personalized nutrition guidance, and recipe generation in one
experience. It is designed with a cross-platform approach and supports
Arabic and English, as well as light and dark themes.
NutriVision is an educational wellness tool. It does not replace
professional medical advice, diagnosis, or treatment.

# 🎯 Problem Statement
Keeping track of daily nutrition can be difficult. People may not know
the nutritional value of their meals, how their food choices affect
their daily goals, or how to find healthier alternatives to foods they
enjoy.

NutriVision aims to make nutrition information easier to understand and
everyday food decisions easier to manage through an accessible mobile
and web application supported by AI features.


# ✨ Key Features
- Personalized Nutrition Dashboard --- View daily nutrition
  summaries and meal activity.
- Meal Tracking --- Record meals and follow daily food intake.
- AI Meal Analysis --- Analyze a meal from its description or
  supported image input and receive nutritional insights.
- AI Nutrition Coach --- Ask nutrition-related questions and
  receive practical, personalized guidance.
- AI Recipe Generator --- Generate recipe ideas based on user
  preferences and dietary restrictions.
- Healthier Food Alternatives --- Explore alternatives to favorite
  snacks and meals.
- Nutrition Progress --- Follow nutrition trends and progress over
  time.
- Smart Grocery List --- Organize ingredients for meal
  preparation.
- Localization --- Arabic and English language support.
- Theme Modes --- Light and dark themes.
- Responsive Experience --- Flutter application targeting Android
  and Web.

  # 🖼️ Screenshots

  # 🧰 Technology Stack

  UI Framework                        Flutter

  Programming Language                Dart

  State Management                    Bloc / Cubit

  Architecture                        Clean Architecture

  Dependency Injection                GetIt

  Backend Services                    Firebase

  Authentication / User Services      Firebase services used by the
configured features

  Cloud Database                      Cloud Firestore

  AI Integration                      Firebase AI Logic

  Local Database / Caching            Hive CE

  Local Preferences                   SharedPreferences

  # 🏗️ Architecture

  NutriVision follows Clean Architecture principles to separate
  presentation, business rules, and data access.

  Presentation Layer
  ├── Screens and Widgets
  ├── Bloc / Cubit
  └── UI State
          |
          v
Domain Layer
  ├── Entities
  ├── Use Cases
  └── Repository Contracts
          |
          v
Data Layer
  ├── Models and Mappers
  ├── Repository Implementations
  ├── Remote Data Sources
  └── Local Data Sources


  # 📁 Project Structure

  lib/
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
│
└── main.dart

# 👥 Team

Faisal Abdelnaser(Team Leader)    Project Lead, AI integration,Prompt Engineering, 
and Meal Analysis

Mohamed Essam                     Dashboard, Add Meal, Progress, and Meal Details

Mohamed Ragab                      Splash and Authentication screens

Nagy                               Onboarding and User Information

Mohamed Khaled                     Profile and Recipe features