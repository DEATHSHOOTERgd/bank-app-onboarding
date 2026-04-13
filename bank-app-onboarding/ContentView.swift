//
//  ContentView.swift
//  bank-app-onboarding
//
//  Created by Giampaolo Delgado Olea on 29/3/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    
    var body: some View {
        NavigationStack {
            ZStack{
                Color(red: 51/255, green: 51/255, blue: 54/255)
                            .ignoresSafeArea()
                //LoginView()
                PaymentView()
            }.frame(maxWidth:.infinity, maxHeight: .infinity)
                
        }
            
    }

    private func addItem() {
        withAnimation {
            let newItem = Item(timestamp: Date())
            modelContext.insert(newItem)
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
