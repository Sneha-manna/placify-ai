# Placify AI - Manual Testing Checklist

## Phase 1 & 2: Core Setup
- [ ] Application compiles and runs on an emulator without errors.
- [ ] Splash screen displays for 2 seconds and navigates to Onboarding.
- [ ] Onboarding swiping works and "Get Started" goes to Login.
- [ ] Firebase initialization doesn't crash the app (using fallback if `google-services.json` is missing during local UI testing).

## Phase 3: Authentication & Navigation
- [ ] Login and Signup screen UIs are responsive and inputs work.
- [ ] "Continue as Guest" successfully navigates to Home Dashboard.
- [ ] Bottom Navigation Shell correctly switches smoothly between Home, Resume, Practice, Jobs, and Profile.

## Phase 4: Main Features

### Resume Builder & PDF Generation
- [ ] Floating Action Button on "My Resumes" opens the interactive vertical Stepper builder.
- [ ] Multi-step form validates required fields (e.g., Name, Email).
- [ ] "Save & Preview" successfully pushes draft data to Riverpod.
- [ ] Resume Preview screen rapidly renders the ATS-safe PDF using the `printing` package.
- [ ] "Upload to Cloud" button in the AppBar shows a loading state and successfully calls the Firebase Storage layer.

### AI Integration
- [ ] "Improve Bullet" accepts raw text and returns a concise, action-verb-heavy result from Gemini.
- [ ] "ATS Checker" extracts missing keywords from JD and computes a realistic ATS Match Score.
- [ ] "Pitch Generator" creates distinct English and Hinglish pitches strictly formatted via JSON output protocols.
- [ ] "Copy to Clipboard" snackbars function seamlessly across all 3 AI suites.

### Practice & Job Tracker
- [ ] Interview Practice screen routes accurately to Pitch Generator.
- [ ] Job Tracker loads the 4 Kanban-style tab views (Applied, Interview, Offered, Rejected).

## Phase 5: Final Polish
- [ ] Empty states show helpful default texts when lists (like resumes/jobs) are null.
- [ ] Loading indicators appropriately block double-submissions on AI API calls.
- [ ] Dark Mode UI maintains readability via the mapped `AppColors.darkCards`.
