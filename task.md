# Tasks - AksharaMitra Redesign & Gamification

- [x] **Phase 1: Backend Rules Update**
  - [x] Modify [firestore.rules](file:///d:/Project/AaksharSaathi/backend/firestore.rules) to remove Parent/Educator roles and clean up constraints
  - [x] Modify [storage.rules](file:///d:/Project/AaksharSaathi/backend/storage.rules) to reflect direct student storage and cleanup roles

- [x] **Phase 2: Next.js Website Revamp**
  - [x] Update [globals.css](file:///d:/Project/AaksharSaathi/website/src/styles/globals.css) with new Duolingo/Pokémon/Apple colors, glassmorphism tokens, and 3D buttons
  - [x] Redesign [login/page.tsx](file:///d:/Project/AaksharSaathi/website/src/app/login/page.tsx) with Student & Teacher roles only
  - [x] Redesign [register/page.tsx](file:///d:/Project/AaksharSaathi/website/src/app/register/page.tsx) with Student/Teacher fields and AI Teacher Allocation system
  - [x] Implement new [forgot-password/page.tsx](file:///d:/Project/AaksharSaathi/website/src/app/forgot-password/page.tsx) with OTP and Email verification flows
  - [x] Delete Parent and Educator dashboard directories
  - [x] Implement new [dashboard/student/page.tsx](file:///d:/Project/AaksharSaathi/website/src/app/dashboard/student/page.tsx) with gamified levels, Duolingo Map, Leaderboard, Quests, and Phonics Game
  - [x] Redesign [dashboard/teacher/page.tsx](file:///d:/Project/AaksharSaathi/website/src/app/dashboard/teacher/page.tsx) to display student analytics directly

- [x] **Phase 3: Flutter Mobile App Revamp**
  - [x] Update [app_colors.dart](file:///d:/Project/AaksharSaathi/app/lib/core/theme/app_colors.dart) and [app_theme.dart](file:///d:/Project/AaksharSaathi/app/lib/core/theme/app_theme.dart) colors
  - [x] Redesign [login_screen.dart](file:///d:/Project/AaksharSaathi/app/lib/features/auth/login_screen.dart) for Student/Teacher login
  - [x] Redesign [register_screen.dart](file:///d:/Project/AaksharSaathi/app/lib/features/auth/register_screen.dart) with student registration and AI Teacher Allocation system
  - [x] Implement new [forgot_password_screen.dart](file:///d:/Project/AaksharSaathi/app/lib/features/auth/forgot_password_screen.dart) with OTP keypad
  - [x] Update [app_router.dart](file:///d:/Project/AaksharSaathi/app/lib/routes/app_router.dart) routing mappings
  - [x] Redesign [home_screen.dart](file:///d:/Project/AaksharSaathi/app/lib/features/home/home_screen.dart) with gamified metrics, XP, Coins, and interactive card game
  - [x] Redesign [quests_screen.dart](file:///d:/Project/AaksharSaathi/app/lib/features/quests/quests_screen.dart) quest map nodes
  - [x] Redesign [rewards_screen.dart](file:///d:/Project/AaksharSaathi/app/lib/features/rewards/rewards_screen.dart) with badges and simulated avatar shop
