//
//  SectionControlEndView.swift
//  sample-ios-swift-single
//

import SwiftUI

struct SectionControlEndView: View {
    @StateObject private var navigationManager = NavigationManager.shared
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        VStack(spacing: 0) {
            // Success Section
            VStack(spacing: 24) {
                ZStack {
                    Circle()
                        .fill(LinearGradient(
                            colors: [MaterialColors.lightSecondary.opacity(0.2), MaterialColors.lightSecondary.opacity(0.1)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                        .frame(width: 100, height: 100)
                    
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 50, weight: .medium))
                        .foregroundColor(MaterialColors.lightSecondary)
                }
                .shadow(color: MaterialColors.lightSecondary.opacity(0.3), radius: 20, x: 0, y: 10)
                
                // Title with better typography
                VStack(spacing: 12) {
                    Text("Section Control Complete")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundColor(primaryTextColor)
                        .multilineTextAlignment(.center)
                    
                    Text("Code-based Integration")
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                        .foregroundColor(MaterialColors.lightSecondary)
                        .multilineTextAlignment(.center)
                }
                
                // Content with better styling
                Text("This is the completion page for Section Control (Code-based Integration).")
                    .font(.system(size: 16, weight: .regular, design: .rounded))
                    .multilineTextAlignment(.center)
                    .foregroundColor(secondaryTextColor)
                    .padding(.horizontal, 32)
                    .lineSpacing(4)
            }
            .padding(.top, 60)
            .padding(.bottom, 40)
            
            Spacer()
            
            // Back to Main FAB with modern styling
            HStack {
                Spacer()
                Button(action: {
                    navigationManager.navigateBackWithDelay()
                }) {
                    HStack(spacing: 8) {
                        Image(systemName: "house.fill")
                            .font(.system(size: 16, weight: .medium))
                        Text("Back to Main")
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 16)
                    .background(
                        LinearGradient(
                            colors: [MaterialColors.lightSecondary, MaterialColors.lightSecondary.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(25)
                    .shadow(color: MaterialColors.lightSecondary.opacity(0.3), radius: 8, x: 0, y: 4)
                }
                .buttonStyle(ModernButtonStyle())
                .padding(.trailing, 20)
                .padding(.bottom, 20)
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
    SectionControlEndView()
}
