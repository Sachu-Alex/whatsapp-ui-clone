# WhatsApp iOS Clone — Flutter

A pixel-perfect clone of the iOS WhatsApp Messenger UI built with Flutter and Cupertino widgets. Replicates the layout, spacing, typography, colours, and interaction patterns of the official WhatsApp iOS app.

---

## Screenshots

| Chats | Chat Screen | Status | Calls | Settings |
|-------|-------------|--------|-------|----------|
| Chat list with search, unread badges, online indicators | Message bubbles, grouped radii, input bar | My Status, Recent & Viewed updates with ring indicators | Call history with direction arrows | iOS-style grouped settings |

---

## Features

- **5-tab navigation** — Chats, Status, Communities, Calls, Settings
- **Chat list** — avatars, name, last message preview, timestamp, unread badge (muted-aware)
- **Search bar** — live filter by name or message content
- **Chat screen** — grouped message bubbles, sent/received states, delivery tick icons
- **Input bar** — animated mic → send icon swap, expandable text field, camera & attachment icons
- **Status screen** — ring indicators (green = unseen, grey = viewed), My Status with add button
- **Calls screen** — voice/video call tiles with direction arrows (incoming / outgoing / missed)
- **Settings tab** — profile cell + grouped iOS-style settings tiles

---

## Design System

| Token | Value |
|-------|-------|
| Primary green | `#25D366` |
| Sent bubble | `#DCF8C6` |
| Received bubble | `#FFFFFF` |
| Chat background | `#EFE7DD` |
| List background | `#F2F2F7` |
| Nav bar | `#F9F9F9` |
| Separator | `#C6C6C8` at `0.4px` |
| Font | SF Pro (`.SF Pro Text` / `.SF Pro Display`) |

---

## Project Structure

```
lib/
├── main.dart                  # CupertinoApp entry point
├── theme/
│   ├── app_colors.dart        # Brand + iOS system colour constants
│   └── app_theme.dart         # AppTextStyles (SF Pro, exact WhatsApp sizes)
├── data/
│   └── dummy_data.dart        # Models (ChatContact, ChatMessage, StatusItem, CallItem)
│                              # + dummy datasets ready for backend swap
├── widgets/
│   ├── chat_tile.dart         # Reusable chat list row
│   ├── message_bubble.dart    # Sent/received bubble with grouped corner radii
│   └── input_bar.dart         # Bottom input bar with animated send/mic toggle
└── screens/
    ├── home_screen.dart       # CupertinoTabScaffold + Chats, Communities, Settings tabs
    ├── chat_screen.dart       # Full conversation screen
    ├── status_screen.dart     # Status updates screen
    └── calls_screen.dart      # Recent calls screen
```

---

## iOS Fidelity Details

- `CupertinoPageRoute` for all navigation — swipe-back gesture enabled
- `BouncingScrollPhysics` on every scroll view (rubber-band effect)
- `GestureDetector` with `HitTestBehavior.opaque` — no Material ripple
- Message bubble corner radii: `18` large / `4` small, grouped per consecutive sender
- Input bar respects `MediaQuery.padding.bottom` for keyboard safe area
- Unread badge: green (`#25D366`) for normal, grey (`#8E8E93`) for muted chats
- Hairline separators at `0.4px` matching iOS `UITableView` dividers
- Status ring: green = unseen update, grey = already viewed

---

## Getting Started

### Prerequisites

- Flutter SDK `^3.10.0`
- Xcode (for iOS simulator / device)
- CocoaPods

### Run

```bash
flutter pub get
flutter run
```

For best results, run on an **iOS simulator or device** — SF Pro font and Cupertino behaviour render natively.

---

## Backend Integration

All data lives in [lib/data/dummy_data.dart](lib/data/dummy_data.dart). Replace the static lists with your API calls:

| Model | Fields to populate from API |
|-------|-----------------------------|
| `ChatContact` | `id`, `name`, `lastMessage`, `time`, `unreadCount`, `isOnline` |
| `ChatMessage` | `id`, `text`, `isSent`, `time`, `status` |
| `StatusItem` | `name`, `time`, `isViewed` |
| `CallItem` | `name`, `type`, `direction`, `time` |

---

## Package ID

`com.seqato.whatsapp`
