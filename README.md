<div align="center">

<!-- Animated Main Title Banner -->
<a href="https://github.com/mohamedsallam4/Uni_Guide">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=800&size=38&duration=2500&pause=2000&color=38BDF8&center=true&vCenter=true&width=860&height=65&lines=UNI+GUIDE+(GAM3TY);SMART+UNIVERSITY+DISCOVERY+%26+FAHIM+AI" alt="UNI Guide System" />
</a>

<!-- Animated Subtitle Typing SVG -->
<a href="https://github.com/mohamedsallam4/Uni_Guide">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=19&duration=3200&pause=1000&color=10B981&center=true&vCenter=true&multiline=true&repeat=true&width=860&height=70&lines=Fahim+AI+Assistant+%E2%80%A2+Trending+Universities+%E2%80%A2+Colleges+%26+Alumni;Flutter+%E2%80%A2+BLoC%2FCubit+%E2%80%A2+Dio+REST+API+%E2%80%A2+Feature-First+Architecture" alt="Typing SVG" />
</a>

<br/>

<!-- Language Switcher Buttons (Default: English | Toggle: Arabic) -->
<p align="center">
  <a href="#-english-documentation">
    <img src="https://img.shields.io/badge/🌐_Language-English_(Default)-0F172A?style=for-the-badge" alt="English" />
  </a>
  &nbsp;&nbsp;
  <a href="#-النسخة-العربية-arabic-version">
    <img src="https://img.shields.io/badge/🌐_اللغة-التبديل_إلى_العربية_(Arabic)-0284C7?style=for-the-badge" alt="Arabic" />
  </a>
</p>

<!-- Tech & Platform Badges -->
<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/State-BLoC%20%2F%20Cubit-7C3AED?style=for-the-badge&logo=dart&logoColor=white" alt="Cubit" />
  <img src="https://img.shields.io/badge/Networking-Dio%20%26%20Interceptors-059669?style=for-the-badge&logo=fastapi&logoColor=white" alt="Dio" />
  <img src="https://img.shields.io/badge/AI-Fahim%20Chat%20Assistant-F59E0B?style=for-the-badge&logo=openai&logoColor=white" alt="Fahim AI" />
  <img src="https://img.shields.io/badge/Architecture-Feature--First%20%2B%20DI-DC2626?style=for-the-badge&logo=diagramsdotnet&logoColor=white" alt="Architecture" />
</p>

<p align="center">
  <b>A smart university selection and student guidance mobile application engineered with Flutter, Cubit (BLoC), and Dio—featuring the "Fahim" AI Advisor, personalized interest onboarding, trending university feeds, college & alumni explorers, and full OTP-secured authentication.</b>
</p>

[Key Features](#-key-features) • [System Architecture](#-system-architecture) • [Project Architecture](#-project-architecture) • [Quick Start](#-installation--quick-start)

</div>

---

<div id="-english-documentation">

## 🎬 Live Interface Preview

<div align="center">
  <img src="https://placehold.co/1000x480/0F172A/38BDF8.png?text=UNI+GUIDE+(GAM3TY)+%7C+Smart+University+Discovery+%26+Fahim+AI+Advisor" alt="UNI Guide Preview" width="92%" />
  <br/>
  <sub><i>Cross-platform student guidance hub featuring Fahim AI Advisor, Trending Universities, Multi-Tab College & Alumni Explorer, and Custom OTP Authentication.</i></sub>
</div>

---

## 🚀 Key Features

| Module | Capabilities & Technical Highlights |
| :--- | :--- |
| **🤖 Fahim AI Assistant (`features/ai_chat`)** | Dedicated conversational AI advisor with a welcoming onboarding screen (`fahim_welcome_view`), real-time Q&A chat (`chat_view`), persistent conversation history (`chat_history_view`), and quick-access floating trigger (`ask_fahim_button`). |
| **🏛️ University & College Explorer (`features/university_details`)** | Multi-tab university profile featuring **Overview**, **Colleges Catalog**, **Alumni & Graduates Insights**, **University Life**, and fact cards powered by dedicated Cubits (`colleges_cubit`, `graduates_cubit`, `university_life_cubit`). |
| **🔥 Dynamic Home & Media Feed (`features/home`)** | Displays trending universities (`university_trendy_cubit`), campus video previews (`video_cubit`), personalized user greetings, and quick-access browsing cards. |
| **🔍 Smart Search & Filtering (`core/widgets/search`, `features/result_ofunvsearch`)** | Custom search delegate and result filtering engine with live result counts, empty/loading states, and one-tap favorite toggling. |
| **❤️ Favorites & Notifications (`features/favorit`, `features/notification`)** | Searchable, filterable saved universities list (`fav_cubit`) paired with a real-time notifications center (`notification_cubit`). |
| **🎯 Personalized Onboarding (`features/onboarding`, `features/setup_profile`)** | Multi-screen splash & onboarding flow followed by interest-chip & academic profile setup (`setupPprofile_view`) to tailor recommendations. |
| **🔐 Full Auth & OTP Security (`features/Auth`, `features/password`)** | End-to-end authentication supporting Login, Registration with Terms, **Email-Masked OTP Verification** with a custom numeric keyboard, Forgot Password, Reset Password, and Profile/Password editing (`PersonalDataView`). |

---

## 🏗️ System Architecture

UNI Guide follows a **Feature-First Layered Architecture** combined with **BLoC/Cubit**, **Repository Pattern**, and **Service Locator Dependency Injection (`service_locator.dart`)** for clean separation of concerns, scalability, and testability:

```mermaid
flowchart TB
    subgraph Presentation["🎨 Presentation Layer (Views & Widgets)"]
        UI[Screens, Tabs & Reusable Widgets]
        CUBIT[BLoC / Cubit State Managers]
        UI <--> CUBIT
    end

    subgraph Data["📦 Data Layer (Repositories & Models)"]
        REPO[Feature Repositories<br/>Auth, Home, AI Chat, Universities, Search, Fav]
        MODEL[Typed Data Models]
        REPO --- MODEL
    end

    subgraph Core["⚙️ Core Infrastructure"]
        DI[Service Locator DI]
        DIO[DioConsumer & API Interceptors]
        CACHE[CacheHelper Local Storage]
        ERR[Unified ErrorModel & Exceptions]
    end

    CUBIT --> REPO
    REPO --> DIO
    REPO --> CACHE
    DIO --> ERR
    DI -.-> CUBIT
    DI -.-> REPO
    DI -.-> DIO

    style Presentation fill:#0F172A,stroke:#38BDF8,color:#fff
    style Data fill:#1E293B,stroke:#10B981,color:#fff
    style Core fill:#1E3A8A,stroke:#F59E0B,color:#fff
