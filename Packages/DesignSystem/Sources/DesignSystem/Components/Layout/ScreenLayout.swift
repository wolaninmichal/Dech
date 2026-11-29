//
//  ScreenLayout.swift
//  DesignSystem
//
//  Created by Michał Wolanin on 23/11/2026.
//

import SwiftUI

/// A button at the bottom of the screen.
public struct ScreenAction {
    let title: String
    let isEnabled: Bool
    let perform: @MainActor () -> Void

    public init(_ title: String, isEnabled: Bool = true, perform: @escaping @MainActor () -> Void) {
        self.title = title
        self.isEnabled = isEnabled
        self.perform = perform
    }
}

/// Shared screen layout: title, subtitle, content and buttons at the bottom.
/// One question per screen, one primary button within thumb reach.
public struct ScreenLayout<Content: View>: View {
    private let title: String
    private let subtitle: String?
    private let primary: ScreenAction?
    private let secondary: ScreenAction?
    private let content: Content

    public init(
        title: String,
        subtitle: String? = nil,
        primary: ScreenAction? = nil,
        secondary: ScreenAction? = nil,
        @ViewBuilder content: () -> Content
    ) {
        self.title = title
        self.subtitle = subtitle
        self.primary = primary
        self.secondary = secondary
        self.content = content()
    }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DS.Spacing.l) {
                VStack(alignment: .leading, spacing: DS.Spacing.s) {
                    Text(title)
                        .font(.largeTitle.bold())
                        .accessibilityAddTraits(.isHeader)
                    if let subtitle {
                        Text(subtitle)
                            .font(.body)
                            .foregroundStyle(.secondary)
                    }
                }
                content
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(DS.Spacing.l)
        }
        .safeAreaInset(edge: .bottom) {
            if primary != nil || secondary != nil {
                actions
            }
        }
    }

    private var actions: some View {
        VStack(spacing: DS.Spacing.s) {
            if let primary {
                Button(primary.title) { primary.perform() }
                    .buttonStyle(.primary)
                    .disabled(!primary.isEnabled)
            }
            if let secondary {
                Button(secondary.title) { secondary.perform() }
                    .font(.subheadline.weight(.medium))
                    .padding(.vertical, DS.Spacing.s)
                    .disabled(!secondary.isEnabled)
            }
        }
        .padding(.horizontal, DS.Spacing.l)
        .padding(.top, DS.Spacing.s)
        .background(.bar)
    }
}
