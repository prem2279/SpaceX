//
//  MockNetworkManager.swift
//  SpaceX
//
//  Created by Prem Kumar Gundu on 6/10/26.
//

final class MockNetworkManager: Sendable, NetworkProtocol{
    static let sharedInstance = MockNetworkManager()
    
    private init(){}
    
    func getRocketInfo(for url: String) -> [Rocket]?{
        //TODO: Need to implement the actual API
        
        return loadRocketData()
    }
}
