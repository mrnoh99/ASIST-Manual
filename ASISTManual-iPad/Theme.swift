import SwiftUI

/// Visual language for the **iPad** edition of the facilitator app.
/// Layout is identical to the iPhone edition — only the palette differs
/// (indigo / plum / green instead of teal-blue / violet / amber).
enum Theme {
    static let basic = Color(red: 0.33, green: 0.30, blue: 0.58)     // indigo
    static let advanced = Color(red: 0.62, green: 0.28, blue: 0.45)  // plum
    static let appendix = Color(red: 0.28, green: 0.50, blue: 0.34)  // green
    static let crisis = Color(red: 0.78, green: 0.30, blue: 0.28)
    static let quote = Color(red: 0.33, green: 0.30, blue: 0.58)

    static func color(forTrack track: String) -> Color {
        switch track {
        case "심화모듈": return advanced
        case "별첨":     return appendix
        default:         return basic
        }
    }
}

extension View {
    func manualCard() -> some View {
        self
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}
