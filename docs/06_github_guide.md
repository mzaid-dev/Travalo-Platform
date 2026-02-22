# GitHub Collaboration Guide

This document defines the standard GitHub workflow for the Travalo project.

---

## 1. Core Concepts

*   **Repository:** The central data store on GitHub containing all project files.
*   **Commit:** A specific save point or snapshot of code changes.
*   **Branch:** A parallel version of the repository for independent development.
*   **Pull Request (PR):** A request to merge changes from a feature branch into `main`.

---

## 2. Branching Strategy

*   **`main` Branch:** Production-ready code ONLY. No direct commits allowed.
*   **`develop` Branch:** Integration branch for active development. All work is merged here first.
*   **Active Branches:** All work must be performed on separate branches using standard prefixes:
    *   **`feature/...`** (For new screens and logic - e.g., `feature/live-tracking`)
    *   **`fix/...`** (For bug repairs - e.g., `fix/map-crash`)
    *   **`chore/...`** (For packages and maintenance - e.g., `chore/add-dio-package`)

---

### The Release Flow
1. Create `feature/name` from **`develop`**.
2. Merge finished `feature/name` into **`develop`**.
3. Once all features are tested in **`develop`**, merge **`develop`** into **`main`** for release.

---

## 3. Daily Workflow (Step-by-Step Example)

Let's imagine you are building the "Bus Route Map" for the Travalo app today. Here is your exact process:

### Step 1: Synchronize with `develop`
Always update your local code to get the latest changes from the team.
```bash
git checkout develop
git pull origin develop
```

### Step 2: Create a Feature Branch
Create a new branch using the appropriate prefix (`feature/`, `fix/`, or `chore/`). Do not use spaces.
```bash
git checkout -b feature/bus-route-map
```

### Step 3: Stage and Commit Changes
Save your work using the 4-prefix system:
*   **feat:** New features
*   **fix:** Bug fixes
*   **ui:** Visual updates
*   **chore:** Maintenance

**Example of how to save:**
```bash
git add .
git commit -m "feat: add bus route map screen"
```

### Step 4: Push and Open Pull Request
Push your new branch to GitHub. You **must** use `-u` the very first time you push a new branch!
```bash
git push -u origin feature/bus-route-map
```
Once pushed, go to the GitHub website and click the green **"Compare & pull request"** button.

---

---

## 4. Real-World Collaboration Story

Let's look at how Zaid (Manager) and Ali (Teammate) work through a normal week building the Travalo app.

### 📅 Monday: Starting Work
Both start by pulling the latest code from `develop`.

**Zaid's Terminal:**
```bash
git checkout develop
git pull origin develop
git checkout -b feature/home-dashboard
```

**Ali's Terminal:**
```bash
git checkout develop
git pull origin develop
git checkout -b feature/live-tracking
```

### 📅 Wednesday: Zaid Finishes First
Zaid finishes the Home Dashboard and wants to put it into the "Construction Zone" (`develop`).

1. **Save and Push:**
```bash
git add .
git commit -m "feat: complete home dashboard ui"
git push -u origin feature/home-dashboard
```
2. **Pull Request:** Zaid opens a PR from `feature/home-dashboard` 👉 into 👉 `develop`.
3. **Merge:** Ali reviews, approves, and merges it. `develop` now has the Dashboard!

### 📅 Thursday: Ali Finishes
Ali finishes the Live Tracking map. But `develop` changed yesterday! Ali must combine the latest dashboard code with the map code.

1. **Sync with develop:**
```bash
git pull origin develop
```
*(Ali fixes any conflicts locally)*.

2. **Save and Push:**
```bash
git add .
git commit -m "feat: add moving vehicle map icons"
git push -u origin feature/live-tracking
```
3. **Merge:** Ali opens a PR into `develop`. Zaid approves and merges. `develop` now has BOTH features!

### 📅 Friday: The Big Release (`main`)
Both features are working perfectly in `develop`. It is time to release the app.

1. **Final PR:** Zaid opens a PR from `develop` 👉 into 👉 `main`.
2. **Release:** Once merged, the `main` branch is updated and ready for an APK build!

---

## 5. Collaboration Rules

*   **Conflict Prevention:** Communicate before editing shared files (e.g., `pubspec.yaml`, `main.dart`).
*   **Security:** Do not commit API keys, local environment configs, or Firebase secrets.
*   **Frequency:** Pull the latest changes from `develop` daily to minimize merge conflicts.

---

## 6. Recovery Commands

### Reset Unsaved Changes
To reset the current working directory to the last commit:
```bash
git restore .
```

### Merge Conflicts
If a merge conflict occurs during a pull or merge:
1. Stop the process.
2. Coordinate with the teammate involved in the conflicting code.
3. Resolve line-by-line in a code editor before finalizing.
