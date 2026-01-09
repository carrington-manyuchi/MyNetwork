//
//  APICallService.swift
//  MyNetwork
//
//  Created by Manyuchi, Carrington C on 2025/06/17.
//func call<T: Decodable>(_ request: URLRequest, decode: @escaping (Data) throws -> T) async throws -> T
//

import Foundation

protocol APICallService {
    func fetchResources<T: Decodable>(url: URL) async -> Result<T, APIError>
    func postResources<T: Decodable>(url: URL, body: Data?) async -> Result<T, APIError>
}

extension APICallService {
    
    func fetchResources<T: Decodable>(url: URL) async -> Result<T, APIError> {
        guard let urlComponents = URLComponents(url: url, resolvingAgainstBaseURL: true),
              let finalURL = urlComponents.url else {
            return .failure(.invalidURL)
        }

        let reachability = Reachability()
        if !reachability.isInternetAvailable {
            return .failure(.networkError)
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: finalURL)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  (200..<299).contains(httpResponse.statusCode) else {
                return .failure(.requestFailed)
            }

            let decoder = JSONDecoder()
            let value = try decoder.decode(T.self, from: data)
            
            return .success(value)
        } catch {
            return .failure(.requestFailed)
        }
    }

    func postResources<T: Decodable>(url: URL, body: Data?) async -> Result<T, APIError> {
        let reachability = Reachability()
        if !reachability.isInternetAvailable {
            return .failure(.networkError)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = body
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        do {
            let (data, response) = try await URLSession.shared.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse,
                  (200..<299).contains(httpResponse.statusCode) else {
                return .failure(.requestFailed)
            }

            let decoder = JSONDecoder()
            let value = try decoder.decode(T.self, from: data)

            return .success(value)
        } catch {
            return .failure(.requestFailed)
        }
    }
}

