//
//  ContentView.swift
//  List
//
//  Created by 松井奏人 on 2025/10/19.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            
            List {
                ForEach(Animal.allCases, id: \.self) { animal in
                    NavigationLink(destination: DetaialView(animal: animal)){
                        HStack {
                            Image(animal.iconName)
                            Text("動物の名前: \(animal.name)")
                        }
                    }
                    
                }
                
                .navigationTitle("動物")
            }
        }
    }
}

#Preview {
    ContentView()
}
