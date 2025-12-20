//
//  Closure.swift
//  SwiftBasics
//
//  Created by kite1412 on 20/12/25.
//

let concatenate: (String, String) -> String = { (s1, s2) in
    s1 + s2
}
// OR
let concatenate2 = { (s1: String, s2: String) in
    s1 + s2
}

func hof(closure: () -> Void) {
    closure()
}

func hof(data: String, closure: (String) -> Void) {
    closure(data)
}
