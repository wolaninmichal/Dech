//
//  PactView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import SwiftUI

/// 3.4 Commitment and transition to the home screen.
struct PactView: View {
    @State private var viewModel: PactViewModel

    init(viewModel: PactViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScreenLayout(
            title: viewModel.title,
            subtitle: viewModel.note,
            primary: ScreenAction("Sign the pact") { viewModel.sign() }
        ) {
            ComingSoonBadge()
        }
    }
}

#Preview {
    NavigationStack {
        PactView(viewModel: PactViewModel { _ in })
    }
}
