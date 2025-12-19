//
//  main.swift
//  SwiftBasics
//
//  Created by kite1412 on 19/12/25.
//

import Foundation

private func separator(_ label: String) {
    print("\n--- \(label) ---")
}

/* Func */
separator("Func")
sayHello()

/* Struct */
separator("Struct")
let user = User(name: "Kite", email: "kite@example.com")
var mutableUser = user
print(user)

// this will throw an error: user.name is defined with 'var', but user is defined with 'let'.
// user.name = "koite"

// it works just fine
mutableUser.name = "koite"
print(mutableUser)


/* Class */
separator("Class")
let repo = UserRepository(defaultUsers: [user])

repo.addUser(mutableUser)
// $0 for a single-parameter closure is similar to 'it' in kotlin
repo.getUsers().forEach {
    print($0)
}
repo.addUser(user)

// forEachIndexed in kotlin
for (index, user) in repo.getUsers().enumerated() {
    print("\(index): \(user)")
}

let removed = repo.removeUser(withEmail: "kite@example.com")
assert(removed)

/* Closure */
separator("Closure")
print(concatenate("Hell", "o"))
hof {
    print("a call from closure")
}
