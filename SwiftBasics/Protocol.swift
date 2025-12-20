//
//  Protocol.swift
//  SwiftBasics
//
//  Created by kite1412 on 20/12/25.
//

private protocol Repository {
    associatedtype Data
    
    func getAll() -> [Data]
    func insert(_ data: Data) -> Data
    func remove(_ data: Data) -> Bool
}

class StringRepository: Repository {
    private var strings = [String]()
    
    func getAll() -> [String] { strings }
    
    func insert(_ data: String) -> String {
        strings.append(data)
        return data
    }
    
    func remove(_ data: String) -> Bool {
        if let index = strings.firstIndex(where: { s in s == data }) {
            strings.remove(at: index)
            return true
        }
        return false
    }
}
