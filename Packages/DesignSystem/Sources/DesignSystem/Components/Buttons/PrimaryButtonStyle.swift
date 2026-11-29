//
//  PrimaryButtonStyle.swift
//  DesignSystem
//
//  Created by Michał Wolanin on 23/11/2026.
//

import SwiftUI

public struct PrimaryButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled
    
    public init() {}

    public func makeBody(
        configuration: Configuration
    ) -> some View {
        configuration.label
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding(.vertical, DS.Spacing.m)
            .foregroundStyle(.white)
            .background(
                DS.Colors.accent.opacity(isEnabled ? 1 : 0.35),
                in: .rect(cornerRadius: DS.Radius.control)
            )
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.snappy(duration: 0.15), value: configuration.isPressed)
    }
}

extension ButtonStyle where Self == PrimaryButtonStyle {
    public static var primary: PrimaryButtonStyle { .init() }
}
