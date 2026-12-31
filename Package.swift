// swift-tools-version:6.2

import PackageDescription

let package = Package(
  name: "EmojiPicker",
  platforms: [
    .iOS(.v26),
    .visionOS(.v26),
  ],
  products: [
    .library(
      name: "EmojiPicker",
      targets: ["EmojiPicker"]
    )
  ],
  targets: [
    .target(
      name: "EmojiPicker",
      resources: [
        .process("Resources/emojis.json")
      ]
    )
  ]
)
