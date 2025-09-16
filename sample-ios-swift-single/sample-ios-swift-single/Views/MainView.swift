//
//  MainView.swift
//  sample-ios-swift-single
//

import SwiftUI

struct MainView: View {
    @StateObject private var navigationManager = NavigationManager.shared
    @Environment(\.colorScheme) var colorScheme
    
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Hero Section with gradient background
                VStack(spacing: 24) {
                    // App Icon placeholder
                    Circle()
                        .fill(LinearGradient(
                            colors: [MaterialColors.lightPrimary.opacity(0.8), MaterialColors.lightSecondary.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                        .frame(width: 80, height: 80)
                        .overlay(
                            Image(systemName: "app.fill")
                                .font(.system(size: 32, weight: .medium))
                                .foregroundColor(.white)
                        )
                        .shadow(color: MaterialColors.lightPrimary.opacity(0.3), radius: 20, x: 0, y: 10)
                    
                    // Title with better typography
                    VStack(spacing: 8) {
                        Text("Sample iOS Swift Single")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundColor(primaryTextColor)
                            .multilineTextAlignment(.center)
                    }
                }
                .padding(.top, 40)
                .padding(.bottom, 48)
                
                // Cards Section
                VStack(spacing: 20) {
                    // Basic Control Function Card
                    Button(action: {
                        navigationManager.navigateWithDelay(to: .basicControl)
                    }) {
                        ModernCard(
                            icon: "arrow.right.circle.fill",
                            title: "Basic Control",
                            subtitle: "Code-based Integration",
                            description: "Simple linear navigation flow",
                            accentColor: MaterialColors.lightPrimary
                        )
                    }
                    .buttonStyle(ModernCardButtonStyle())
                    
                    // Section Control Function Card
                    Button(action: {
                        navigationManager.navigateWithDelay(to: .sectionControlSection1)
                    }) {
                        ModernCard(
                            icon: "list.bullet.circle.fill",
                            title: "Section Control",
                            subtitle: "Code-based Integration",
                            description: "Multi-step navigation flow",
                            accentColor: MaterialColors.lightSecondary
                        )
                    }
                    .buttonStyle(ModernCardButtonStyle())
                }
                .padding(.horizontal, 20)
                
                Spacer(minLength: 40)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            LinearGradient(
                colors: [
                    backgroundColor,
                    backgroundColor.opacity(0.95)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        )
        .navigationBarHidden(true)
    }
    
    private var backgroundColor: Color {
        colorScheme == .dark ? MaterialColors.darkBackground : MaterialColors.lightBackground
    }
    
    private var primaryTextColor: Color {
        colorScheme == .dark ? MaterialColors.darkOnBackground : MaterialColors.lightOnBackground
    }
    
    private var secondaryTextColor: Color {
        colorScheme == .dark ? MaterialColors.darkOnSurface : MaterialColors.lightOnSurface
    }
}

#Preview {
    MainView()
}
