import UIKit

enum Theme {
    static let blue = UIColor(hex: 0x3A5BFF)
    static let amber = UIColor(hex: 0xFFB020)
    static let green = UIColor(hex: 0x22C38E)
}

extension UIColor {
    convenience init(hex: Int) {
        self.init(
            red: CGFloat((hex >> 16) & 0xFF) / 255,
            green: CGFloat((hex >> 8) & 0xFF) / 255,
            blue: CGFloat(hex & 0xFF) / 255,
            alpha: 1
        )
    }
}
