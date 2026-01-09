//
//  LoginView.swift
//  MyNetwork
//
//  Created by Manyuchi, Carrington C on 2025/06/17.
//

import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel = LoginViewModel(service: ServiceCalls())

    @State private var username = ""
    @State private var password = ""

    var body: some View {
        NavigationStack {
            VStack {
                TextField("Email", text: $username)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                SecureField("Password", text: $password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                Button("Login") {
                    Task {
                        await viewModel.login(username: username, password: password)
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.isLoading)

                if viewModel.isLoading {
                    ProgressView("Logging in...")
                }

                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                }
            }
            .padding()
            .navigationDestination(isPresented: $viewModel.isAuthenticated) {
                HomeView()
            }
        }
    }
}




#Preview {
    LoginView()
}
