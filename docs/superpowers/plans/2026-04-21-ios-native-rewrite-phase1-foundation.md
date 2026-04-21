# Tangible iOS Native Rewrite — Phase 1: Foundation

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Create a new SwiftUI Xcode project on a dedicated branch with Supabase auth working end-to-end, a TabView shell with four placeholder screens, and three service stubs (Supabase, PhotoKit, Stripe).

**Architecture:** MVVM. A single `AppState` object (`@Observable`) injected at app root holds session, active book, and basket. Services are singleton classes injected via environment. Views hold no logic — all state lives in ViewModels.

**Tech Stack:** Swift 5.9+, SwiftUI, iOS 17+, Xcode 15+, supabase-swift (SPM), Stripe iOS SDK (SPM), XCTest

---

## File Map

All files live inside `ios/TangibleApp/TangibleApp/` unless noted.

| File | Purpose |
|---|---|
| `TangibleApp.swift` | App entry point, injects AppState |
| `Configuration.swift` | Reads Supabase URL, anon key, Stripe key from xcconfig |
| `AppState.swift` | Global observable state: session, activeBook, basket |
| `Models/Book.swift` | Book, BookPage, BookPhoto model structs |
| `Models/Order.swift` | Order model struct |
| `Models/UserProfile.swift` | UserProfile model struct |
| `Models/BasketItem.swift` | BasketItem struct (in-memory, not persisted) |
| `Services/SupabaseService.swift` | Auth: sign in (Apple/Google), sign out, session listener |
| `Services/PhotoKitService.swift` | Stub: PHPickerViewController wrapper |
| `Services/StripeService.swift` | Stub: Stripe payment sheet launcher |
| `Views/Auth/SignInView.swift` | Sign In screen with Apple + Google buttons |
| `Views/Main/MainTabView.swift` | TabView with 4 tabs |
| `Views/Main/HomeView.swift` | Placeholder Home tab |
| `Views/Main/MyBooksView.swift` | Placeholder My Books tab |
| `Views/Main/CreateView.swift` | Placeholder Create tab |
| `Views/Main/AccountView.swift` | Placeholder Account tab |
| `Secrets.xcconfig` | Gitignored. Holds real Supabase URL + keys |
| `ios/TangibleApp/TangibleAppTests/SupabaseServiceTests.swift` | Unit tests for SupabaseService |
| `ios/TangibleApp/TangibleAppTests/ModelTests.swift` | Codable round-trip tests for models |

---

## Task 1: Create the branch

**Files:** None (git operation)

- [ ] **Step 1: Create and switch to the new branch**

```bash
cd ~/Documents/Claude/gettangible
git checkout -b ios-native-rewrite
```

Expected output: `Switched to a new branch 'ios-native-rewrite'`

- [ ] **Step 2: Verify you are on the new branch**

```bash
git branch
```

Expected: `* ios-native-rewrite` is starred.

---

## Task 2: Create the Xcode project (manual step in Xcode)

**Files:** Creates `ios/TangibleApp/` directory tree

This step is done in the Xcode GUI, not the terminal.

- [ ] **Step 1: Open Xcode**

Open Xcode on your Mac (it's in `/Applications`).

- [ ] **Step 2: Create a new project**

From the menu: `File → New → Project…`

Choose template: **iOS → App** → click Next.

- [ ] **Step 3: Fill in project settings**

| Field | Value |
|---|---|
| Product Name | `TangibleApp` |
| Team | Your Apple Developer account (sign in if needed) |
| Organization Identifier | `com.vikramaditya` |
| Bundle Identifier | `com.vikramaditya.tangible` (auto-filled) |
| Interface | SwiftUI |
| Language | Swift |
| Use Core Data | Unchecked |
| Include Tests | Checked |

Click Next.

- [ ] **Step 4: Save location**

When asked where to save: navigate to `~/Documents/Claude/gettangible/ios/` and click Create.

This creates `~/Documents/Claude/gettangible/ios/TangibleApp/`.

- [ ] **Step 5: Set deployment target**

In Xcode, click the `TangibleApp` project in the file navigator → select the `TangibleApp` target → General tab → set **Minimum Deployments** to **iOS 17.0**.

- [ ] **Step 6: Verify the structure**

```bash
ls ~/Documents/Claude/gettangible/ios/TangibleApp/
```

Expected output includes: `TangibleApp.xcodeproj  TangibleApp  TangibleAppTests`

---

## Task 3: Add Swift packages

**Files:** Modifies `TangibleApp.xcodeproj` (managed by Xcode)

This is done in Xcode.

- [ ] **Step 1: Open Package Manager**

In Xcode: `File → Add Package Dependencies…`

- [ ] **Step 2: Add supabase-swift**

In the search field paste: `https://github.com/supabase/supabase-swift`

Select version: **Up to Next Major** from the latest release.

When asked which products to add: select **Supabase** → Add Package.

- [ ] **Step 3: Add Stripe iOS SDK**

`File → Add Package Dependencies…` again.

Paste: `https://github.com/stripe/stripe-ios`

Select version: **Up to Next Major** from the latest release.

When asked which products: select **StripePaymentSheet** → Add Package.

- [ ] **Step 4: Verify packages are listed**

In Xcode's file navigator, expand **Package Dependencies** — you should see `supabase-swift` and `stripe-ios`.

---

## Task 4: Set up Secrets.xcconfig

**Files:**
- Create: `ios/TangibleApp/TangibleApp/Secrets.xcconfig`
- Modify: `ios/TangibleApp/TangibleApp/Info.plist`
- Modify: `.gitignore`

Secrets are stored in an xcconfig file (never committed) and read into `Info.plist` so Swift can access them.

- [ ] **Step 1: Get your Supabase credentials**

Go to your Supabase dashboard → Project Settings → API. Copy:
- **Project URL** (looks like `https://abcdefgh.supabase.co`)
- **anon / public** key (long string starting with `eyJ`)

- [ ] **Step 2: Create Secrets.xcconfig**

Create the file at `ios/TangibleApp/TangibleApp/Secrets.xcconfig`:

```
// Secrets.xcconfig
// DO NOT COMMIT THIS FILE
SUPABASE_URL = https://your-project-ref.supabase.co
SUPABASE_ANON_KEY = eyJyour-anon-key-here
STRIPE_PUBLISHABLE_KEY = pk_test_51TNSBIK8dQskpQuuECzXmSTMt61jXrD4BnY6g9AUwfVj3JlEvNs3DLNewFCFaMxvZEfydheuySw4NoNoBxvFehkw00ANZfsoft
```

Replace the placeholder values with your real Supabase URL and anon key. The Stripe key is already filled in from the React project.

- [ ] **Step 3: Attach xcconfig to the project**

In Xcode: click the `TangibleApp` project → select the **TangibleApp** target → Build Settings tab → search for "Configuration File". Under Debug and Release, set both to `Secrets`.

- [ ] **Step 4: Expose secrets in Info.plist**

Open `ios/TangibleApp/TangibleApp/Info.plist` in Xcode as source code (right-click → Open As → Source Code) and add these keys inside the outermost `<dict>`:

```xml
<key>SUPABASE_URL</key>
<string>$(SUPABASE_URL)</string>
<key>SUPABASE_ANON_KEY</key>
<string>$(SUPABASE_ANON_KEY)</string>
<key>STRIPE_PUBLISHABLE_KEY</key>
<string>$(STRIPE_PUBLISHABLE_KEY)</string>
```

- [ ] **Step 5: Add Secrets.xcconfig to .gitignore**

```bash
echo "ios/TangibleApp/TangibleApp/Secrets.xcconfig" >> ~/Documents/Claude/gettangible/.gitignore
```

---

## Task 5: Configuration.swift

**Files:**
- Create: `ios/TangibleApp/TangibleApp/Configuration.swift`

- [ ] **Step 1: Write the failing test**

Create `ios/TangibleApp/TangibleAppTests/ConfigurationTests.swift`:

```swift
import XCTest
@testable import TangibleApp

final class ConfigurationTests: XCTestCase {
    func testSupabaseURLIsNotEmpty() {
        XCTAssertFalse(Configuration.supabaseURL.isEmpty, "SUPABASE_URL must be set in Secrets.xcconfig")
    }

    func testSupabaseAnonKeyIsNotEmpty() {
        XCTAssertFalse(Configuration.supabaseAnonKey.isEmpty, "SUPABASE_ANON_KEY must be set in Secrets.xcconfig")
    }

    func testStripeKeyIsNotEmpty() {
        XCTAssertFalse(Configuration.stripePublishableKey.isEmpty, "STRIPE_PUBLISHABLE_KEY must be set in Secrets.xcconfig")
    }
}
```

- [ ] **Step 2: Run tests — expect FAIL**

In Xcode: `Product → Test` (or `Cmd+U`).

Expected: `ConfigurationTests` fails with "Type 'Configuration' has no member...".

- [ ] **Step 3: Create Configuration.swift**

```swift
import Foundation

enum Configuration {
    static let supabaseURL: String = {
        guard let value = Bundle.main.infoDictionary?["SUPABASE_URL"] as? String, !value.isEmpty else {
            fatalError("SUPABASE_URL not set. Add it to Secrets.xcconfig.")
        }
        return value
    }()

    static let supabaseAnonKey: String = {
        guard let value = Bundle.main.infoDictionary?["SUPABASE_ANON_KEY"] as? String, !value.isEmpty else {
            fatalError("SUPABASE_ANON_KEY not set. Add it to Secrets.xcconfig.")
        }
        return value
    }()

    static let stripePublishableKey: String = {
        guard let value = Bundle.main.infoDictionary?["STRIPE_PUBLISHABLE_KEY"] as? String, !value.isEmpty else {
            fatalError("STRIPE_PUBLISHABLE_KEY not set. Add it to Secrets.xcconfig.")
        }
        return value
    }()
}
```

- [ ] **Step 4: Run tests — expect PASS**

`Cmd+U`. Expected: all 3 `ConfigurationTests` pass.

- [ ] **Step 5: Commit**

```bash
cd ~/Documents/Claude/gettangible
git add ios/TangibleApp/TangibleApp/Configuration.swift
git add ios/TangibleApp/TangibleAppTests/ConfigurationTests.swift
git add .gitignore
git commit -m "feat(ios): add Configuration with xcconfig secrets"
```

---

## Task 6: Data models

**Files:**
- Create: `ios/TangibleApp/TangibleApp/Models/Book.swift`
- Create: `ios/TangibleApp/TangibleApp/Models/Order.swift`
- Create: `ios/TangibleApp/TangibleApp/Models/UserProfile.swift`
- Create: `ios/TangibleApp/TangibleApp/Models/BasketItem.swift`
- Create: `ios/TangibleApp/TangibleAppTests/ModelTests.swift`

- [ ] **Step 1: Write the failing test**

Create `ios/TangibleApp/TangibleAppTests/ModelTests.swift`:

```swift
import XCTest
@testable import TangibleApp

final class ModelTests: XCTestCase {
    func testBookCodableRoundTrip() throws {
        let json = """
        {
            "id": "book-1",
            "user_id": "user-1",
            "title": "Our Trip",
            "cover_photo": null,
            "status": "draft",
            "paper_finish": "matte",
            "style": "classic",
            "gift_note": null,
            "share_link": null,
            "ai_prompt": null,
            "created_at": "2026-04-21T10:00:00Z",
            "updated_at": "2026-04-21T10:00:00Z",
            "ordered_at": null
        }
        """.data(using: .utf8)!

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        decoder.dateDecodingStrategy = .iso8601

        let book = try decoder.decode(Book.self, from: json)
        XCTAssertEqual(book.id, "book-1")
        XCTAssertEqual(book.title, "Our Trip")
        XCTAssertEqual(book.status, .draft)
        XCTAssertEqual(book.paperFinish, .matte)
        XCTAssertEqual(book.style, .classic)
    }

    func testOrderCodableRoundTrip() throws {
        let json = """
        {
            "id": "order-1",
            "user_id": "user-1",
            "book_id": "book-1",
            "book_title": "Our Trip",
            "page_count": 40,
            "price_per_page": 0.75,
            "delivery_fee": 5.99,
            "total": 35.99,
            "status": "processing",
            "tracking_number": null,
            "estimated_delivery": null,
            "ordered_at": "2026-04-21T10:00:00Z",
            "prodigi_order_id": null,
            "pdf_url": null,
            "shipping_name": null,
            "shipping_address": null
        }
        """.data(using: .utf8)!

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        decoder.dateDecodingStrategy = .iso8601

        let order = try decoder.decode(Order.self, from: json)
        XCTAssertEqual(order.id, "order-1")
        XCTAssertEqual(order.total, 35.99, accuracy: 0.001)
        XCTAssertEqual(order.status, .processing)
    }

    func testBasketItemTotalCalculation() {
        let book = Book(
            id: "b1", userId: "u1", title: "Test",
            coverPhoto: nil, status: .draft, paperFinish: .matte,
            style: .classic, giftNote: nil, shareLink: nil, aiPrompt: nil,
            createdAt: Date(), updatedAt: Date(), orderedAt: nil
        )
        let item = BasketItem(id: "i1", book: book, pageCount: 40, pricePerPage: 0.75, deliveryFee: 5.99)
        XCTAssertEqual(item.total, 35.99, accuracy: 0.001)
    }
}
```

- [ ] **Step 2: Run tests — expect FAIL**

`Cmd+U`. Expected: FAIL with "Cannot find type 'Book' in scope".

- [ ] **Step 3: Create Models/Book.swift**

Create the folder `Models/` inside `TangibleApp/` in Xcode (right-click → New Group), then create this file:

```swift
import Foundation

struct Book: Identifiable, Codable, Equatable {
    let id: String
    let userId: String
    var title: String
    var coverPhoto: String?
    var status: BookStatus
    var paperFinish: PaperFinish
    var style: BookStyle
    var giftNote: String?
    var shareLink: String?
    var aiPrompt: String?
    let createdAt: Date
    var updatedAt: Date
    var orderedAt: Date?

    enum BookStatus: String, Codable {
        case draft, completed, ordered
    }

    enum PaperFinish: String, Codable {
        case matte, glossy, layflat
    }

    enum BookStyle: String, Codable {
        case classic, baby, yearbook, wedding, travel, minimal
    }
}

struct BookPage: Identifiable, Codable, Equatable {
    let id: String
    let projectId: String
    var layout: PageLayout
    var caption: String?
    var position: Int
    let createdAt: Date

    enum PageLayout: String, Codable {
        case oneUp = "1-up"
        case twoUp = "2-up"
        case threeUp = "3-up"
    }
}

struct BookPhoto: Identifiable, Codable, Equatable {
    let id: String
    let pageId: String
    let projectId: String
    var url: String
    var storagePath: String?
    var isLowRes: Bool
    var isDuplicate: Bool
    var position: Int
    var phAssetLocalIdentifier: String?
    let createdAt: Date
}
```

- [ ] **Step 4: Create Models/Order.swift**

```swift
import Foundation

struct Order: Identifiable, Codable, Equatable {
    let id: String
    let userId: String
    let bookId: String
    let bookTitle: String
    let pageCount: Int
    let pricePerPage: Double
    let deliveryFee: Double
    let total: Double
    var status: OrderStatus
    var trackingNumber: String?
    var estimatedDelivery: Date?
    let orderedAt: Date
    var prodigiOrderId: String?
    var pdfUrl: String?
    var shippingName: String?
    var shippingAddress: [String: String]?

    enum OrderStatus: String, Codable {
        case processing, printed, shipped, delivered
    }
}
```

- [ ] **Step 5: Create Models/UserProfile.swift**

```swift
import Foundation

struct UserProfile: Identifiable, Codable, Equatable {
    let id: String
    var name: String?
    var email: String?
    var avatarUrl: String?
    let createdAt: Date
}
```

- [ ] **Step 6: Create Models/BasketItem.swift**

```swift
import Foundation

struct BasketItem: Identifiable {
    let id: String
    let book: Book
    let pageCount: Int
    let pricePerPage: Double
    let deliveryFee: Double

    var total: Double { Double(pageCount) * pricePerPage + deliveryFee }
}
```

- [ ] **Step 7: Run tests — expect PASS**

`Cmd+U`. Expected: all `ModelTests` pass.

- [ ] **Step 8: Commit**

```bash
git add ios/TangibleApp/TangibleApp/Models/
git add ios/TangibleApp/TangibleAppTests/ModelTests.swift
git commit -m "feat(ios): add Book, Order, UserProfile, BasketItem models"
```

---

## Task 7: AppState

**Files:**
- Create: `ios/TangibleApp/TangibleApp/AppState.swift`
- Create: `ios/TangibleApp/TangibleAppTests/AppStateTests.swift`

- [ ] **Step 1: Write the failing test**

Create `ios/TangibleApp/TangibleAppTests/AppStateTests.swift`:

```swift
import XCTest
import Supabase
@testable import TangibleApp

final class AppStateTests: XCTestCase {
    func testInitialStateIsUnauthenticated() {
        let state = AppState()
        XCTAssertNil(state.session)
        XCTAssertFalse(state.isAuthenticated)
        XCTAssertNil(state.activeBook)
        XCTAssertTrue(state.basket.isEmpty)
    }

    func testAddToBasket() {
        let state = AppState()
        let book = Book(
            id: "b1", userId: "u1", title: "Test",
            coverPhoto: nil, status: .draft, paperFinish: .matte,
            style: .classic, giftNote: nil, shareLink: nil, aiPrompt: nil,
            createdAt: Date(), updatedAt: Date(), orderedAt: nil
        )
        let item = BasketItem(id: "i1", book: book, pageCount: 40, pricePerPage: 0.75, deliveryFee: 5.99)
        state.basket.append(item)
        XCTAssertEqual(state.basket.count, 1)
    }

    func testClearBasket() {
        let state = AppState()
        let book = Book(
            id: "b1", userId: "u1", title: "Test",
            coverPhoto: nil, status: .draft, paperFinish: .matte,
            style: .classic, giftNote: nil, shareLink: nil, aiPrompt: nil,
            createdAt: Date(), updatedAt: Date(), orderedAt: nil
        )
        state.basket.append(BasketItem(id: "i1", book: book, pageCount: 40, pricePerPage: 0.75, deliveryFee: 5.99))
        state.basket.removeAll()
        XCTAssertTrue(state.basket.isEmpty)
    }
}
```

- [ ] **Step 2: Run tests — expect FAIL**

`Cmd+U`. Expected: FAIL with "Cannot find type 'AppState' in scope".

- [ ] **Step 3: Create AppState.swift**

```swift
import Observation
import Supabase

@Observable
final class AppState {
    var session: Session?
    var activeBook: Book?
    var basket: [BasketItem] = []

    var isAuthenticated: Bool { session != nil }
}
```

- [ ] **Step 4: Run tests — expect PASS**

`Cmd+U`. Expected: all `AppStateTests` pass.

- [ ] **Step 5: Commit**

```bash
git add ios/TangibleApp/TangibleApp/AppState.swift
git add ios/TangibleApp/TangibleAppTests/AppStateTests.swift
git commit -m "feat(ios): add AppState observable"
```

---

## Task 8: SupabaseService

**Files:**
- Create: `ios/TangibleApp/TangibleApp/Services/SupabaseService.swift`
- Create: `ios/TangibleApp/TangibleAppTests/SupabaseServiceTests.swift`

This service handles the shared `SupabaseClient` instance and all auth operations.

- [ ] **Step 1: Write the failing test**

Create `ios/TangibleApp/TangibleAppTests/SupabaseServiceTests.swift`:

```swift
import XCTest
@testable import TangibleApp

final class SupabaseServiceTests: XCTestCase {
    func testSharedInstanceExists() {
        let service = SupabaseService.shared
        XCTAssertNotNil(service)
    }

    func testClientIsInitialised() {
        let service = SupabaseService.shared
        XCTAssertNotNil(service.client)
    }
}
```

- [ ] **Step 2: Run tests — expect FAIL**

`Cmd+U`. Expected: FAIL with "Cannot find type 'SupabaseService' in scope".

- [ ] **Step 3: Create Services/SupabaseService.swift**

Create the folder `Services/` inside `TangibleApp/` in Xcode, then:

```swift
import Foundation
import Supabase
import AuthenticationServices

final class SupabaseService: NSObject {
    static let shared = SupabaseService()

    let client: SupabaseClient

    private override init() {
        client = SupabaseClient(
            supabaseURL: URL(string: Configuration.supabaseURL)!,
            supabaseKey: Configuration.supabaseAnonKey
        )
        super.init()
    }

    // MARK: - Auth

    func currentSession() async -> Session? {
        try? await client.auth.session
    }

    func onAuthStateChange(_ handler: @escaping (AuthChangeEvent, Session?) -> Void) async {
        for await (event, session) in client.auth.authStateChanges {
            handler(event, session)
        }
    }

    func signInWithApple(idToken: String, nonce: String) async throws {
        try await client.auth.signInWithIdToken(
            credentials: .init(provider: .apple, idToken: idToken, nonce: nonce)
        )
    }

    func signInWithGoogle() async throws {
        try await client.auth.signInWithOAuth(
            provider: .google,
            redirectTo: URL(string: "com.vikramaditya.tangible://auth/callback")
        )
    }

    func signOut() async throws {
        try await client.auth.signOut()
    }

    // MARK: - Profile

    func upsertProfile(userId: String, name: String?, email: String?) async throws {
        try await client
            .from("profiles")
            .upsert(["id": userId, "name": name as Any, "email": email as Any])
            .execute()
    }

    func fetchProfile(userId: String) async throws -> UserProfile {
        let response: UserProfile = try await client
            .from("profiles")
            .select()
            .eq("id", value: userId)
            .single()
            .execute()
            .value
        return response
    }
}
```

- [ ] **Step 4: Run tests — expect PASS**

`Cmd+U`. Expected: `SupabaseServiceTests` passes.

- [ ] **Step 5: Commit**

```bash
git add ios/TangibleApp/TangibleApp/Services/SupabaseService.swift
git add ios/TangibleApp/TangibleAppTests/SupabaseServiceTests.swift
git commit -m "feat(ios): add SupabaseService with Apple/Google auth"
```

---

## Task 9: PhotoKitService and StripeService stubs

**Files:**
- Create: `ios/TangibleApp/TangibleApp/Services/PhotoKitService.swift`
- Create: `ios/TangibleApp/TangibleApp/Services/StripeService.swift`

These are stubs — the interfaces are defined now so ViewModels can reference them, but the full implementations come in Phase 3.

- [ ] **Step 1: Create Services/PhotoKitService.swift**

```swift
import Foundation
import Photos
import PhotosUI

final class PhotoKitService {
    static let shared = PhotoKitService()
    private init() {}

    // Phase 3 implements this fully.
    // Returns PHAsset local identifiers for selected photos.
    func requestPhotos() async throws -> [PHAsset] {
        // Placeholder — Phase 3 implementation
        return []
    }

    func fetchImage(for asset: PHAsset, targetSize: CGSize) async -> UIImage? {
        // Placeholder — Phase 3 implementation
        return nil
    }
}
```

- [ ] **Step 2: Create Services/StripeService.swift**

```swift
import Foundation
import StripePaymentSheet

final class StripeService {
    static let shared = StripeService()
    private init() {
        StripeAPI.defaultPublishableKey = Configuration.stripePublishableKey
    }

    // Phase 3 implements this fully.
    // clientSecret comes from the Supabase Edge Function.
    func presentPaymentSheet(clientSecret: String, from viewController: UIViewController) async throws {
        // Placeholder — Phase 3 implementation
        throw StripeServiceError.notImplemented
    }

    enum StripeServiceError: Error {
        case notImplemented
    }
}
```

- [ ] **Step 3: Run tests — expect PASS (no new tests needed for stubs)**

`Cmd+U`. Verify no regressions.

- [ ] **Step 4: Commit**

```bash
git add ios/TangibleApp/TangibleApp/Services/PhotoKitService.swift
git add ios/TangibleApp/TangibleApp/Services/StripeService.swift
git commit -m "feat(ios): add PhotoKitService and StripeService stubs"
```

---

## Task 10: TabView shell with placeholder screens

**Files:**
- Create: `ios/TangibleApp/TangibleApp/Views/Main/MainTabView.swift`
- Create: `ios/TangibleApp/TangibleApp/Views/Main/HomeView.swift`
- Create: `ios/TangibleApp/TangibleApp/Views/Main/MyBooksView.swift`
- Create: `ios/TangibleApp/TangibleApp/Views/Main/CreateView.swift`
- Create: `ios/TangibleApp/TangibleApp/Views/Main/AccountView.swift`

Create the folder `Views/Main/` in Xcode before creating these files.

- [ ] **Step 1: Create Views/Main/HomeView.swift**

```swift
import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            Text("Home — coming in Phase 4")
                .navigationTitle("Home")
        }
    }
}
```

- [ ] **Step 2: Create Views/Main/MyBooksView.swift**

```swift
import SwiftUI

struct MyBooksView: View {
    var body: some View {
        NavigationStack {
            Text("My Books — coming in Phase 4")
                .navigationTitle("My Books")
        }
    }
}
```

- [ ] **Step 3: Create Views/Main/CreateView.swift**

```swift
import SwiftUI

struct CreateView: View {
    var body: some View {
        NavigationStack {
            Text("Create — coming in Phase 3")
                .navigationTitle("Create")
        }
    }
}
```

- [ ] **Step 4: Create Views/Main/AccountView.swift**

```swift
import SwiftUI

struct AccountView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("Account — coming in Phase 4")
                Button("Sign Out") {
                    Task { try? await SupabaseService.shared.signOut() }
                }
                .foregroundStyle(.red)
            }
            .navigationTitle("Account")
        }
    }
}
```

- [ ] **Step 5: Create Views/Main/MainTabView.swift**

```swift
import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Home", systemImage: "house") }

            CreateView()
                .tabItem { Label("Create", systemImage: "plus.circle") }

            MyBooksView()
                .tabItem { Label("My Books", systemImage: "books.vertical") }

            AccountView()
                .tabItem { Label("Account", systemImage: "person.circle") }
        }
        .tint(Color(hex: "#f8961e"))
    }
}
```

- [ ] **Step 6: Add Color hex helper**

Create `ios/TangibleApp/TangibleApp/Extensions/Color+Hex.swift`:

```swift
import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: .alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}
```

- [ ] **Step 7: Run tests — expect PASS**

`Cmd+U`. No regressions.

- [ ] **Step 8: Commit**

```bash
git add ios/TangibleApp/TangibleApp/Views/
git add ios/TangibleApp/TangibleApp/Extensions/
git commit -m "feat(ios): add TabView shell with 4 placeholder screens"
```

---

## Task 11: Sign In screen

**Files:**
- Create: `ios/TangibleApp/TangibleApp/Views/Auth/SignInView.swift`

This is the minimal sign-in screen needed to verify auth works end-to-end. Visual polish comes in Phase 2.

Create the folder `Views/Auth/` in Xcode, then:

- [ ] **Step 1: Create Views/Auth/SignInView.swift**

```swift
import SwiftUI
import AuthenticationServices

struct SignInView: View {
    @Environment(AppState.self) private var appState
    @State private var errorMessage: String?

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            Text("Tangible")
                .font(.largeTitle.bold())
                .foregroundStyle(Color(hex: "#577590"))

            Text("Turn your photos into beautiful books.")
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Spacer()

            VStack(spacing: 16) {
                SignInWithAppleButton(.signIn) { request in
                    request.requestedScopes = [.fullName, .email]
                } onCompletion: { result in
                    handleAppleSignIn(result)
                }
                .frame(height: 50)
                .cornerRadius(10)

                Button {
                    Task { try? await SupabaseService.shared.signInWithGoogle() }
                } label: {
                    HStack {
                        Image(systemName: "globe")
                        Text("Sign in with Google")
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(Color(hex: "#577590"))
                    .foregroundStyle(.white)
                    .cornerRadius(10)
                }

                if let error = errorMessage {
                    Text(error)
                        .foregroundStyle(.red)
                        .font(.caption)
                }
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 48)
        }
    }

    private func handleAppleSignIn(_ result: Result<ASAuthorization, Error>) {
        switch result {
        case .success(let auth):
            guard
                let credential = auth.credential as? ASAuthorizationAppleIDCredential,
                let idTokenData = credential.identityToken,
                let idToken = String(data: idTokenData, encoding: .utf8),
                let nonce = AppleSignInNonce.current
            else {
                errorMessage = "Apple sign-in failed. Please try again."
                return
            }
            Task {
                do {
                    try await SupabaseService.shared.signInWithApple(idToken: idToken, nonce: nonce)
                } catch {
                    errorMessage = error.localizedDescription
                }
            }
        case .failure(let error):
            errorMessage = error.localizedDescription
        }
    }
}
```

- [ ] **Step 2: Create nonce helper for Apple Sign In**

Apple Sign In requires a cryptographic nonce to prevent replay attacks. Create `ios/TangibleApp/TangibleApp/Views/Auth/AppleSignInNonce.swift`:

```swift
import CryptoKit
import Foundation

enum AppleSignInNonce {
    private(set) static var current: String?

    static func generate() -> String {
        let rawNonce = randomNonceString()
        current = rawNonce
        return sha256(rawNonce)
    }

    private static func randomNonceString(length: Int = 32) -> String {
        precondition(length > 0)
        var randomBytes = [UInt8](repeating: 0, count: length)
        _ = SecRandomCopyBytes(kSecRandomDefault, randomBytes.count, &randomBytes)
        return randomBytes.map { String(format: "%02x", $0) }.joined()
    }

    private static func sha256(_ input: String) -> String {
        let inputData = Data(input.utf8)
        let hashed = SHA256.hash(data: inputData)
        return hashed.compactMap { String(format: "%02x", $0) }.joined()
    }
}
```

- [ ] **Step 3: Update SignInView to include nonce in Apple request**

Update the `SignInWithAppleButton` request handler in `SignInView.swift`:

```swift
SignInWithAppleButton(.signIn) { request in
    request.requestedScopes = [.fullName, .email]
    request.nonce = AppleSignInNonce.generate()
} onCompletion: { result in
    handleAppleSignIn(result)
}
```

- [ ] **Step 4: Run tests — expect PASS**

`Cmd+U`. No regressions.

- [ ] **Step 5: Commit**

```bash
git add ios/TangibleApp/TangibleApp/Views/Auth/
git commit -m "feat(ios): add SignInView with Apple and Google sign-in"
```

---

## Task 12: App root — wire auth gate

**Files:**
- Modify: `ios/TangibleApp/TangibleApp/TangibleApp.swift`

The app entry point injects `AppState` and shows `SignInView` if the user is logged out, `MainTabView` if logged in. It also listens for Supabase auth state changes to keep `AppState.session` current.

- [ ] **Step 1: Update TangibleApp.swift**

Replace the entire contents of the auto-generated `TangibleApp.swift` with:

```swift
import SwiftUI

@main
struct TangibleApp: App {
    @State private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(appState)
                .task { await listenForAuthChanges() }
        }
    }

    private func listenForAuthChanges() async {
        // Restore existing session on launch
        if let session = await SupabaseService.shared.currentSession() {
            appState.session = session
        }

        // Listen for sign in / sign out events
        await SupabaseService.shared.onAuthStateChange { event, session in
            Task { @MainActor in
                appState.session = session
            }
        }
    }
}

struct ContentView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        if appState.isAuthenticated {
            MainTabView()
        } else {
            SignInView()
        }
    }
}
```

- [ ] **Step 2: Build the project**

In Xcode: `Product → Build` (`Cmd+B`).

Expected: Build succeeds with no errors.

- [ ] **Step 3: Run in simulator**

Select an iPhone 15 simulator in Xcode → `Product → Run` (`Cmd+R`).

Expected: The sign-in screen appears showing "Tangible", a Sign in with Apple button, and a Sign in with Google button.

- [ ] **Step 4: Test Apple Sign In in simulator**

Tap "Sign in with Apple". Follow the prompts. After signing in, the TabView should appear with Home / Create / My Books / Account tabs.

Tap Account → tap Sign Out. The sign-in screen should reappear.

- [ ] **Step 5: Commit**

```bash
git add ios/TangibleApp/TangibleApp/TangibleApp.swift
git commit -m "feat(ios): wire auth gate — SignInView ↔ MainTabView"
```

---

## Task 13: Add URL scheme for OAuth callback

**Files:**
- Modify: `ios/TangibleApp/TangibleApp/Info.plist`

Without this, the OAuth redirect after Google sign-in won't return to the app.

- [ ] **Step 1: Add URL scheme to Info.plist**

Open `Info.plist` in Xcode as source code and add inside the outermost `<dict>`:

```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleURLName</key>
        <string>com.vikramaditya.tangible</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>com.vikramaditya.tangible</string>
        </array>
    </dict>
</array>
```

- [ ] **Step 2: Handle the URL callback in TangibleApp.swift**

Add the `.onOpenURL` modifier inside `ContentView` in `TangibleApp.swift`:

```swift
struct ContentView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        Group {
            if appState.isAuthenticated {
                MainTabView()
            } else {
                SignInView()
            }
        }
        .onOpenURL { url in
            Task {
                try? await SupabaseService.shared.client.auth.session(from: url)
            }
        }
    }
}
```

- [ ] **Step 3: Build — expect success**

`Cmd+B`. No errors.

- [ ] **Step 4: Commit**

```bash
git add ios/TangibleApp/TangibleApp/Info.plist
git add ios/TangibleApp/TangibleApp/TangibleApp.swift
git commit -m "feat(ios): add URL scheme for OAuth callback handling"
```

---

## Task 14: Run full test suite and push branch

- [ ] **Step 1: Run all tests**

`Cmd+U`. Expected: all tests pass.

- [ ] **Step 2: Verify simulator flow end-to-end**

Run the app in simulator (`Cmd+R`).
1. Sign-in screen appears ✓
2. Tap Sign in with Apple → complete auth → TabView appears ✓
3. Tap Account → Sign Out → sign-in screen returns ✓

- [ ] **Step 3: Push branch**

```bash
cd ~/Documents/Claude/gettangible
git push -u origin ios-native-rewrite
```

- [ ] **Step 4: Update CLAUDE.md**

Add a note at the top of the "Key Decisions" section in `CLAUDE.md`:

```
- **iOS native rewrite in progress** on branch `ios-native-rewrite`. New SwiftUI project at `ios/TangibleApp/`. Do not modify `src/` or the Capacitor app while this rewrite is in progress.
```

```bash
git add CLAUDE.md
git commit -m "docs: note iOS native rewrite in progress on ios-native-rewrite branch"
git push
```

---

## Phase 1 Complete

Phase 1 delivers:
- SwiftUI Xcode project at `ios/TangibleApp/`
- Supabase auth working (Apple Sign In native, Google OAuth via browser)
- `AppState` observable at app root
- Three services: `SupabaseService` (full auth), `PhotoKitService` (stub), `StripeService` (stub)
- TabView shell with 4 placeholder screens
- All unit tests passing

**Next:** Phase 2 — Auth & Onboarding (`SplashView`, `OnboardingView`, full-polish `SignInSheet`)
Write the Phase 2 plan by invoking `superpowers:writing-plans` against spec `docs/superpowers/specs/2026-04-21-ios-native-rewrite-design.md`.
