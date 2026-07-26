// SwiftUIAnimations.swift
// Nexus-iOS - Modern SwiftUI Animation Patterns
// iOS 17+ / macOS 14+

import SwiftUI

// MARK: - PhaseAnimator (iOS 17+)

/// PhaseAnimator is the modern way to create multi-step animations.
/// Use this instead of complex withAnimation chains.
struct PulseAnimation: View {
    var body: some View {
        Circle()
            .fill(.blue.gradient)
            .frame(width: 100, height: 100)
            .phaseAnimator([false, true]) { content, phase in
                content
                    .scaleEffect(phase ? 1.2 : 1.0)
                    .opacity(phase ? 0.8 : 1.0)
            } animation: { _ in
                .easeInOut(duration: 1.0)
                .repeatForever(autoreverses: true)
            }
    }
}

// MARK: - Custom Transition

/// Custom view modifier for reusable transitions.
struct SlideInTransition: ViewModifier {
    func body(content: Content) -> some View {
        content
            .transition(
                .asymmetric(
                    insertion: .move(edge: .trailing).combined(with: .opacity),
                    removal: .move(edge: .leading).combined(with: .opacity)
                )
            )
    }
}

extension View {
    func slideInTransition() -> some View {
        modifier(SlideInTransition())
    }
}

// MARK: - Morphing Shape

/// A shape that morphs between two shapes using animatableData.
struct MorphingShape: Shape {
    var cornerRadius: CGFloat
    
    var animatableData: CGFloat {
        get { cornerRadius }
        set { cornerRadius = newValue }
    }
    
    func path(in rect: CGRect) -> Path {
        Path(
            roundedRect: rect,
            cornerRadius: cornerRadius
        )
    }
}

// MARK: - Interactive Transition

struct InteractiveTransitionExample: View {
    @State private var isExpanded = false
    @State private var offset: CGFloat = 0
    
    var body: some View {
        VStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(.blue.gradient)
                .frame(width: isExpanded ? 300 : 100, height: isExpanded ? 300 : 100)
                .offset(y: offset)
                .onTapGesture {
                    withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                        isExpanded.toggle()
                    }
                }
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            offset = value.translation.height
                        }
                        .onEnded { value in
                            withAnimation(.spring()) {
                                offset = 0
                                if abs(value.translation.height) > 100 {
                                    isExpanded.toggle()
                                }
                            }
                        }
                )
        }
    }
}

// MARK: - Matched Geometry Effect

struct MatchedGeometryExample: View {
    @Namespace private var animation
    @State private var isDetail = false
    
    var body: some View {
        VStack {
            if !isDetail {
                RoundedRectangle(cornerRadius: 20)
                    .fill(.blue.gradient)
                    .frame(width: 100, height: 100)
                    .matchedGeometryEffect(id: "card", in: animation)
                    .onTapGesture {
                        withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                            isDetail = true
                        }
                    }
            } else {
                RoundedRectangle(cornerRadius: 20)
                    .fill(.blue.gradient)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .matchedGeometryEffect(id: "card", in: animation)
                    .onTapGesture {
                        withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                            isDetail = false
                        }
                    }
            }
        }
    }
}

// MARK: - Preview Provider

#Preview {
    VStack(spacing: 40) {
        PulseAnimation()
        InteractiveTransitionExample()
        MatchedGeometryExample()
    }
}