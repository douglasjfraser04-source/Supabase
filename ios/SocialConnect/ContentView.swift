import SwiftUI

struct ContentView: View {
    @StateObject private var auth = AuthViewModel()

    var body: some View {
        Group {
            if auth.isSignedIn {
                TabView {
                    FeedView()
                        .tabItem { Label("Feed", systemImage: "house") }
                    ProfileView()
                        .tabItem { Label("Profile", systemImage: "person") }
                }
            } else {
                AuthView()
            }
        }
        .onOpenURL { url in Task { await auth.handleDeepLink(url) } }
    }
}

#Preview { ContentView() }
