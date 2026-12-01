# ColoHouse: Product Backlog and Sprint Planning

Status as of 30 November 2026. The four sprints are done (124 of 129 story points, tested on the Android emulator). Left: Google Sign-In to test with a real Google account, and the Lottie animation files to add.

## 1. Product vision

ColoHouse is an Android app that helps people find housing and compatible roommates.
Hosts publish rooms, seekers search them on a list or a map and send requests, and the app ranks compatible roommates from their lifestyle preferences.
Contact details stay private until a request is accepted.

**Stack:** Flutter (Riverpod, go_router, dio, flutter_map) · Django REST Framework · PostgreSQL · JWT (SimpleJWT) · Firebase (Authentication, Cloud Firestore, Cloud Messaging).

## 2. Scrum organisation

| Item | Choice |
|---|---|
| Method | Scrum, 4 sprints of 2 weeks |
| Roles | Product Owner, Scrum Master, Development team (backend developer, frontend developer); fill in the team members' names |
| Events | Sprint planning (start of sprint), daily check-in, sprint review with a demo on the Android emulator, retrospective |
| Estimation | Story points (Fibonacci: 1, 2, 3, 5, 8) |
| Priority | MoSCoW: Must, Should, Could, Won't |
| Tools | GitHub (code + history), VS Code, Android emulator, Django admin, Firebase console |

**Definition of Done**
- The code is on the `main` branch of the GitHub repository.
- Backend: automated tests pass (`python manage.py test`) and the API guide (`backend/README.md`) is updated.
- Frontend: the feature runs on the Android emulator, forms are validated, and loading, empty and error states are handled.
- The feature is shown at the sprint review.
- No secret is committed (Firebase key, passwords).

## 3. Epics

| Epic | Description |
|---|---|
| E1 Accounts & profile | Sign up, log in, profile, picture, preferences, settings |
| E2 Firebase authentication | Email/password and Google Sign-In through FirebaseAuth |
| E3 Housing listings | Publish, edit, pause, close listings with photos |
| E4 Search & map | Filters, distance search, map, listing details |
| E5 Housing requests | Send, accept, decline, cancel; privacy until acceptance |
| E6 Roommate matching | Hard filters, 0–100 score, breakdown, explanation |
| E7 Chat | 1-to-1 real-time chat in Cloud Firestore after acceptance |
| E8 Notifications | Push notifications (FCM) and in-app history |
| E9 App experience | Theme, languages (FR/EN/AR, RTL), navigation, animations, states |
| E10 Ads | AdMob banner and interstitial (test IDs) |
| E11 Administration | Verify users, approve/hide listings, suspend users |
| E12 AI assistant (bonus) | Natural-language search, match explanation |
| E13 Quality & release | Tests, API docs, security, release APK |
| E14 Bonus | Offline mode, sandbox payment |

## 4. Product backlog

| ID | Epic | User story | Priority | SP | Sprint | Status |
|---|---|---|---|---|---|---|
| US-01 | E1 | As a visitor, I want to create an account with my email and password so that I can use the app. | Must | 3 | S1 | Done |
| US-02 | E1 | As a user, I want to log in and stay logged in (automatic token refresh) so that I do not type my password every time. | Must | 3 | S1 | Done |
| US-03 | E1 | As a user, I want to edit my profile (name, phone, bio, institution, occupation, city) so that others know who I am. | Must | 3 | S1 | Done |
| US-04 | E1 | As a user, I want to upload a profile picture so that my profile is trustworthy. | Should | 2 | S1 | Done |
| US-05 | E1 | As a user, I want to set my lifestyle and housing preferences (budget, room type, move-in date, sleep schedule, noise, cleanliness, smoking) so that I get relevant matches. | Must | 5 | S1 | Done |
| US-06 | E1 | As a user, I want to choose which notifications I receive. | Should | 1 | S1 | Done |
| US-07 | E1 | As a user, I want to delete my account and my data. | Must | 1 | S1 | Done |
| US-08 | E1 | As a user, I want clear error messages under every form field. | Must | 2 | S1 | Done |
| US-09 | E2 | As a user, I want to sign up and log in with email and password through Firebase Authentication, with email verification. | Must | 5 | S3 | Done |
| US-10 | E2 | As a user, I want to log in with my Google account. | Must | 3 | S3 | In progress (built; to test with a Google account on the device) |
| US-11 | E3 | As a host, I want to publish a listing (description, rent, deposit, room type, location on a map, availability, rules) so that people can find my room. | Must | 5 | S2 | Done |
| US-12 | E3 | As a host, I want to add and remove photos of my listing. | Must | 3 | S2 | Done |
| US-13 | E3 | As a host, I want to edit, pause, reactivate or close my listing. | Must | 3 | S2 | Done |
| US-14 | E3 | As a host, I want to see all my listings. | Should | 1 | S2 | Done |
| US-15 | E4 | As a seeker, I want to search listings with filters (text, city, room type, price, availability date, distance) so that I find a room that fits me. | Must | 5 | S2 | Done |
| US-16 | E4 | As a seeker, I want to see the listings on a map. | Must | 3 | S2 | Done |
| US-17 | E4 | As a seeker, I want to open a listing's details (photos, map, rules, host). | Must | 2 | S2 | Done |
| US-18 | E5 | As a seeker, I want to send a housing request with a message. | Must | 2 | S2 | Done |
| US-19 | E5 | As a host, I want to accept or decline a request, safely even if two actions happen at the same time. | Must | 3 | S2 | Done |
| US-20 | E5 | As a seeker, I want to see my sent requests and cancel one. | Should | 2 | S2 | Done |
| US-21 | E5 | As a user, I want the exact address and phone number to stay hidden until a request is accepted. | Must | 2 | S2 | Done |
| US-22 | E6 | As a person looking for a room, I want a ranked list of compatible roommates with a score from 0 to 100. | Must | 8 | S3 | Done |
| US-23 | E6 | As a person looking for a room, I want to see the score breakdown and a short explanation of each match. | Should | 3 | S3 | Done |
| US-24 | E7 | As a user, I want to chat in real time with the other person once a request is accepted. | Must | 8 | S3 | Done |
| US-25 | E8 | As a host, I want a push notification when I receive a request; as a seeker, when my request is accepted or declined (app in foreground or background). | Must | 5 | S3 | Done |
| US-26 | E8 | As a user, I want a tap on a notification to open the related screen. | Must | 2 | S3 | Done |
| US-27 | E8 | As a user, I want a notification history with an unread counter. | Should | 3 | S3 | Done |
| US-28 | E9 | As a user, I want to switch between light and dark theme and keep my choice when I reopen the app. | Must | 2 | S2 | Done |
| US-29 | E9 | As a user, I want the app in French, English and Arabic (right-to-left), with a language switch inside the app. | Must | 8 | S4 | Done |
| US-30 | E9 | As a user, I want clear navigation with a drawer, a bottom navigation bar and tabs. | Must | 2 | S4 | Done |
| US-31 | E9 | As a user, I want smooth animations (Hero, AnimatedContainer, AnimatedOpacity, Lottie). | Must | 3 | S4 | Done (Lottie animation files to add in `assets/lottie/`, an icon shows until then) |
| US-32 | E9 | As a user, I want loading indicators, empty states and clear error messages. | Must | 2 | S2 | Done |
| US-33 | E10 | As the product owner, I want a banner ad and an interstitial ad (Google test IDs only). | Must | 3 | S4 | Done |
| US-34 | E11 | As an admin, I want to verify users and approve or hide listings. | Should | 2 | S2 | Done |
| US-35 | E11 | As an admin, I want to suspend a user and manage roles. | Should | 3 | S4 | Done |
| US-36 | E12 | As a seeker, I want to type my search in plain words ("cheap room near Tunis center") and get the matching filters. | Could | 5 | S4 | Done (Gemini, with a fallback) |
| US-37 | E12 | As a person looking for a room, I want an AI explanation of a match, with a simple template when the AI is unavailable. | Could | 3 | S4 | Done (Gemini, with a fallback) |
| US-38 | E13 | As the team, we want automated tests and an up-to-date API documentation (README, Swagger). | Must | 3 | S4 | Done (212 backend + 14 Flutter tests, Swagger at `/api/docs/`) |
| US-39 | E13 | As the team, we want production security: secrets out of the code, DEBUG off, rate limiting, pagination. | Must | 3 | S4 | Done |
| US-40 | E13 | As the team, we want a signed release APK for the final demo. | Must | 2 | S4 | Removed (team decision: the demo runs on the emulator) |
| US-41 | E14 | As a user, I want to browse my last results offline (local Hive cache). | Could | 5 | — | Not planned (bonus) |
| US-42 | E14 | As a seeker, I want to pay the deposit after acceptance (Stripe test mode, transactions saved in Firestore). | Could | 8 | — | Not planned (bonus) |

**Removed from scope (Won't, this release)**

| Feature | Reason |
|---|---|
| Favorites | Removed by the team to keep the scope realistic; can come back after Sprint 4 |
| Signed release APK (US-40) | The final demo runs on the Android emulator; the debug build is enough |
| Offline cache (US-41) and payment (US-42) | Bonus items, not done so the mandatory requirements and the AI bonus could be finished |
| Reviews and ratings, reports, moderators | Reduced trust & moderation scope; the admin covers verification and hiding |
| Campus model | Replaced by a generic City so the app is not limited to students |

## 5. Sprint planning

| Sprint | Weeks | Goal | Planned SP | Completed SP | Status |
|---|---|---|---|---|---|
| S1 Foundations | 1–2 | Sign up, log in and fill in the profile and preferences on the emulator | 20 | 20 | Done |
| S2 Housing | 3–4 | A host publishes a listing, a seeker finds it on the map, sends a request, the host accepts | 37 | 37 | Done |
| S3 Firebase & social | 5–6 | Firebase login, ranked roommates, chat after acceptance, push notifications | 37 | 34 | Almost done (Google Sign-In to test on a device) |
| S4 Experience & AI | 7–8 | Languages, ads, navigation and animations, admin, AI bonus, hardening | 35 | 33 | Done (release APK removed, 2 SP) |

Fill in the calendar dates of each sprint. The delivery log in section 6 gives the real dates from the git history.

### Initial plan (start of the project)

| Sprint | Theme | Demo at the end |
|---|---|---|
| 1 | Foundations, authentication, profile | Register, log in, fill in the profile and preferences on the emulator |
| 2 | Housing: listings, photos, search and filters, map, requests (send / accept / decline with transactions) | Host publishes a listing → seeker finds it on the map → sends a request → host accepts |
| 3 | Roommate matching (hard filters + weighted score + breakdown + template explanation), real-time chat (Django Channels, opened by an accepted request), notifications (in-app; push with FCM + Celery) | Ranked roommates with a score breakdown; chat after acceptance |
| 4 | Admin actions (approve and hide listings, suspend users), AI (natural-language search → filters; match explanation with template fallback), performance and security hardening, documentation, release APK | Full demo |

### Changes to the plan and why

The 4 sprints, their themes and their demos are kept. These changes came from the sprint reviews and from the course requirements:

| Change | Sprint | Reason |
|---|---|---|
| Firebase Authentication (email/password + Google) added | S3 | Mandatory course requirement; the Django JWT login is kept alongside it, so the rest of the API does not change |
| Chat in Cloud Firestore instead of Django Channels + Redis | S3 | Firestore is mandatory and real-time by default, so no Redis server or WebSocket layer is needed |
| Push notifications sent directly by Django with the Firebase Admin SDK, no Celery | S3 | Simpler: one notification per request event does not need a task queue |
| Languages (FR/EN/AR, RTL), ads, drawer and animations added | S4 | Mandatory course requirements |
| Approve / hide listings done early | S2 (planned S4) | Cheap as Django admin actions once the listing statuses existed |
| AI with the Google Gemini API (free tier), called only by the backend | S4 | Free, fast enough (1–2 s) and answers structured JSON; the key never reaches the app |
| Release APK removed | S4 | The demo runs on the emulator |
| Distance search with the Haversine formula instead of PostGIS | S2 | PostGIS is hard to install on Windows; the formula in PostgreSQL is enough for the app's data size |
| Campus replaced by City; favorites, reviews and reports removed | S1–S2 | Generic app (not only students) and a realistic scope for 4 sprints |

### Sprint 1: Foundations, authentication, profile (Done)

**Goal:** a user can sign up, log in and fill in their profile and preferences on the Android emulator.
**Stories:** US-01 to US-08 (20 SP).

- Backend (Django)
    - Custom User model (email login, case-insensitive), City and RoommateProfile models.
    - Register endpoint, JWT login and refresh (SimpleJWT: access 30 min, refresh 7 days).
    - Profile (GET/PATCH/DELETE `/api/auth/me/`), multipart picture upload (max 5 MB), preferences endpoint, public city list.
    - Django admin for all models, PostgreSQL database, 27 automated tests.
- Frontend (Flutter)
    - Splash, login and register screens with validation; tokens in secure storage; automatic refresh on `401`.
    - Profile, edit profile (city dropdown, picture), preferences and settings screens; log out and delete account.

**Review:** sign up → log in → profile → preferences demonstrated on the emulator.

### Sprint 2: Housing (Done)

**Goal:** a host publishes a listing, a seeker finds it on the map and sends a request, and the host accepts it.
**Stories:** US-11 to US-21, US-28, US-32, US-34 (37 SP).

- Backend (Django)
    - `housing` app: HousingListing, ListingPhoto and HousingRequest (association class between a user and a listing).
    - Listing life cycle as allowed status changes (draft → active ⇄ paused → closed; hidden by an admin).
    - Search: text, city, room type, price range, availability, distance with the Haversine formula computed in the database, ordering; indexes for the filters.
    - Requests: accept/decline inside a database transaction with a row lock (`select_for_update`); one open request per person and listing (database constraint).
    - Privacy: address and phone hidden until acceptance, map coordinates rounded to about 1 km.
    - Admin actions: approve and hide listings; command to add 12 cities; 43 new tests.
- Frontend (Flutter)
    - Post a listing (map pin, photos), edit, pause, close, delete photos; my listings.
    - Search tab with a filter sheet and a list/map toggle (flutter_map + OpenStreetMap); listing details screen.
    - Requests inbox and sent requests (TabBar) with accept, decline and cancel; dark mode saved across restarts.

**Review:** host publishes → seeker finds it on the map → sends a request → host accepts → address and phone become visible.

### Sprint 3: Firebase, matching, chat, notifications (Almost done)

**Goal:** users log in with FirebaseAuth, see ranked roommates, chat after an accepted request and receive push notifications.
**Stories:** US-09, US-10, US-22 to US-27 (37 SP).

- Backend (Django)
    - [x] Firebase login: the app sends its Firebase ID token to `POST /api/auth/firebase/`, the backend verifies it and returns its own JWT pair; existing accounts are linked only with a verified email (US-09, US-10).
    - [x] Push notifications: device token and language on the user; a notification when a request is received, accepted or declined and for each new chat message, with the target screen in the data; sent only after the database transaction commits (US-25, US-26).
    - [x] Notification history: Notification model, list, unread counter, mark as read; texts in English, French and Arabic (US-27).
    - [x] Chat: accepting a request opens a conversation; the backend creates its Cloud Firestore document, and Firestore security rules allow only the two participants (tested with 21 cases in the Firebase emulator) (US-24).
    - [x] Roommate matching: hard filters (looking for a room, smoking compatible both ways, budgets at most 30 % apart, move-in dates at most 60 days apart), weighted score (budget 25, sleep schedule 20, cleanliness 20, noise tolerance 15, smoking 10, distance 10), breakdown stored as JSON in MatchResult, template explanation in the user's language (US-22, US-23).
- Frontend (Flutter)
    - [x] Firebase setup (firebase_core, Gradle plugin); email/password sign-up with email verification ("check your inbox" screen, resend with cooldown), password reset; Google Sign-In button (to test with a Google account).
    - [x] firebase_messaging: permission, foreground and background notifications, tap opens the related screen, phone unregistered on log out.
    - [x] Chat tab (Messages / Requests / Sent) and chat thread on Firestore streams, read receipts, "Open chat" and "Compatibility" buttons on requests.
    - [x] Roommates screen and compatibility screen (animated score ring, breakdown bars); notification history with unread badge.

**Review (done on the emulator):** email sign-up with verification → profile setup → a student sends a request → push → tap opens the requests → host checks compatibility and accepts → chat in real time both ways → background push opens the chat → log out stops the pushes.

### Sprint 4: Experience, administration, AI (Done)

**Goal:** the app meets every course requirement, speaks French, English and Arabic, and is secured.
**Stories:** US-29 to US-31, US-33, US-35 to US-39 (33 SP), plus the small items carried over from S1 and S2.

- Backend (Django)
    - [x] API messages in English, French and Arabic from the `Accept-Language` header (`LocaleMiddleware`, `locale/` catalogs), including the DRF and SimpleJWT built-in messages; push texts in the user's language (US-29).
    - [x] Admin: suspend / reactivate users (login refused with JWT and Firebase, tokens rejected, listings hidden from the search, removed from the matching; nothing deleted) (US-35).
    - [x] AI with Gemini in an `ai` app: a search sentence in any language → the search filters, checked with the same validation as the search; "explain this match" in the app language, cached 7 days. Only the numbers of the breakdown are sent, never a name or an email. The AI never computes the score. Both endpoints fall back without the AI (simple keyword reading, template sentence) (US-36, US-37).
    - [x] Security: secret key, database password and API key in `.env` (`.env.example` committed), DEBUG from `.env`, rate limiting (anonymous, per account, login and AI scopes), opt-in pagination (`?limit=&offset=`) (US-39); Swagger documentation at `/api/docs/` (US-38).
- Frontend (Flutter)
    - [x] French / English / Arabic with ARB files (`flutter_localizations`, `intl`, about 500 texts), language switch in the drawer and the settings, saved like the theme, right-to-left layout in Arabic (US-29).
    - [x] Drawer (profile header, all screens, dark mode, language, log out) and the standard `BottomNavigationBar` (US-30).
    - [x] Lottie animations on the splash, empty chat, empty notifications and empty roommates screens and after publishing a listing (US-31).
    - [x] Google Mobile Ads with Google test IDs: adaptive banner on the home screen, interstitial every 3rd listing opened (at most one every 2 minutes) (US-33).
    - [x] AI search sheet in the search tab and "Explain this match with AI" on the compatibility screen (US-36, US-37).
    - [x] Validators on the publish / edit listing and preferences forms (same limits as the backend), add photos to an existing listing, fake "95% Match" badge removed from the listing cards.

**Review (done on the emulator):** the whole app in Arabic (right-to-left) and back to English, drawer and bottom bar, test banner and interstitial, AI search "cheapest studio in Sousse" → filters and result, AI explanation of a match in Arabic.

## 6. Delivery log (from the git history)

| Date | Delivered |
|---|---|
| 2026-11-30 | Sprint 4: languages FR/EN/AR with RTL, drawer, bottom navigation bar, Lottie, test ads, AI search and match explanation (Gemini), API translations, `.env`, rate limiting, pagination, Swagger, suspend users (not yet committed) |
| 2026-11-25 | Sprint 3 app: Firebase login screens, push notifications, chat on Firestore, roommates and notifications screens (not yet committed) |
| 2026-11-25 | Sprint 3 backend: Firebase login, push notifications and history, Firestore chat with security rules, roommate matching |
| 2026-11-16 | Dark mode with saved choice |
| 2026-11-13 | Listing filters and map view |
| 2026-11-12 | Home screen and search tab |
| 2026-11-10 | Listing screens (details, edit, photos), requests inbox with accept/decline, sent requests |
| 2026-11-08 | Backend Sprint 2: housing models, listings/photos/search/requests API, tests, API guide |
| 2026-11-04 | Home screen update |
| 2026-10-15 | Flutter authentication screens and backend Sprint 1 (accounts, profile, preferences) |

## 7. Course requirements coverage

| Requirement | Backlog item | Status |
|---|---|---|
| Cloud Firestore | US-24 (chat), US-42 (bonus) | Done (real-time chat) |
| FirebaseAuth email/password + Google Sign-In | US-09, US-10 | Email/password done; Google built, to test on a device |
| Forms with validation | US-08 | Done |
| Push notifications (foreground, background, tap opens a screen, triggered by an action) | US-25, US-26 | Done (request sent / accepted / declined, new message) |
| French, English, Arabic with RTL | US-29 | Done (app and API messages) |
| Light/dark theme saved | US-28 | Done |
| Drawer, BottomNavigationBar, TabBar | US-30 | Done |
| At least 10 screens | All epics | Done (18 screens today) |
| Animations (Hero, AnimatedContainer, AnimatedOpacity, Lottie) | US-31 | Done (Lottie files to add) |
| State management | Riverpod, all sprints | Done |
| Named routes, arguments, nested navigation | go_router, all sprints | Done |
| REST API with dio, FutureBuilder, ListView.builder | Django API, all sprints | Done (FutureBuilder in the chat and compatibility screens, ListView.builder in the lists) |
| Loading, empty and error states | US-32 | Done |
| Ads: banner + interstitial (test IDs) | US-33 | Done |
| Bonus: payment, AI, offline database | US-42, US-36/US-37, US-41 | AI done (Gemini); payment and offline database not done |
