# 📋 Kopya

**Kopya** is a lightweight, native clipboard manager that lives in your macOS menu bar. It remembers everything you copy (text, images and files) and brings it back with a single shortcut. It is small, fast and private: your history never leaves your Mac.

**Kopya**, macOS menü çubuğunda yaşayan hafif ve yerel bir pano yöneticisidir. Kopyaladığın her şeyi (metin, görsel, dosya) hatırlar ve tek kısayolla geri getirir. Geçmişin Mac'inden hiç çıkmaz.

> ⚡ **Developed with VibeCoding:** This project was built leveraging the **VibeCoding** methodology, prioritizing high-level AI collaboration and rapid prototyping to turn creative ideas into production-ready code with speed and precision.

## 📸 App Preview

| Dark | Light |
| :---: | :---: |
| <img src="img/preview-dark.png" width="400"> | <img src="img/preview-light.png" width="400"> |

## ✨ Key Features

- ⌨️ **Global Shortcut:** Press <kbd>⌘</kbd><kbd>⇧</kbd><kbd>V</kbd> anywhere to open your history right next to the cursor, or click the menu bar icon.
- 🔍 **Instant Search:** Just start typing to filter your history.
- 🖼 **Text, Images & Files:** Keeps rich text (RTF), images and Finder files, with thumbnails and the source app's icon.
- 🚀 **Paste Directly:** Pick an item and Kopya pastes it into the app you were using. <kbd>⌥</kbd><kbd>↩</kbd> pastes as plain text.
- 🔢 **Quick Keys:** <kbd>⌘</kbd><kbd>1</kbd>…<kbd>⌘</kbd><kbd>9</kbd> pastes one of the first nine items instantly.
- 📌 **Pinning:** Pin snippets you use often (<kbd>⌘</kbd><kbd>P</kbd>). Pinned items stay on top and survive "clear history".
- 🔒 **Privacy First:** Ignores passwords copied from 1Password, Bitwarden, Keychain Access and any app that marks clipboard data as concealed ([nspasteboard.org](http://nspasteboard.org)). History is stored only on your Mac.
- ⏸ **Pause Recording:** Temporarily stop recording from the menu.
- 🧹 **Smart History:** Duplicates move to the top instead of piling up. Choose to keep 50 to 1000 items.
- 🔁 **Launch at Login:** Starts automatically with your Mac (can be turned off in settings).
- 🪶 **Tiny & Native:** A single Swift file with no dependencies and no background services, just a menu bar icon.

## ⌨️ Shortcuts

| Shortcut | Action |
| :--- | :--- |
| <kbd>⌘</kbd><kbd>⇧</kbd><kbd>V</kbd> | Open / close Kopya |
| <kbd>↑</kbd> <kbd>↓</kbd> | Move selection |
| <kbd>↩</kbd> | Paste selected item |
| <kbd>⌥</kbd><kbd>↩</kbd> | Paste as plain text |
| <kbd>⌘</kbd><kbd>1</kbd> … <kbd>⌘</kbd><kbd>9</kbd> | Paste item 1–9 |
| <kbd>⌘</kbd><kbd>P</kbd> | Pin / unpin |
| <kbd>⌘</kbd><kbd>⌫</kbd> | Delete item |
| <kbd>Esc</kbd> | Clear search / close |

## 🛠 Tech Stack

- **Language:** [Swift](https://www.swift.org/)
- **UI:** SwiftUI + AppKit (`NSStatusItem`, non-activating `NSPanel`)
- **Global Hotkey:** Carbon `RegisterEventHotKey`
- **Launch at Login:** `SMAppService`
- **Methodology:** **VibeCoding** (AI-Assisted Development)

## 🚀 Getting Started

### Installation (Pre-built Binary)
1. Download `Kopya-macOS.zip` from the [Releases](https://github.com/doseyenc/Kopya/releases) page (Universal: Apple Silicon & Intel, macOS 14+).
2. Unzip it and move **Kopya.app** to your Applications folder.
3. The app is not notarized, so macOS will block the first launch. Right-click **Kopya.app** and choose **Open**, or run:
   ```bash
   xattr -cr /Applications/Kopya.app
   ```
4. To let Kopya paste for you, allow it in **System Settings → Privacy & Security → Accessibility**. Without this permission, Kopya still copies the item and you press <kbd>⌘</kbd><kbd>V</kbd> yourself.

### For Developers
Requires the Xcode Command Line Tools (`xcode-select --install`).

1. **Clone the repository:**
   ```bash
   git clone https://github.com/doseyenc/Kopya.git
   cd Kopya
   ```
2. **Build** (creates `build/Kopya.app`):
   ```bash
   ./build.sh
   ```
3. **Build, install to `~/Applications` and launch:**
   ```bash
   ./build.sh install
   ```

## 🔐 Privacy & Notes

- Your history is stored **only on your Mac** in `~/Library/Application Support/Kopya/` (readable only by your user account). Kopya makes no network requests and has no analytics. Delete that folder to wipe everything.
- History is stored as plain text, so use **Pause recording** before copying something sensitive from an app that doesn't mark it as concealed.
- <kbd>⌘</kbd><kbd>⇧</kbd><kbd>V</kbd> is also "Paste and Match Style" in some apps. While Kopya is running, Kopya receives the shortcut instead.
- Kopya adds itself to Login Items on first launch. You can turn this off with **Launch at login** in the ⚙ menu.
- Builds are ad-hoc signed, so after rebuilding from source you may need to re-enable Kopya under **Accessibility**.
- Regenerate the README screenshots with sample data (your real history is never read):
  ```bash
  build/Kopya.app/Contents/MacOS/Kopya --render-preview img/preview-dark.png --dark
  ```

## 🤝 Contributing
Contributions are what make the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

Distributed under the MIT License. See [`LICENSE`](LICENSE) for more information.
