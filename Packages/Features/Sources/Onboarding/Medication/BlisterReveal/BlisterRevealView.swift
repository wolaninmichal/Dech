//
//  BlisterRevealView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation
import DesignSystem
import SwiftUI

/// 1.4 First look at the blister.
struct BlisterRevealView: View {
    @State private var viewModel: BlisterRevealViewModel

    init(viewModel: BlisterRevealViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScreenLayout(
            title: viewModel.title,
            subtitle: viewModel.note,
            primary: ScreenAction("That's my medication") { viewModel.confirm() }
        ) {
            ComingSoonBadge()
        }
    }
}

#Preview {
    NavigationStack {
        BlisterRevealView(viewModel: BlisterRevealViewModel { _ in })
    }
}
