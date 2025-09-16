//
//  ToDoListApp.swift
//  ToDoList
//
//  Created by Mацвей Пажытных on 11.09.25.
//

import SwiftUI

@main
struct ToDoListApp: App {
    
    let persistenceController = PersistenceController.shared
    @StateObject var vm: ToDoViewModel
    
    init() {
        let context = persistenceController.container.viewContext
        _vm = StateObject(wrappedValue: .init(context: context))
    }
    var body: some Scene {
        WindowGroup {
            ContentView(vm: vm)
        }
    }
}
