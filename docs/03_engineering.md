# Coding Standards

## 1. General Rules
*   Follow Clean Architecture principles.
*   UI must not directly call APIs; use repositories and use-cases.
*   Business logic must stay outside of Widgets.
*   Keep functions small, focused, and single-responsibility.

## 2. State Management (Provider)
*   **ViewModel Pattern:** Use `ChangeNotifier` as a ViewModel. It must reside in the Presentation Layer and never call APIs directly (use Use-Cases).
*   **Targeted Rebuilds:** Avoid `context.watch()` at the root of large build methods. Use `context.select()` or `Selector` widgets to listen to specific fields.
*   **ViewState Enums:** Use an enum (e.g., `ViewState { initial, loading, success, error }`) to manage and track UI states clearly.

## 3. File Size & Organization
*   Files should ideally not exceed 300–400 lines.
*   Split large widgets into smaller, reusable components.

## 4. Null Safety & Clean Code
*   Always use sound null safety. Avoid the `!` operator where possible.
*   Use `const` constructors to improve performance.
*   Do not comment obvious code.

---

## 5. Naming Conventions

*   **Files:** `snake_case` (e.g., `user_repository_impl.dart`)
*   **Classes:** `PascalCase` (e.g., `UserProfilePage`)
*   **Variables/Methods:** `camelCase` (e.g., `fetchData()`)
*   **ViewModels:** `FeatureNameViewModel` (e.g., `RoutePlannerViewModel`). Avoid using just "Provider" in the class name.
*   **Constants:** `lowerCamelCase` or `static const`.
*   **Private Members:** Prefix with an underscore (e.g., `_fetchData`).

---

## 6. Branching & Commit Rules

For a detailed walkthrough of our branching strategy (GitFlow) and commit message standards, please refer to the **[GitHub Collaboration Guide](./06_github_guide.md)**.

---

## 7. Dependency Injection (DI)

*   **Global Providers:** Place app-wide providers (Theme, Auth) in a `MultiProvider` at the root of the app.
*   **Feature Providers:** Inject feature-specific ViewModels only when navigating to that feature (e.g., in GoRouter) to save memory.
*   **Service Locator:** Use `get_it` for infrastructure services (Network, Storage) and inject them into repositories.

---

## 8. Error Handling & Logging

### Error Handling
*   Never crash silently; return meaningful error states to the UI.
*   Convert API errors into domain failures centrally.

### Logging
*   No `print` statements in production.
*   Use a logging wrapper and disable debug logs in release builds.
*   Never log sensitive data (tokens, personal info).
