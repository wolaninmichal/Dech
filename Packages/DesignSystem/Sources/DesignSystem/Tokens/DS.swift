//
//  File.swift
//  DesignSystem
//
//  Created by Michał Wolanin on 23/11/2026.
//

import SwiftUI

public enum DS {
    public enum Colors {
        public static let accent = Color(red: 0.16, green: 0.72, blue: 0.56)
        public static let cardBackground = Color(.secondarySystemBackground)
    }

    public enum Spacing {
        public static let xs: CGFloat = 4
        public static let s: CGFloat = 8
        public static let m: CGFloat = 16
        public static let l: CGFloat = 24
        public static let xl: CGFloat = 32
    }

    public enum Radius {
        public static let card: CGFloat = 20
        public static let control: CGFloat = 16
    }
}
