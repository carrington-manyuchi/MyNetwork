//
//  ServiceCalls.swift
//  MyNetwork
//
//  Created by Manyuchi, Carrington C on 2025/06/17.
//

import Foundation

protocol ServiceCallsProtocol {
    func login(username: String, password: String) async -> Result<Login, APIError>
    func fetchEmployees() async -> Result<Employees, APIError>
    func fetchColors() async -> Result<UserColor, APIError>
    func updateUser(user: UserInfo) async -> Result<UserInfo, APIError>
}

class ServiceCalls: ServiceCallsProtocol, APICallService {
    
    func login(username: String, password: String) async -> Result<Login, APIError> {
        let url = URL(string: "https://reqres.in/api/login")!
        let userRequest = UserRequest(username: username, password: password)
        let requestData = try? JSONEncoder().encode(userRequest)
        
        return await postResources(url: url, body: requestData)
    }
    
    func fetchEmployees() async -> Result<Employees, APIError> {
        let url = URL(string: "https://reqres.in/api/users?page=1&per_page=12")!
        return await fetchResources(url: url)
    }
    
    func fetchColors() async -> Result<UserColor, APIError> {
        let url = URL(string: "https://reqres.in/api/unknown?per_page=12")!
        return await fetchResources(url: url)
    }
    
    func updateUser(user: UserInfo) async -> Result<UserInfo, APIError> {
        guard let url = URL(string: "https://reqres.in/api/users"),
              let requestBody = try? JSONEncoder().encode(user) else {
            return .failure(.invalidURL)
        }
        return await postResources(url: url, body: requestBody)
    }
}
