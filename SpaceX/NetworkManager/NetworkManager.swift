//
//  NetworkManager.swift
//  SpaceX
//
//  Created by Prem Kumar Gundu on 6/10/26.
//

protocol NetworkProtocol{
    func getRocketInfo(for url: String) -> [Rocket]?
}

final class NetworkManager: Sendable, NetworkProtocol{
    static let sharedInstance = NetworkManager()
    
    private init(){}
    
    func getRocketInfo(for url: String) -> [Rocket]?{
        //TODO: Need to implement the actual API
        
        return nil
    }
}

func parseData(){
    //TODO: Need to implement that
}
