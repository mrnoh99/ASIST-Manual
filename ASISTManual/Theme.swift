import SwiftUI

/// Visual language for the facilitator app. A slightly deeper, more
/// "professional" palette than the youth workbook, since the audience is
/// clinicians and program facilitators.
enum Theme {
    static let basic = Color(red: 0.20, green: 0.44, blue: 0.55)      // teal-blue
    static let advanced = Color(red: 0.47, green: 0.38, blue: 0.62)   // violet
    static let appendix = Color(red: 0.62, green: 0.45, blue: 0.20)   // amber
    static let crisis = Color(red: 0.78, green: 0.30, blue: 0.28)
    static let quote = Color(red: 0.20, green: 0.44, blue: 0.55)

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
