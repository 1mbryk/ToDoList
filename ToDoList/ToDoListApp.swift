//
//  ToDoListApp.swift
//  ToDoList
//
//  Created by Mацвей Пажытных on 11.09.25.
//

import SwiftUI

@main
struct ToDoListApp: App {
    @StateObject var vm: ToDoViewModel = .init()
    var body: some Scene {
        WindowGroup {
            ContentView(vm: vm)
        }
    }
}
