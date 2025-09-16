//
//  LoadingView.swift
//  sample-ios-swift-single
//

import SwiftUI

struct LoadingView: View {
    @Environment(\.colorScheme) var colorScheme
    @State private var isAnimating = false
    
    var body: some View {
        VStack(spacing: 20) {
            // Modern Loading Indicator
            ZStack {
                Circle()
                    .fill(LinearGradient(
                        colors: [MaterialColors.lightPrimary.opacity(0.2), MaterialColors.lightPrimary.opacity(0.1)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .frame(width: 60, height: 60)
                
                ProgressView()
                    .scaleEffect(1.5)
                    .progressViewStyle(CircularProgressViewStyle(tint: MaterialColors.lightPrimary))
            }
            .scaleEffect(isAnimating ? 1.1 : 1.0)
            .animation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true), value: isAnimating)
            
            // Loading Text with better typography
            VStack(spacing: 4) {
                Text("Loading...")
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundColor(primaryTextColor)
                
                Text("Please wait")
                    .font(.system(size: 14, weight: .regular, design: .rounded))
                    .foregroundColor(secondaryTextColor)
            }
        }
        .padding(40)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(backgroundColor)
                .shadow(
                    color: shadowColor,
                    radius: 20,
                    x: 0,
                    y: 10
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(borderColor, lineWidth: 1)
                )
        )
        .onAppear {
            isAnimating = true
        }
    }
    
    private var backgroundColor: Color {
        colorScheme == .dark ? MaterialColors.darkSurface : Color.white
    }
    
    private var primaryTextColor: Color {
        colorScheme == .dark ? MaterialColors.darkOnSurface : MaterialColors.lightOnSurface
    }
    
    private var secondaryTextColor: Color {
        colorScheme == .dark ? MaterialColors.darkOnSurfaceVariant : MaterialColors.lightOnSurfaceVariant
    }
    
    private var shadowColor: Color {
        colorScheme == .dark ? Color.black.opacity(0.4) : Color.black.opacity(0.15)
    }
    
    private var borderColor: Color {
        colorScheme == .dark ? MaterialColors.darkOutline.opacity(0.2) : MaterialColors.lightOutline.opacity(0.1)
    }
}

#Preview {
    ZStack {
        Color.black.opacity(0.3)
            .ignoresSafeArea()
        
        LoadingView()
    }
}
