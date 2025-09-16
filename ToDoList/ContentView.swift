//
//  ContentView.swift
//  ToDoList
//
//  Created by Mацвей Пажытных on 11.09.25.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var vm: ToDoViewModel
    var body: some View {
        NavigationStack{
            MainView(vm: vm)
        }
    }
}

#Preview {
    ContentView(vm: .init(context: PersistenceController.shared.container.viewContext))
}
