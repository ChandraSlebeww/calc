# Aqua Calculator — Assessment Criteria

## Project Goal
Develop a modern Flutter calculator application that fulfills all school assessment requirements from Basic to Advance level.

The application must:
- work correctly
- have clean UI/UX
- be responsive on multiple devices
- support offline usage
- save calculation history locally using hive
- follow clean Flutter architecture

---

# BASIC LEVEL REQUIREMENTS (80–85)

## 1. Splash Screen
The app must include:
- splash screen on startup
- app logo display
- simple animation
- automatic navigation to main app

Requirements:
- smooth transition
- no lag
- professional appearance

---

## 2. Main Navigation
The app must contain 3 main pages:
- Calculator
- History
- Profile

Navigation type:
- Upper Navbar (Top Navigation)
- NOT bottom navigation

Requirements:
- smooth navigation
- stable layout
- no duplicate navbar

---

## 3. Calculator Features
The calculator must support:
- addition
- subtraction
- multiplication
- division
- decimal numbers

Requirements:
- correct calculations
- stable logic
- no crash
- readable result display

---

## 4. Basic History System
The app must save calculation history.

History should contain:
- expression
- result
- timestamp

Requirements:
- automatic history save
- readable history list
- clean layout

---

# INTERMEDIATE LEVEL REQUIREMENTS (85–90)

## 1. Clean UI/UX
The application must have:
- modern design
- clean layout
- comfortable spacing
- readable typography
- consistent color palette

Theme:
- modern dark aqua design

Requirements:
- professional appearance
- comfortable for eyes
- beginner-friendly interface

---

## 2. Responsive Design
The application must work properly on:
- small phones
- medium phones
- large phones

Requirements:
- no overflow
- no clipped widgets
- proportional sizing
- adaptive layout

Required Flutter widgets:
- MediaQuery
- Expanded
- Flexible
- LayoutBuilder
- SafeArea

---

## 3. Stable Layout System
The app must avoid:
- RenderFlex overflow
- duplicate widgets
- broken navigation
- unstable layout

Requirements:
- clean widget structure
- responsive spacing
- scalable UI

---

# ADVANCE LEVEL REQUIREMENTS (90–95)

## 1. SQLite Database Integration
The application must use SQLite for local storage.

Database must:
- save history permanently
- work offline
- persist after app restart

Requirements:
- async database operations
- clean database architecture
- stable CRUD operations

---

## 2. Save Notes Feature
Users must be able to:
- add custom notes to calculations
- edit notes later

Example:
- shopping budget
- school calculation
- important result

Requirements:
- easy note editing
- stable update system
- persistent storage

---

# TECHNICAL REQUIREMENTS

## Flutter Architecture
The project must:
- use modular structure
- separate UI and logic
- use reusable widgets
- maintain clean code
