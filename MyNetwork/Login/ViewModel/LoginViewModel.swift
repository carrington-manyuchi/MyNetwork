//
//  LoginViewModel.swift
//  MyNetwork
//
//  Created by Manyuchi, Carrington C on 2025/06/17.
//

import Foundation

class LoginViewModel: ObservableObject {
    private let service: ServiceCallsProtocol

    @Published var login: Login? = nil
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var isAuthenticated: Bool = false  // NEW

    init(service: ServiceCallsProtocol) {
        self.service = service
    }

    func login(username: String, password: String) async {
        DispatchQueue.main.async {
            self.isLoading = true
        }

        let result = await service.login(username: username, password: password)

        DispatchQueue.main.async {
            self.isLoading = false
            switch result {
            case .success(let loginData):
                self.login = loginData
                self.isAuthenticated = true  // Trigger navigation
            case .failure(let error):
                self.errorMessage = error.message
            }
        }
    }
}

