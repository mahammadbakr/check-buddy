import UIKit

enum Icon: String {
    case settings = "gearshape"
    case externalLink = "arrow.up.right.square"
    case appearanceSystem = "circle.lefthalf.filled"
    case appearanceLight = "sun.max"
    case appearanceDark = "moon"
    case language = "globe"
    case terms = "doc.text"
    case support = "envelope"

    var image: UIImage? {
        UIImage(systemName: rawValue)
    }
}
