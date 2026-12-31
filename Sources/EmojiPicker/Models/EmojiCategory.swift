import Foundation

struct EmojiCategory: Sendable, Hashable, Identifiable {
  let id = UUID()
  let title: String
  let iconName: String
  let emojis: [Emoji]
}
