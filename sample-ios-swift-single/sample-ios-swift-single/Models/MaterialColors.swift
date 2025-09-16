//
//  MaterialColors.swift
//  sample-ios-swift-single
//

import SwiftUI

// Material Design 3 Color System - Android와 동일한 색상
struct MaterialColors {
    
    // Light Theme Colors
    static let lightPrimary = Color(hex: "#6750A4")
    static let lightOnPrimary = Color(hex: "#FFFFFF")
    static let lightPrimaryContainer = Color(hex: "#EADDFF")
    static let lightOnPrimaryContainer = Color(hex: "#21005D")
    
    static let lightSecondary = Color(hex: "#625B71")
    static let lightOnSecondary = Color(hex: "#FFFFFF")
    static let lightSecondaryContainer = Color(hex: "#E8DEF8")
    static let lightOnSecondaryContainer = Color(hex: "#1D192B")
    
    static let lightBackground = Color(hex: "#FFFBFE")
    static let lightOnBackground = Color(hex: "#1C1B1F")
    static let lightSurface = Color(hex: "#FFFBFE")
    static let lightOnSurface = Color(hex: "#1C1B1F")
    static let lightSurfaceVariant = Color(hex: "#E7E0EC")
    static let lightOnSurfaceVariant = Color(hex: "#49454F")
    static let lightOutline = Color(hex: "#79747E")
    static let lightOutlineVariant = Color(hex: "#CAC4D0")
    
    // Dark Theme Colors
    static let darkPrimary = Color(hex: "#D0BCFF")
    static let darkOnPrimary = Color(hex: "#381E72")
    static let darkPrimaryContainer = Color(hex: "#4F378B")
    static let darkOnPrimaryContainer = Color(hex: "#EADDFF")
    
    static let darkSecondary = Color(hex: "#CCC2DC")
    static let darkOnSecondary = Color(hex: "#332D41")
    static let darkSecondaryContainer = Color(hex: "#4A4458")
    static let darkOnSecondaryContainer = Color(hex: "#E8DEF8")
    
    static let darkBackground = Color(hex: "#1C1B1F")
    static let darkOnBackground = Color(hex: "#E6E1E5")
    static let darkSurface = Color(hex: "#1C1B1F")
    static let darkOnSurface = Color(hex: "#E6E1E5")
    static let darkSurfaceVariant = Color(hex: "#49454F")
    static let darkOnSurfaceVariant = Color(hex: "#CAC4D0")
    static let darkOutline = Color(hex: "#938F99")
    static let darkOutlineVariant = Color(hex: "#49454F")
}

// Color extension for hex support
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
