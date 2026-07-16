# Implementation Plan - AksharaMitra Redesign & Gamification

This document details the redesign plan for the AksharaMitra web platform and Flutter mobile application to transform it into a premium, gamified, and modern learning companion inspired by **Duolingo, Pokémon, and Apple**.

---

## User Review Required

> [!IMPORTANT]
> **Key Architectural and Design Decisions:**
> 1. **Complete Role Consolidation**: Removing Parent and Educator roles. The system will support only **Student** (Child) and **Teacher** roles. Any dashboards or features referencing Parent or Institution-level Educator will be removed or consolidated.
> 2. **AI Teacher Allocation System**: New student accounts will be automatically matched to the most suitable teacher based on the student's learning profile (language preference, grade, and current progress metrics). We will implement a visual allocation process with Apple/Duolingo-style transition screens.
> 3. **Forgot Password Verification Flow**: Adding a secure 2-step verification process: First, verification via an interactive OTP (One-Time Password) entry screen, followed by Email Verification before allowing a password reset.
> 4. **New Gamified Theme**: We will adopt a custom aesthetic featuring vibrant tones (Duolingo Green, Pikachu Yellow, Pokéball Red, Apple Purple), 3D press-down buttons, floating glassmorphic panels, and smooth bouncing/floating micro-animations.

---

## Open Questions

> [!NOTE]
> 1. **AI Teacher Allocation Metrics**: The criteria for matching will match the student's preferred language (e.g., Hindi, Bengali) with the teacher's language specializations, and direct them to the teacher with the lowest current workload. Let us know if you'd like additional criteria like Age Group specializations.
> 2. **OTP Simulation**: Since production SMS/OTP endpoints require active API keys, we will implement a fully functional client-side interactive simulation for the OTP + Email verification, displaying OTP timers, resend states, and a simulated mock email inbox. Let us know if you want us to hook it up to a specific Firebase auth phone number workflow.

---

## Proposed Changes

### 1. Database & Rules (Firebase backend)

#### [MODIFY] [firestore.rules](file:///d:/Project/AaksharSaathi/backend/firestore.rules)
- Remove security rule checks checking for parent and educator claims (`hasRole('parent')`, `hasRole('educator')`).
- Replace `children` references with `students` directly linked to their users.
- Restructure `assignments` and `sessions` collections to map `studentId` directly to `teacherId` (no intermediary parent accounts).
- Clean up outdated helper functions like `isAdult()`.

#### [MODIFY] [storage.rules](file:///d:/Project/AaksharSaathi/backend/storage.rules)
- Update paths from `/recordings/{userId}` to support direct student read/write.
- Remove parent/educator check functions if any.

---

### 2. Website (Next.js Application)

#### [MODIFY] [globals.css](file:///d:/Project/AaksharSaathi/website/src/styles/globals.css)
- Revamp the design system tokens with Duolingo Green (`#58CC02`), Electric Yellow (`#FFC000`), Coral/Red (`#FF3F3F`), Sky Blue (`#00C2FF`), and Apple Purple (`#AF52DE`).
- Implement Duolingo-style 3D-ish borders and press-down buttons (`box-shadow: 0 4px 0 var(--color-shadow)`, translation on hover/active).
- Add glassmorphic containers (`backdrop-filter: blur(20px)`, translucent backgrounds, subtle inner borders).

#### [MODIFY] [login/page.tsx](file:///d:/Project/AaksharSaathi/website/src/app/login/page.tsx)
- Restructure the role selectors to only show "Student" and "Teacher". Remove "Parent" and "Educator".
- Update routing: Student routes to `/dashboard/student`, Teacher routes to `/dashboard/teacher`.

#### [MODIFY] [register/page.tsx](file:///d:/Project/AaksharSaathi/website/src/app/register/page.tsx)
- Limit roles to Student and Teacher.
- If Student is selected, show profile details: Name, Email, Password, Age, Grade, Preferred Language.
- Implement the **AI Teacher Allocation System** onboarding animation on successful registration:
  - Display a smooth, multi-step progress animation ("Analyzing learning profile...", "Searching available specialists...", "Matching with Hindi translator...") before finalizing registration.
  - Celebrate the matched teacher showing their avatar, specialized languages, rating, and button to begin.

#### [NEW] [forgot-password/page.tsx](file:///d:/Project/AaksharSaathi/website/src/app/forgot-password/page.tsx)
- Create a dedicated Forgot Password wizard page.
- **Step 1**: Enter Phone/Email and click "Send OTP".
- **Step 2 (OTP Verification)**: Render standard 6-digit OTP code text boxes with a countdown timer (e.g. 59s), back options, and resend triggers.
- **Step 3 (Email Verification)**: Send a secure link (simulated) and display a checklist checkmark screen.
- **Step 4 (Reset Password)**: Input new password with strength checking and route back to login.

#### [DELETE] Parent & Educator dashboards
- Remove the following folders completely:
  - `website/src/app/dashboard/parent/`
  - `website/src/app/dashboard/educator/`

#### [NEW] [student dashboard](file:///d:/Project/AaksharSaathi/website/src/app/dashboard/student/page.tsx)
- Create a fully gamified student dashboard with:
  - **Top Navigation Bar**: Displaying Level, XP bar, Coins count, Flame Streak count, Leaderboard ranking.
  - **Duolingo-style Map**: Circular step-by-step nodes representing different learning modules (Meet the Vowels, Matra Magic, Word Blends).
  - **Leaderboard Sidebar**: Displaying top students (with avatars, streak counts, and XP).
  - **Quests Panel**: Displaying daily quests with visual progress indicators.
  - **Interactive Learning Mini-Game**: Built-in interactive sound matching game cards that award XP and Coins upon completion.

#### [MODIFY] [dashboard/teacher/page.tsx](file:///d:/Project/AaksharSaathi/website/src/app/dashboard/teacher/page.tsx)
- Remove parent communication buttons and references.
- Display student data directly (Reading, Phonics, Writing progress metrics).
- Show currently assigned students and upcoming 1-on-1 virtual sessions.

---

### 3. Mobile App (Flutter Application)

#### [MODIFY] [app_colors.dart](file:///d:/Project/AaksharSaathi/app/lib/core/theme/app_colors.dart)
- Update color constants to align with the Duolingo Green, Pikachu Yellow, Pokéball Red, and Apple Purple palettes.
- Define gradients for the new dashboards and buttons.

#### [MODIFY] [login_screen.dart](file:///d:/Project/AaksharSaathi/app/lib/features/auth/login_screen.dart)
- Restrict selection to Student and Teacher.
- Style fields and buttons with a playful, rounded, 3D appearance.

#### [MODIFY] [register_screen.dart](file:///d:/Project/AaksharSaathi/app/lib/features/auth/register_screen.dart)
- Restrict selection to Student and Teacher.
- Add registration fields for Student profile (Age, Grade, Preferred Language).
- Build the **AI Teacher Allocation System** onboarding sequence inside the registration screen flow using interactive cards and flutter animations showing matching states.

#### [NEW] [forgot_password_screen.dart](file:///d:/Project/AaksharSaathi/app/lib/features/auth/forgot_password_screen.dart)
- Create a wizard screen matching the OTP Verification -> Email Verification sequence.
- Build a smooth keypad interface for entering the 6-digit OTP code.

#### [MODIFY] [app_router.dart](file:///d:/Project/AaksharSaathi/app/lib/routes/app_router.dart)
- Register the `/forgot-password` route.
- Ensure the student home routes directly to the revamped main pages.

#### [MODIFY] [home_screen.dart](file:///d:/Project/AaksharSaathi/app/lib/features/home/home_screen.dart)
- Refresh design: Use glassmorphism overlays and vibrant level metrics.
- Add animated floating badges for Streak, Level, and XP.
- Add an interactive card-matching Phonics Mini-Game playable inside the app to earn XP and Coins.

#### [MODIFY] [quests_screen.dart](file:///d:/Project/AaksharSaathi/app/lib/features/quests/quests_screen.dart)
- Enhance the quest path nodes to look like Pokémon route maps with green paths, locked padlocks, and glowing active nodes.

#### [MODIFY] [rewards_screen.dart](file:///d:/Project/AaksharSaathi/app/lib/features/rewards/rewards_screen.dart)
- Design interactive collectible badges (Pokémon style) that flip when tapped.
- Add a simulated Avatar Shop where coins can be spent to buy digital stickers/hats for their owl mascot.

---

## Verification Plan

### Automated Tests
- Build and compile check:
  - Run Next.js build: `npm run build` in `website` to verify typescript compiling and static build checks.
  - Run Flutter linting/compiling: `flutter analyze` or code check to confirm syntactic correctness.

### Manual Verification
1. **Auth Flows**:
   - Register as Student on Web and Mobile -> Validate input fields -> Verify AI Teacher Allocation animation -> Check assigned teacher matching rules.
   - Run Forgot Password process -> Send code -> Verify OTP entry -> Verify Email check -> Update password.
   - Log in as Student -> Observe dashboard, gamified elements, and gamified map.
   - Log in as Teacher -> Observe dashboard, view details of newly registered student.
2. **UI Polish**:
   - Verify responsiveness on mobile, tablet, and desktop views on Web.
   - Verify smooth transitions and interactive micro-animations (buttons press-down, cards float/bounce, cards flip).
