import SwiftUI

// MARK: - Book Hashable Conformance

extension Book: Hashable {
    static func == (lhs: Book, rhs: Book) -> Bool {
        lhs.id == rhs.id
    }
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

// MARK: - App Entry

@main
struct TangibleApp: App {
    @StateObject var router = AppRouter()

    var body: some Scene {
        WindowGroup {
            AppRootView()
                .environmentObject(router)
        }
    }
}

// MARK: - Root View

struct AppRootView: View {
    @EnvironmentObject var router: AppRouter

    var body: some View {
        if !router.hasCompletedOnboarding {
            OnboardingFlowView()
        } else {
            MainTabView()
        }
    }
}

// MARK: - Onboarding Flow

struct OnboardingFlowView: View {
    @EnvironmentObject var router: AppRouter
    @State var step: Int = 0

    var body: some View {
        switch step {
        case 0:
            OnbWelcomeView(onNext: { step = 1 })
        case 1:
            OnbPermissionView(
                onAllow: { step = 2 },
                onLimited: { step = 2 },
                onDeny: { step = 0 }
            )
        case 2:
            OnbPhotoOptionsView(onNext: { step = 3 })
        case 3:
            OnbIndexingView(onNext: { step = 4 })
        case 4:
            OnbDoneView(onSelectBook: { _ in router.completeOnboarding() })
        default:
            OnbWelcomeView(onNext: { step = 1 })
        }
    }
}

// MARK: - Main Tab View

struct MainTabView: View {
    @EnvironmentObject var router: AppRouter
    @State var selectedTab = 0
    @State var editorPath: [Book] = []
    @State var reviewActive = false

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack(path: $editorPath) {
                DashSectionedView(onOpenBook: { book in
                    router.currentBook = book
                    editorPath = [book]
                })
                .navigationDestination(for: Book.self) { _ in
                    EditorContinuousView(
                        onBack: { editorPath.removeAll() },
                        onSave: { reviewActive = true }
                    )
                }
            }
            .tabItem { Label("Books", systemImage: "books.vertical") }
            .tag(0)

            DashBookshelfView()
                .tabItem { Label("Shelf", systemImage: "archivebox") }
                .tag(1)
        }
        .sheet(isPresented: $reviewActive) {
            ReviewCheckoutFlowView(onDone: {
                reviewActive = false
                editorPath.removeAll()
            })
        }
    }
}

// MARK: - Review + Checkout Flow

struct ReviewCheckoutFlowView: View {
    @State var step: Int = 0
    var onDone: () -> Void = {}

    var body: some View {
        NavigationStack {
            switch step {
            case 0:
                ReviewMixedView(
                    onBack: { onDone() },
                    onCheckout: { step = 1 }
                )
            case 1:
                CheckoutExpressView(
                    onBack: { step = 0 },
                    onPlaceOrder: { step = 4 }
                )
            case 2:
                CheckoutManualView(
                    onBack: { step = 1 },
                    onContinue: { step = 3 }
                )
            case 3:
                CheckoutFinalReviewView(
                    onBack: { step = 2 },
                    onPlace: { step = 4 }
                )
            case 4:
                CheckoutPlacingView(onSuccess: { step = 5 })
            case 5:
                CheckoutSuccessView(
                    onTrack: {},
                    onNewBook: { onDone() }
                )
            default:
                ReviewMixedView(
                    onBack: { onDone() },
                    onCheckout: { step = 1 }
                )
            }
        }
    }
}
