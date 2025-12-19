//
//  Class.swift
//  SwiftBasics
//
//  Created by kite1412 on 20/12/25.
//

class UserRepository {
    private var users: [User] = []
    
    // basically the constructor, can have multiple constructors with different parameters
    init(defaultUsers: [User]) {
        users = defaultUsers
    }
    
    func getUsers() -> [User] {
        return users
    }
    
    // <external name>(optional) <internal name>: <data type>
    func addUser(_ user: User) {
        users.append(user)
    }
    
    func removeUser(withEmail: String) -> Bool {
        if let index = users.firstIndex(where: { $0.email == withEmail }) {
            users.remove(at: index)
            return true
        }
        return false
    }
}
