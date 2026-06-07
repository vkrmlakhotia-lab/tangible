import SwiftUI

final class AppRouter: ObservableObject {
    @Published var hasCompletedOnboarding: Bool {
        didSet { UserDefaults.standard.set(hasCompletedOnboarding, forKey: "onboardingDone") }
    }
    @Published var selectedTab: Int = 0
    @Published var currentBook: Book? = MockData.italyBook
    @Published var showAuth: Bool = false
    @Published var showEditor: Bool = false
    @Published var showReview: Bool = false

    init() {
        self.hasCompletedOnboarding = UserDefaults.standard.bool(forKey: "onboardingDone")
    }

    func completeOnboarding() { hasCompletedOnboarding = true }
    func resetOnboarding() { hasCompletedOnboarding = false }
}
