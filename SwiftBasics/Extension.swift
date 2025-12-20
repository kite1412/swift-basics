//
//  Extension.swift
//  SwiftBasics
//
//  Created by kite1412 on 20/12/25.
//

class Scheduler {}

extension Scheduler {
    func scheduleIn10Minutes(_ operation: () throws -> Bool) rethrows -> Bool {
        try operation()
    }
}
