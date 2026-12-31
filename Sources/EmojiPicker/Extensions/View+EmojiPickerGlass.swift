import SwiftUI

extension View {
  @ViewBuilder
  func emojiPickerGlass(
    isInteractive: Bool = true,
    in shape: some Shape
  ) -> some View {
    #if os(visionOS)
      background(.regularMaterial, in: shape)
    #else
      glassEffect(.regular.interactive(isInteractive), in: shape)
    #endif
  }  // emojiPickerGlass(isInteractive:in:)
}  // extension View
