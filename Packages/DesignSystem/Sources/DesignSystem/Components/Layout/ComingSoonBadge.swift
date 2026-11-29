//
//  ComingSoonBadge.swift
//  DesignSystem
//
//  Created by Michał Wolanin on 28/11/2026.
//

import SwiftUI

/// Marks a screen that already has navigation but no content yet.
public struct ComingSoonBadge: View {
    public init() {}

    public var body: some View {
        Label("Coming soon", systemImage: "hammer")
            .font(.footnote)
            .foregroundStyle(.tertiary)
    }
}
