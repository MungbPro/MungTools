import AppKit

/// Two highlighted shortcuts at the top of the menu for the separate
/// "mung tools - clipboard" app. Shown only when that app is installed;
/// the folders themselves are chosen by that app through its links.
@MainActor
enum ClipboardFolders {
    static let bundleIdentifier = "local.mung.clipboard"

    enum Folder: String {
        case today
        case all

        var title: String {
            switch self {
            case .today: tr("Today's Clipboard Folder", "今天的剪贴板文件夹")
            case .all: tr("All Clipboard Days", "全部剪贴板日期")
            }
        }

        var symbol: String { self == .today ? "folder.fill" : "square.stack.3d.up.fill" }
        var color: NSColor { self == .today ? .systemBlue : .systemOrange }
        /// Same keys as the clipboard app's system-wide shortcuts (⌃⌥⌘T, ⌃⌥⌘A).
        var key: String { self == .today ? "t" : "a" }
        var link: URL { URL(string: "mung-tools-clipboard://open/\(rawValue)")! }
    }

    static var isInstalled: Bool {
        NSWorkspace.shared.urlForApplication(withBundleIdentifier: bundleIdentifier) != nil
    }

    static func menuItem(_ folder: Folder, target: AnyObject, action: Selector) -> NSMenuItem {
        let item = NSMenuItem(title: folder.title, action: action, keyEquivalent: folder.key)
        item.keyEquivalentModifierMask = [.control, .option, .command]
        item.target = target
        item.representedObject = folder.rawValue
        item.attributedTitle = NSAttributedString(string: folder.title, attributes: [
            .font: NSFont.boldSystemFont(ofSize: NSFont.systemFontSize),
        ])
        let config = NSImage.SymbolConfiguration(paletteColors: [folder.color])
        item.image = NSImage(systemSymbolName: folder.symbol, accessibilityDescription: nil)?.withSymbolConfiguration(config)
        return item
    }

    @discardableResult
    static func open(_ folder: Folder) -> Bool {
        NSWorkspace.shared.open(folder.link)
    }
}
