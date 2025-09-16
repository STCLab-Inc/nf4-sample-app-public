//
//  SectionControlSection1View.swift
//  sample-ios-swift-single
//

import SwiftUI

struct SectionControlSection1View: View {
    @StateObject private var navigationManager = NavigationManager.shared
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        VStack(spacing: 0) {
            // Progress Section
            VStack(spacing: 24) {
                // Progress Indicator
                VStack(spacing: 16) {
                    ZStack {
                        Circle()
                            .fill(LinearGradient(
                                colors: [MaterialColors.lightSecondary.opacity(0.2), MaterialColors.lightSecondary.opacity(0.1)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ))
                            .frame(width: 80, height: 80)
                        
                        Text("1")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundColor(MaterialColors.lightSecondary)
                    }
                    .shadow(color: MaterialColors.lightSecondary.opacity(0.3), radius: 20, x: 0, y: 10)
                    
                    // Progress Bar
                    HStack(spacing: 8) {
                        Circle()
                            .fill(MaterialColors.lightSecondary)
                            .frame(width: 12, height: 12)
                        Circle()
                            .fill(MaterialColors.lightSecondary.opacity(0.3))
                            .frame(width: 12, height: 12)
                    }
                }
                
                // Title with better typography
                VStack(spacing: 12) {
                    Text("Section Control Step 1/2")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundColor(primaryTextColor)
                        .multilineTextAlignment(.center)
                    
                    Text("Code-based Integration")
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                        .foregroundColor(MaterialColors.lightSecondary)
                        .multilineTextAlignment(.center)
                }
                
                // Content with better styling
                Text("This is step 1/2 page for Section Control (Code-based Integration).")
                    .font(.system(size: 16, weight: .regular, design: .rounded))
                    .multilineTextAlignment(.center)
                    .foregroundColor(secondaryTextColor)
                    .padding(.horizontal, 32)
                    .lineSpacing(4)
            }
            .padding(.top, 60)
            .padding(.bottom, 40)
            
            // Action Buttons
            VStack(spacing: 16) {
                // Go to Section 2 Button
                Button(action: {
                    navigationManager.navigateWithDelay(to: .sectionControlSection2)
                }) {
                    HStack(spacing: 8) {
                        Text("Go to Step 2/2")
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                        Image(systemName: "arrow.right")
                            .font(.system(size: 14, weight: .medium))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(
                        LinearGradient(
                            colors: [MaterialColors.lightSecondary, MaterialColors.lightSecondary.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
                    .shadow(color: MaterialColors.lightSecondary.opacity(0.3), radius: 8, x: 0, y: 4)
                }
                .buttonStyle(ModernButtonStyle())
                
                // Back to Main Button
                Button(action: {
                    navigationManager.navigateBackWithDelay()
                }) {
                    HStack(spacing: 8) {
                        Image(systemName: "house")
                            .font(.system(size: 14, weight: .medium))
                        Text("Back to Main")
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                    }
                    .foregroundColor(MaterialColors.lightSecondary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(Color.clear)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(MaterialColors.lightSecondary, lineWidth: 2)
                    )
                }
                .buttonStyle(ModernButtonStyle())
            }
            .padding(.horizontal, 20)
            
            Spacer()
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
    SectionControlSection1View()
}
