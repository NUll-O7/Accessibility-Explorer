# Accessibility Pattern Explorer 📱✨

**Accessibility Pattern Explorer** is an interactive iOS learning playground designed to teach developers, designers, and QA engineers how to build accessible SwiftUI interfaces. 

The app features **20 common UI patterns** spanning 6 categories, with each pattern demonstrated in a **"Bad" (inaccessible)** and **"Fixed" (accessible)** version. Users can run the app with VoiceOver, Dynamic Type, and other iOS assistive technologies to experience the differences firsthand, view the source code differences, and learn practical implementation tips.

---

## 🚀 Features

*   **20 Interactive Demos:** Real-world examples of forms, buttons, lists, custom controls, and media players.
*   **A/B Comparison Playground:** Live toggle between "Bad" and "Fixed" states to directly compare VoiceOver announcements and dynamic layouts.
*   **Educational Code Snippets:** Plain-text code snippets showing the contrast between inaccessible and accessible implementations.
*   **Testing Checklist:** An interactive checklist powered by `UserDefaults` to guide developers through manual accessibility testing processes (VoiceOver, Dynamic Type, Contrast, Motion, and Switch Control).
*   **Built-in Accessibility Audits:** Automatic UI tests utilizing Apple's accessibility audit APIs to verify compliance programmatically.

---

## 🛠️ Architecture & Core Technologies

The project is built using modern Apple best practices:
*   **Language:** Swift 5.9+ / Swift 6
*   **UI Framework:** SwiftUI (iOS 17+)
*   **Architecture:** Clean MVVM (Model-View-ViewModel) with protocol-based Dependency Injection (DI)
*   **State Management:** `@Observable` macro (eliminating deprecated `ObservableObject` and `@Published`)
*   **Routing:** Type-safe path-based navigation using `NavigationStack` and `AppRouter`
*   **Storage:** Checklist state persisted via `UserDefaults`
*   **Testing:** Unit tests (using `XCTest`) and UI Accessibility Audit tests (using `XCUITest` with `performAccessibilityAudit()`)

### Architecture Flow

```mermaid
graph TD
    A["App Entry Point"] --> B["NavigationStack + AppRouter"]
    B --> C["HomeView (Catalog)"]
    B --> D["PatternDetailView"]
    B --> E["TestingChecklistView"]
    
    C --> F["HomeViewModel"]
    D --> G["PatternDetailViewModel"]
    E --> H["TestingChecklistViewModel"]
    
    F --> I["PatternRepositoryProtocol"]
    I --> J["LocalPatternRepository"]
    J --> K["patterns.json (Data)"]
    
    D --> L["PatternExampleRegistry"]
    L --> M["40 Bad/Fixed Example Views"]

    style A fill:#007AFF,color:#fff
    style I fill:#34C759,color:#fff
    style L fill:#FF9500,color:#fff
```

---

## 📂 Project Structure

```
AccessibilityPatternExplorer/
├── AccessibilityPatternExplorer/
│   ├── App/
│   │   ├── AccessibilityPatternExplorerApp.swift     ← App Entry Point
│   │   ├── AppDependencies.swift                      ← Dependency Injector
│   │   └── Navigation/
│   │       └── AppRouter.swift                        ← Type-safe Navigation Coordinator
│   │
│   ├── Domain/
│   │   ├── Models/
│   │   │   ├── Pattern.swift                          ← Data Model
│   │   │   ├── PatternCategory.swift                  ← Categories & Metadata
│   │   │   ├── Difficulty.swift                       ← Difficulty Levels
│   │   │   └── TestingChecklistItem.swift             ← Checklist Model
│   │   └── Protocols/
│   │       └── PatternRepositoryProtocol.swift        ← Repository Protocol
│   │
│   ├── Data/
│   │   ├── JSON/
│   │   │   └── patterns.json                          ← 20 Pattern Definitions
│   │   └── Repositories/
│   │       └── LocalPatternRepository.swift           ← JSON Data Provider
│   │
│   ├── Presentation/
│   │   ├── Home/
│   │   │   ├── HomeView.swift                         ← Home Grid & Category Lists
│   │   │   └── HomeViewModel.swift                    ← Search & Filter Logic
│   │   ├── PatternDetail/
│   │   │   ├── PatternDetailView.swift                ← Split Demo, Snippet, Tips
│   │   │   └── PatternDetailViewModel.swift           ← Version Toggle Logic
│   │   ├── TestingChecklist/
│   │   │   ├── TestingChecklistView.swift             ← Interactive Checklist
│   │   │   └── TestingChecklistViewModel.swift        ← State Persistence Logic
│   │   ├── Components/
│   │   │   ├── PatternCardView.swift                  ← Reusable Card Card
│   │   │   ├── DifficultyBadge.swift                  ← Badge indicator
│   │   │   ├── CodeSnippetView.swift                  ← Monospaced snippet + copy
│   │   │   └── AccessibilityID.swift                  ← UI Test Identifiers
│   │   └── Theme/
│   │       ├── AppColors.swift                        ← Semantic Color Palette
│   │       ├── AppTypography.swift                    ← Dynamic Type Definitions
│   │       └── AppSpacing.swift                       ← Spacing Guidelines
│   │
│   └── PatternExamples/
│       ├── PatternExampleRegistry.swift               ← View mapping layer
│       ├── ButtonsAndLabels/                          ← 8 files (4 Bad + 4 Fixed)
│       ├── CardsAndGrouping/                          ← 6 files (3 Bad + 3 Fixed)
│       ├── FormsAndInput/                             ← 8 files (4 Bad + 4 Fixed)
│       ├── ListsAndNavigation/                        ← 6 files (3 Bad + 3 Fixed)
│       ├── MediaControls/                             ← 6 files (3 Bad + 3 Fixed)
│       └── CustomControls/                            ← 6 files (3 Bad + 3 Fixed)
│
├── AccessibilityPatternExplorerTests/
│   ├── HomeViewModelTests.swift                       ← Unit tests (Search/Filter)
│   ├── PatternDetailViewModelTests.swift              ← Unit tests (States/Demos)
│   ├── TestingChecklistViewModelTests.swift           ← Unit tests (Persistence/Checklist)
│   └── Mocks/
│       └── MockPatternRepository.swift                ← Repository Mock
│
└── AccessibilityPatternExplorerUITests/
    └── AccessibilityAuditTests.swift                  ← UI Accessibility Audits
```

---

## 📖 Pattern Catalog (20 Patterns)

### 1. Buttons & Labels
*   **Icon-Only Buttons**: Using VoiceOver labels/hints vs. letting VoiceOver read raw system symbol names.
*   **Decorative vs. Informative Images**: Hiding non-essential visuals (`accessibilityHidden`) vs. describing informative data.
*   **Toggle State Buttons**: Dynamically updating labels (e.g., "Add to Favorites" vs. "Remove") and setting the `.isSelected` trait.
*   **Tap Gesture Text**: Correcting plain Text elements with gesture recognizers into semantic `Button` elements.

### 2. Cards & Grouping
*   **Information Card**: Combining child elements into a single cohesive VoiceOver description (`accessibilityElement(children: .combine)`).
*   **Tappable Card**: Grouping custom cards and announcing them as button traits with proper accessibility hints.
*   **Card with Actions**: Exposing multiple sub-actions (e.g. Share, Delete) inside a grouped card using custom rotor actions (`accessibilityAction(named:)`).

### 3. Forms & Input
*   **Text Field Labels**: Creating persistent labels that don't disappear after text input (rather than relying on placeholders).
*   **Slider with Value**: Providing formatted, human-readable labels and dynamic values for slider-based adjustments.
*   **Form Validation Errors**: Moving VoiceOver focus directly to error callouts using `@AccessibilityFocusState` when validation fails.
*   **Dynamic Type Adaptation**: Building flexible layouts that transition from horizontal (`HStack`) to vertical (`VStack`) configurations and scale elements using `@ScaledMetric`.

### 4. Lists & Navigation
*   **List with Actions**: Replacing custom drag-gestures with native `.swipeActions` to make actions accessible via the VoiceOver actions rotor.
*   **Custom Row Focus Order**: Customizing reading order for non-standard visual layouts using `accessibilitySortPriority`.
*   **Section Headers**: Annotating custom headers with the `.isHeader` trait to support headings-based navigation.

### 5. Media Controls
*   **Play/Pause Button**: Dynamically labeling playback states so VoiceOver stays in sync with current state.
*   **Progress Indicator**: Formatting custom progress bars to output clear descriptions (e.g. "Uploading photo, 65 percent complete").
*   **Volume Slider**: Utilizing `accessibilityAdjustableAction` to handle swipe-up/down volume control on custom elements.

### 6. Custom Controls
*   **Star Rating**: Grouping a rating control into a single element that supports swipe-up/down adjustments.
*   **Custom Toggle**: Wrapping custom sliders/switches using `.accessibilityRepresentation` mapping to a native toggle.
*   **Custom Stepper**: Grouping increment/decrement steps into one cohesive adjustable control.

---

## ⚙️ Xcode Setup & Running Instructions

Since Xcode project metadata is machine-specific, you need to create the project shell on your Mac:

1.  **Create a New Project:**
    *   Open Xcode and choose **File → New → Project**.
    *   Select **iOS → App**.
    *   Name the project **`AccessibilityPatternExplorer`**.
    *   Interface: **SwiftUI**, Language: **Swift**, Storage: **None**.
    *   Check **Include Tests** (Unit and UI tests).
    *   Save it in the root directory containing the source files (which will create the `AccessibilityPatternExplorer.xcodeproj`).
2.  **Import Source Files:**
    *   Remove Xcode's default generated source files (like `ContentView.swift` and default test placeholders).
    *   Right-click the main target group in Xcode and select **Add Files to "AccessibilityPatternExplorer"**.
    *   Add the `AccessibilityPatternExplorer/` folder. Ensure **Create folder references** is checked.
    *   Repeat for the `AccessibilityPatternExplorerTests/` and `AccessibilityPatternExplorerUITests/` folders, adding them to their respective targets.
3.  **Target Bundle Verification:**
    *   Select `patterns.json` in Xcode's project navigator.
    *   In the **File Inspector** (right pane), ensure **Target Membership** has `AccessibilityPatternExplorer` checked.
4.  **Configure Deployment Target:**
    *   Select the root project node and set the **Minimum Deployments** to **iOS 17.0**.
5.  **Build & Run:**
    *   Press `Cmd+B` to build, `Cmd+R` to run on an simulator (iOS 17.0+), and `Cmd+U` to run all tests.

---

## 🧪 Testing Strategy

*   **Unit Tests (`XCTest`):** 15 tests verify ViewModel business logic, search filters, detail state toggles, and checklist item state persistence.
*   **UI Accessibility Audits:** 5 programmatic audits execute `performAccessibilityAudit()` on views to check for text contrast, tap target sizing, label completeness, and Dynamic Type compliance.

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
