import SwiftUI

struct EmojiPickerModifier: ViewModifier {
  // MARK: - Properties

  @Binding private var isDisplayed: Bool
  private let onEmojiSelected: (Emoji?) -> Void

  // MARK: - Initializers

  init(
    isDisplayed: Binding<Bool>,
    onEmojiSelected: @escaping (Emoji?) -> Void
  ) {
    _isDisplayed = isDisplayed
    self.onEmojiSelected = onEmojiSelected
  }

  // MARK: - Body

  public func body(content: Content) -> some View {
    content
      .safeAreaBar(edge: .bottom, spacing: 0) {
        VStack(spacing: 0) {
          if isDisplayed {
            EmojiPickerView(
              onEmojiSelected: onEmojiSelected,
              onDismiss: { isDisplayed = false }
            )
            .transition(.move(edge: .bottom).combined(with: .opacity))
          }  // if (isDisplayed)
        }  // VStack
        .animation(.smooth(duration: 0.3), value: isDisplayed)
      }  // .safeAreaBar
  }  // body
}  // EmojiPickerModifier (struct)
