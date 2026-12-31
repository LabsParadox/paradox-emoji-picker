import SwiftUI

struct EmojiPickerView: View {
  // MARK: - Properties

  private let onEmojiSelected: (Emoji?) -> Void
  private let onDismiss: () -> Void
  private let emojis = EmojiRepository.shared.emojis

  // MARK: - Observables

  @Environment(\.dismiss) private var dismiss

  @FocusState private var isSearchFocused: Bool

  @State private var sectionTitle = ""
  @State private var searchText = ""
  @State private var filteredEmojis = EmojiRepository.shared.emojis

  // MARK: - Initializers

  init(
    onEmojiSelected: @escaping (Emoji?) -> Void,
    onDismiss: @escaping () -> Void
  ) {
    self.onEmojiSelected = onEmojiSelected
    self.onDismiss = onDismiss
  }

  // MARK: - Body

  var body: some View {
    glassControls
      .padding(.horizontal, 16)
      .padding(.vertical, 8)
      .animation(.smooth(duration: 0.3), value: isSearchFocused)
      .onChange(of: searchText) { updateFilteredEmojis() }
  }  // body

  private func updateFilteredEmojis() {
    let query = searchText.lowercased()
    if query.isEmpty {
      filteredEmojis = emojis
    } else {
      filteredEmojis = emojis.filter { emoji in
        emoji.value?.contains(query) == true || emoji.description.lowercased().contains(query)
          || emoji.aliases.contains(where: { $0.contains(query) })
          || emoji.tags.contains(where: { $0.contains(query) })
      }  // filteredEmojis...
    }  // if/else (query.isEmpty)
  }  // updateFilteredEmojis()
}  // EmojiPickerView (struct)

extension EmojiPickerView {
  private var controlHeight: CGFloat { 48 }
  private var emojiRowHeight: CGFloat { 48 }
  private var emojiRowCount: Int { isSearchFocused ? 1 : 3 }

  @ViewBuilder
  private var glassControls: some View {
    #if os(visionOS)
      controls
    #else
      GlassEffectContainer(spacing: 0) { controls }
    #endif
  }  // glassControls

  private var controls: some View {
    VStack(spacing: 8) {
      emojiGrid

      HStack(spacing: 8) {
        searchField
        closeButton
      }  // HStack
    }  // VStack
  }  // controls

  private var emojiGrid: some View {
    Group {
      if filteredEmojis.isEmpty {
        Text("No Results")
          .foregroundStyle(.secondary)
          .font(.subheadline)
      } else {
        ScrollView(.horizontal) {
          LazyHGrid(
            rows: Array(
              repeating: GridItem(.fixed(emojiRowHeight), spacing: 0),
              count: emojiRowCount
            ),
            spacing: 4
          ) {
            ForEach(filteredEmojis) { emoji in
              Button {
                onEmojiSelected(emoji)
              } label: {
                Text(emoji.value ?? "")
                  .font(.system(size: 32))
                  .frame(width: 44, height: emojiRowHeight)
                  .contentShape(.rect)
              }  // Button
              .buttonStyle(.plain)
              .accessibilityLabel(emoji.description)
            }  // ForEach
          }  // LazyHGrid
          .padding(.vertical, 8)
        }  // ScrollView
        .scrollIndicators(.hidden)
        .contentMargins(.horizontal, 12, for: .scrollContent)
      }  // if/else (filteredEmojis.isEmpty)
    }  // Group
    .frame(maxWidth: .infinity)
    .frame(height: emojiRowHeight * CGFloat(emojiRowCount) + 16)
    .clipShape(.rect(cornerRadius: 32))
    .emojiPickerGlass(isInteractive: false, in: .rect(cornerRadius: 32))
  }  // emojiGrid

  private var searchField: some View {
    HStack(spacing: 8) {
      Image(systemName: "magnifyingglass")
        .foregroundStyle(.secondary)

      TextField("Describe an Emoji", text: $searchText)
        .textInputAutocapitalization(.never)
        .autocorrectionDisabled()
        .keyboardType(.asciiCapable)
        .focused($isSearchFocused)

      if !searchText.isEmpty {
        Button {
          searchText = ""
        } label: {
          Image(systemName: "xmark.circle.fill")
            .foregroundStyle(.secondary)
        }  // Button
        .buttonStyle(.plain)
        .accessibilityLabel("Clear Search")
      }  // if (!searchText.isEmpty)
    }  // HStack
    .padding(.horizontal, 16)
    .frame(height: controlHeight)
    .emojiPickerGlass(in: .capsule)
  }  // searchField

  private var closeButton: some View {
    Button {
      isSearchFocused = false
      onDismiss()
    } label: {
      Image(systemName: "chevron.down")
        .font(.title3)
        .fontWeight(.semibold)
        .frame(width: controlHeight, height: controlHeight)
        .contentShape(.circle)
    }  // Button
    .buttonStyle(.plain)
    .emojiPickerGlass(in: .circle)
    .accessibilityLabel("Close")
  }  // closeButton
}  // EmojiPickerView (extension)
