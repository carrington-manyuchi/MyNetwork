//
//  Reachability.swift
//  MyNetwork
//
//  Created by Manyuchi, Carrington C on 2025/06/17.
//

/// Monitors network status and checks internet availability in real time.
/// Continuously observes connectivity changes and updates accordingly.
/// Returns: `true` if the device has an active network connection, otherwise `false`
//
import Foundation
import Network

class Reachability: ObservableObject {
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue.global(qos: .background)

    @Published var isInternetAvailable: Bool = false

    init() {
        monitor.pathUpdateHandler = { [weak self] path in
            DispatchQueue.main.async {
                self?.isInternetAvailable = path.status == .satisfied
            }
        }
        monitor.start(queue: queue)
    }

    deinit {
        monitor.cancel()
    }
}


