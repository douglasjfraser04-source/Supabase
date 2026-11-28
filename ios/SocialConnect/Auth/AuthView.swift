import SwiftUI

struct AuthView: View {
    @StateObject private var viewModel = AuthViewModel()
    @State private var isSignUp = false

    var body: some View {
        VStack(spacing: 16) {
            Text("SocialConnect").font(.largeTitle).bold()
            TextField("Email", text: $viewModel.email)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.emailAddress)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
            SecureField("Password", text: $viewModel.password)
                .textFieldStyle(.roundedBorder)
            if isSignUp {
                TextField("Username", text: $viewModel.username)
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                TextField("Display name", text: $viewModel.displayName)
                    .textFieldStyle(.roundedBorder)
            }
            if let error = viewModel.errorMessage {
                Text(error).foregroundStyle(.red).font(.footnote)
            }
            Button(isSignUp ? "Sign up" : "Log in") {
                Task { isSignUp ? await viewModel.signUp() : await viewModel.signIn() }
            }
            .buttonStyle(.borderedProminent)
            .disabled(viewModel.isLoading)
            Button(isSignUp ? "Already have an account? Log in" : "New here? Sign up") {
                isSignUp.toggle()
            }
            .font(.footnote)
        }
        .padding()
        .onOpenURL { url in Task { await viewModel.handleDeepLink(url) } }
    }
}

#Preview { AuthView() }
