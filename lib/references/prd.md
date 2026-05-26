PRD — Aqua Calculator
AI-Optimized Compact PRD
Flutter Mobile Calculator Application
________________________________________
1. PROJECT OVERVIEW
App Name
Aqua Calculator
Repository Name
my_kalkulator
Platform
Android, windows, browser(chrome)
Framework
Flutter
Language
Dart
Database
hive
State Management
ValueNotifier
Main Goal
Build a modern calculator application with:
•	clean dark aqua UI
•	responsive layout
•	upper navigation bar
•	calculation history
•	SQLite local storage
•	stable calculator logic
•	overflow-free layout
________________________________________
2. CORE FEATURES
1. Splash Screen
Features:
•	display logo from:
assets/ic_splash.png
•	fade animation
•	scale animation
•	auto navigate to main app after 2–3 seconds
________________________________________
2. Calculator Page
Features:
•	number buttons
•	operator buttons
•	result display
•	expression display
•	clear button
•	delete button
•	decimal support
•	responsive calculator grid
Supported operations:
a+b
a-b
a* b
a/b
Rules:
•	prevent divide by zero
•	prevent invalid operators
•	prevent crash
•	avoid overflow
•	result must remain readable
________________________________________
3. History Page
Features:
•	show saved calculations
•	show result
•	show date
•	optional note
•	delete history
•	clear all history
Storage:
•	SQLite persistent storage
________________________________________
4. Profile Page
Features:
•	app logo
•	app name
•	app description
•	version
•	technology stack
________________________________________
3. NAVIGATION SYSTEM
Navigation Type
Upper Navbar (Top Navigation)
NOT bottom navbar.
________________________________________
Navigation Menus
•	Calculator
•	History
•	Profile
________________________________________
Navigation Requirements
•	single stable navbar
•	no duplicate navbar
•	smooth page switching
________________________________________
Recommended Structure
Scaffold
 ├── SafeArea
 ├── Column
 │    ├── UpperNavbar
 │    └── Expanded(
 │          IndexedStack/PageView
 │       )
________________________________________
4. DESIGN SYSTEM
Theme Style
Modern Dark Aqua UI
________________________________________
Colors
Background
#121212
Surface
#1E1E1E
Button Surface
#2A2A2A
Aqua Accent
#4DB6AC
Primary Text
#FFFFFF
Secondary Text
#B0B0B0
________________________________________
Typography
Recommended:
•	Poppins
•	Inter
•	Roboto
________________________________________
Border Radius
16–24
________________________________________
5. RESPONSIVE RULES
MUST
•	responsive on small and large phones
•	avoid RenderFlex overflow
•	use proportional sizing
•	use scrollable layout if needed
________________________________________
REQUIRED WIDGETS
•	MediaQuery
•	Expanded
•	Flexible
•	SafeArea
•	LayoutBuilder
•	SingleChildScrollView
________________________________________
BAD PRACTICE
BAD:
width: 400
height: 700
GOOD:
screenWidth * 0.9
________________________________________
6. DATABASE REQUIREMENTS
Database Type
SQLite
Packages:
sqflite
path
________________________________________
Database File
aqua_calculator.db
________________________________________
Table Schema
CREATE TABLE history (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  expression TEXT NOT NULL,
  result TEXT NOT NULL,
  note TEXT,
  created_at TEXT NOT NULL
)
________________________________________
Database Features
•	save history
•	get history
•	delete history
•	clear all history
•	update note
________________________________________
7. PROJECT STRUCTURE
lib/
 ├── core/
 ├── database/
 ├── models/
 ├── pages/
 ├── widgets/
 ├── services/
 ├── state/
 └── main.dart
________________________________________
Folder Responsibilities
core/
themes, constants, helpers
database/
hive helper & repository
models/
data models
pages/
application screens
widgets/
reusable widgets
services/
business logic
state/
ValueNotifier state
________________________________________
8. MAIN PAGE STRUCTURE
Calculator Page
CalculatorPage
 ├── UpperNavbar
 ├── DisplaySection
 └── CalculatorGrid
________________________________________
History Page
HistoryPage
 ├── UpperNavbar
 ├── PageTitle
 └── HistoryList
________________________________________
Profile Page
ProfilePage
 ├── UpperNavbar
 ├── Logo
 ├── AppInfo
 └── VersionInfo
________________________________________
9. STATE MANAGEMENT
Use
ValueNotifier
________________________________________
State Flow
User Input
 ↓
Calculator Update
 ↓
Result Update
 ↓
Save hive History
 ↓
HistoryNotifier Update
 ↓
History Page Rebuild
________________________________________
10. ERROR HANDLING
Divide by Zero
Show:
Cannot divide by zero
________________________________________
Empty Expression
Do nothing.
________________________________________
Invalid Expression
Prevent evaluation.
________________________________________
Database Error
Prevent crash using:
try/catch
________________________________________
11. PERFORMANCE RULES
MUST
•	use ListView.builder
•	minimize rebuilds
•	use reusable widgets
•	use async SQLite operations
________________________________________
MUST NOT
•	put all code in main.dart
•	use unnecessary packages
•	create duplicate navbar
•	hardcode large dimensions
________________________________________
12. DEVELOPMENT PHASES
Phase 1
•	setup project
•	setup theme
•	splash screen
________________________________________
Phase 2
•	upper navbar
•	calculator UI
•	calculator buttons
________________________________________
Phase 3
•	calculator logic
•	validations
•	result display
________________________________________
Phase 4
•	history UI
•	hive integration
________________________________________
Phase 5
•	responsive optimization
•	overflow fixing
•	UI polishing
________________________________________
13. DEFINITION OF DONE
Feature considered complete if:
•	works correctly
•	responsive
•	no overflow
•	no crash
•	follows design system
•	matches PRD
•	clean architecture used
________________________________________
14. FINAL DEVELOPMENT RULES FOR AI
MUST
•	use modular Flutter architecture
•	use reusable widgets
•	keep UI responsive
•	maintain clean code
•	separate UI and logic
•	follow design system
•	follow folder structure
________________________________________
MUST NOT
•	use bottom navbar
•	duplicate navbar
•	use hardcoded layouts
•	create bloated architecture
•	ignore overflow issues
________________________________________
FINAL PRODUCT TARGET
Aqua Calculator should become:
A modern, responsive, lightweight Flutter calculator app with persistent hive history, clean dark aqua UI, upper navbar navigation, and beginner-friendly modular architecture.