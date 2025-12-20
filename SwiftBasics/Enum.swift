//
//  Enum.swift
//  SwiftBasics
//
//  Created by kite1412 on 20/12/25.
//

enum Result<Data> {
    case success(data: Data)
    case error(error: Error)
}
