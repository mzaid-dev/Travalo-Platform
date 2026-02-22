# Architecture & Implementation

This project utilizes **Clean Architecture + Feature-based Modularization** to ensure scalability, testability, and a clear separation of concerns.

---

## 🏗️ Core Architecture Layers

| Layer | Responsibility |
| :--- | :--- |
| **App** | Root entry point, routing, and global initialization. |
| **Core** | Infrastructure (Network, Storage) and reusable utilities. |
| **Shared** | Domain-agnostic UI widgets and cross-feature services. |
| **Features** | Modular business logic contained within Presentation, Domain, and Data layers. |

> [!NOTE]
> For a full directory breakdown and purpose of every subfolder, see the **[Detailed Folder Reference](./05_folder_reference.md)**.

---

## 🔄 State Management (Provider)

We use **Provider (ChangeNotifier)** for predictable state handling. 

*   **Logic:** Contained within `features/[name]/presentation/providers/`.
*   **Optimization:** Use `Selector` instead of `Consumer` to minimize rebuilds.
*   **Decoupling:** Providers communicate with the **Domain Layer (UseCases)**, never directly with APIs.

---

## 💉 Dependency Management

We use **get_it** as our Service Locator. 

1.  **Global Services:** (Dio, SharedPreferences) are registered in `app/bootstrap/`.
2.  **Feature Services:** Registered lazily to optimize startup time.
3.  **Inversion of Control:** Repositories are injected as interfaces into UseCases to simplify testing.

---

## 🌍 Environment Strategy

*   **Config:** Environment-specific settings are stored in `.env` files.
*   **Flavors:** Supports `dev`, `staging`, and `prod` configurations.
*   **Security:** API keys and sensitive URLs are accessed via the `core/config/` service.
