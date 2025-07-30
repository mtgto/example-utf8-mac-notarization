//
//  ContentView.swift
//  example-utf8-mac-notarization
//
//  Created by mtgto on 2025/07/30.
//

import SwiftUI

struct ContentView: View {
    @State private var message: String = "Loading..."

    var body: some View {
        VStack {
            Text(message)
        }
        .padding()
        .onAppear {
            if let url = Bundle.main.url(forResource: "ガ", withExtension: "txt") {
                do {
                    message = try String(contentsOf: url, encoding: .utf8)
                } catch {
                    message = "Error loading file: \(error.localizedDescription)"
                }
            } else {
                message = "File not found"
            }
        }
    }
}

#Preview {
    ContentView()
}
