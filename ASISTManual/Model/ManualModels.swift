import Foundation

/// One facilitator session (회기). Mirrors the printed 진행자 매뉴얼 structure:
/// objectives, timed activities with scripts, background guidance (안내서),
/// and any quiz answer keys.
struct MSession: Identifiable {
    let id: String
    let track: String          // 기본모듈 / 심화모듈 / 별첨
    let index: Int
    let title: String          // 이해하기, 생각하기 …
    let subtitle: String
    let systemImage: String
    let totalDuration: String  // e.g. "45~50분"
    let objectives: [String]
    let activities: [MActivity]
    let guidance: [GuidanceNote]
    let quizKeys: [QuizKey]
}

/// A single timed step within a session.
struct MActivity: Identifiable {
    let id: String
    let step: String           // "1", "2", "별첨" …
    let title: String
    let duration: String       // "10분"
    let workbookRefs: [String] // ["#1"] — worksheet numbers in the youth workbook
    let leadIn: String?        // short description of the step's purpose
    let scripts: [ScriptLine]  // facilitator quotes / directions in order
    let focus: String?         // 주안점 / caution
}

/// A line of the facilitator's guide: either a spoken script or a direction.
struct ScriptLine: Identifiable {
    let id = UUID()
    enum Kind { case quote, direction }
    let kind: Kind
    let text: String

    static func quote(_ t: String) -> ScriptLine { .init(kind: .quote, text: t) }
    static func direction(_ t: String) -> ScriptLine { .init(kind: .direction, text: t) }
}

/// Background knowledge for facilitators (진행자 안내서).
struct GuidanceNote: Identifiable {
    let id = UUID()
    let heading: String
    let points: [String]
}

/// An answer key for an in-session quiz.
struct QuizKey: Identifiable {
    let id = UUID()
    let title: String          // "워크북 #6"
    let note: String?
    let answers: [QuizAnswer]
}

struct QuizAnswer: Identifiable {
    let id = UUID()
    let item: String           // "①" or "1"
    let answer: String         // "O" / "X" / free text
    let reason: String?
}
