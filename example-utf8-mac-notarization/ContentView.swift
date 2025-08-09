//
//  ContentView.swift
//  example-utf8-mac-notarization
//
//  Created by mtgto on 2025/07/30.
//

import SwiftUI
import Foo

struct ContentView: View {
    @State private var message: String = "Loading..."

    var body: some View {
        VStack {
            Text(message)
        }
        .padding()
        .onAppear {
            do {
                message = try Foo.readResource()
            } catch {
                message = "Error loading file: \(error.localizedDescription)"
            }
        }
    }
}

#Preview {
    ContentView()
}
