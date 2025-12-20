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
hof(data: "World") {
    print($0)
}
hof {
    print("a call from closure")
}

/* Protocol */
separator("Protocol")
let stringRepo = StringRepository()

for i in 1...5 {
    _ = stringRepo.insert("data \(i)")
}

_ = stringRepo.remove("data 3")

stringRepo.getAll().forEach {
    print($0)
}

/* Extension */
let scheduler = Scheduler()
let operation = {
    return true
}
let errorOperation: () throws -> Bool = {
    throw NSError(domain: "main", code: 99)
}

assert(scheduler.scheduleIn10Minutes(operation))
assert((try? scheduler.scheduleIn10Minutes(errorOperation)) == nil)

/* Enum */
separator("Enum")
var res = Result.success(data: (payload: "data", code: 200))
res = .error(error: NSError(domain: "main", code: 400))

switch res {
case .success(let data):
    print("data: \(data)")
case .error(let err):
    print("error: \(err)")
}
