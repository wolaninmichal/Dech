//
//  DechApp.swift
//  Dech
//
//  Created by Michał Wolanin on 15/11/2026.
//

import Root
import SwiftUI

@main
struct DechApp: App {
    @State private var rootViewModel: RootViewModel

    init() {
        let compositionRoot: CompositionRoot = .init(environment: .current, launchMode: .current)
        _rootViewModel = State(initialValue: compositionRoot.makeRootViewModel())
    }

    var body: some Scene {
        WindowGroup {
            RootView(viewModel: rootViewModel)
        }
    }
}
