<div align="center">

<!-- Animated Main Title Banner -->
<a href="https://github.com/mohamedsallam4/Uni_Guide">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=800&size=38&duration=2500&pause=2000&color=38BDF8&center=true&vCenter=true&width=860&height=65&lines=UNI+GUIDE+(GAM3TY);SMART+UNIVERSITY+MATCHING+SYSTEM" alt="UNI Guide System" />
</a>

<!-- Animated Subtitle Typing SVG -->
<a href="https://github.com/mohamedsallam4/Uni_Guide">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=19&duration=3200&pause=1000&color=10B981&center=true&vCenter=true&multiline=true&repeat=true&width=860&height=70&lines=AI+University+Matchmaking+%E2%80%A2+Smart+Housing+%E2%80%A2+Campus+Transit;Flutter+Mobile+%26+Web+%E2%80%A2+Firebase+%E2%80%A2+BLoC+%E2%80%A2+Stripe+Payments" alt="Typing SVG" />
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
  <img src="https://img.shields.io/badge/Dart-3.2%2B-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-059669?style=for-the-badge&logo=android&logoColor=white" alt="Platform" />
  <img src="https://img.shields.io/badge/AI-Recommendation%20%26%20NLP-7C3AED?style=for-the-badge&logo=openai&logoColor=white" alt="AI Engine" />
  <img src="https://img.shields.io/badge/Backend-Firebase%20%26%20BLoC-F59E0B?style=for-the-badge&logo=firebase&logoColor=white" alt="Firebase" />
  <img src="https://img.shields.io/badge/Payments-Stripe%20API-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Stripe" />
</p>

<p align="center">
  <b>An AI-powered university selection and student support ecosystem helping high-school graduates discover their best-fit faculties, student housing, and campus transportation based on academic performance, skills, and budget.</b>
</p>

[Key Features](#-key-features) • [System Workflow](#-end-to-end-student-journey) • [AI Matching Engine](#-ai-recommendation--scoring-engine) • [Architecture](#-project-architecture) • [Quick Start](#-installation--quick-start)

</div>

---

<div id="-english-documentation">

## 🎬 Live Interface Preview

<div align="center">
  <img src="https://placehold.co/1000x480/0F172A/38BDF8.png?text=UNI+GUIDE+(GAM3TY)+%7C+AI+University+Matching+%26+Student+Support+Platform" alt="UNI Guide Preview" width="92%" />
  <br/>
  <sub><i>Cross-platform guidance hub featuring AI-driven university matchmaking, interactive budget & location filters, student housing discovery, and campus transit routes.</i></sub>
</div>

---

## 🚀 Key Features

| Module | Capabilities & Technical Highlights |
| :--- | :--- |
| **🤖 AI University Matchmaking Engine** | Intelligent recommendation system evaluating student academic scores (GPA / High-School %), personal skills, preferred majors, geographic location, and financial budget to rank best-fit public, private, and national universities. |
| **🏛️ Comprehensive University & Faculty Explorer** | Searchable, filterable directory of universities and faculties displaying admission thresholds, annual tuition fees, accreditation details, study tracks, and campus facilities. |
| **🏠 Smart Student Accommodation Finder** | Recommends verified nearby student housing and dormitories filtered by distance from campus, monthly rent budget, room type, and essential amenities. |
| **🚌 Campus Transportation Guidance** | Provides structured transit guidance, shuttle routes, nearby public transport hubs, and estimated commute times between student housing and university campuses. |
| **💬 Interactive AI Career & Academic Advisor** | NLP-powered guidance assistant answering student queries regarding career paths, faculty comparisons, admission requirements, and skill alignment. |
| **💳 Integrated Payments & Premium Services** | Secure **Stripe** payment integration supporting application consultation bookings, housing reservation deposits, and premium guidance services. |
| **🌐 Cross-Platform Mobile & Web Access** | Unified **Flutter** mobile application paired with a responsive **Web** portal backed by **Firebase** real-time synchronization and **BLoC** state management. |

---

## 🔄 End-to-End Student Journey

```mermaid
flowchart LR
    A[🎓 Student Profile<br/>Scores, Skills & Budget] --> B{🤖 AI Recommendation<br/>& NLP Engine}
    B --> C[🏛️ Best-Fit Universities<br/>& Faculty Ranking]
    C --> D[🏠 Smart Housing<br/>Matching & Proximity]
    C --> E[🚌 Campus Transit<br/>Routes & Commute]
    D --> F[💳 Stripe Booking &<br/>Application Support]
    E --> F

    style A fill:#1E3A8A,stroke:#60A5FA,color:#fff
    style B fill:#7C3AED,stroke:#C084FC,color:#fff
    style C fill:#059669,stroke:#34D399,color:#fff
    style D fill:#B45309,stroke:#F59E0B,color:#fff
    style E fill:#0D9488,stroke:#5EEAD4,color:#fff
    style F fill:#0F172A,stroke:#38BDF8,color:#fff
