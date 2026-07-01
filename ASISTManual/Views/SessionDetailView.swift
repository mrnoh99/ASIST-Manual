import SwiftUI

/// Full detail for one session: header, objectives, activities (with scripts),
/// quiz answer keys, and facilitator background guidance.
struct SessionDetailView: View {
    let session: MSession
    private var tint: Color { Theme.color(forTrack: session.track) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                header
                objectives
                ForEach(session.activities) { activity in
                    ActivityCard(activity: activity, tint: tint)
                }
                if !session.quizKeys.isEmpty {
                    SectionHeader(title: "O/X 퀴즈 정답", tint: tint)
                    ForEach(session.quizKeys) { key in
                        QuizKeyCard(key: key, tint: tint)
                    }
                }
                if !session.guidance.isEmpty {
                    SectionHeader(title: "진행자 안내서 (배경 지식)", tint: tint)
                    ForEach(session.guidance) { note in
                        GuidanceCard(note: note, tint: tint)
                    }
                }
            }
            .padding(20)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(session.track == "별첨" ? session.title : "\(session.index)회기")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(session.track).font(.caption).foregroundStyle(tint)
            Text(session.title).font(.title.bold())
            Text(session.subtitle).font(.subheadline).foregroundStyle(.secondary)
            Label(session.totalDuration, systemImage: "clock")
                .font(.caption).foregroundStyle(.secondary)
                .padding(.top, 2)
        }
    }

    private var objectives: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("회기 목표", systemImage: "target").font(.headline).foregroundStyle(tint)
            ForEach(Array(session.objectives.enumerated()), id: \.offset) { _, obj in
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "checkmark.square").foregroundStyle(tint).font(.caption)
                    Text(obj).font(.subheadline).fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .manualCard()
    }
}

private struct SectionHeader: View {
    let title: String
    let tint: Color
    var body: some View {
        Text(title)
            .font(.title3.bold())
            .foregroundStyle(tint)
            .padding(.top, 4)
    }
}

private struct ActivityCard: View {
    let activity: MActivity
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text(activity.step)
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .frame(minWidth: 22)
                    .padding(.vertical, 3).padding(.horizontal, 6)
                    .background(tint)
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                Text(activity.title).font(.headline)
                Spacer(minLength: 0)
            }

            HStack(spacing: 8) {
                if !activity.duration.isEmpty {
                    Tag(text: activity.duration, system: "clock", tint: tint)
                }
                ForEach(activity.workbookRefs, id: \.self) { ref in
                    Tag(text: "워크북 \(ref)", system: "book", tint: tint)
                }
            }

            if let leadIn = activity.leadIn {
                Text(leadIn).font(.subheadline).foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            ForEach(activity.scripts) { line in
                ScriptRow(line: line, tint: tint)
            }

            if let focus = activity.focus {
                HStack(alignment: .top, spacing: 6) {
                    Image(systemName: "exclamationmark.triangle").font(.caption)
                    Text(focus).font(.caption)
                }
                .foregroundStyle(.orange)
                .padding(.top, 2)
            }
        }
        .manualCard()
    }
}

private struct ScriptRow: View {
    let line: ScriptLine
    let tint: Color

    var body: some View {
        switch line.kind {
        case .quote:
            HStack(alignment: .top, spacing: 8) {
                RoundedRectangle(cornerRadius: 2).fill(tint).frame(width: 3)
                Text("“\(line.text)”")
                    .font(.subheadline)
                    .italic()
                    .fixedSize(horizontal: false, vertical: true)
            }
        case .direction:
            HStack(alignment: .top, spacing: 8) {
                Image(systemName: "arrow.turn.down.right")
                    .font(.caption).foregroundStyle(.secondary)
                Text(line.text)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

private struct Tag: View {
    let text: String
    let system: String
    let tint: Color
    var body: some View {
        Label(text, systemImage: system)
            .font(.caption2.bold())
            .foregroundStyle(tint)
            .padding(.vertical, 3).padding(.horizontal, 7)
            .background(tint.opacity(0.12))
            .clipShape(Capsule())
    }
}

private struct QuizKeyCard: View {
    let key: QuizKey
    let tint: Color
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(key.title).font(.headline)
            if let note = key.note {
                Text(note).font(.caption).foregroundStyle(.secondary)
            }
            ForEach(key.answers) { a in
                HStack(alignment: .top, spacing: 10) {
                    Text(a.item).font(.subheadline.bold()).frame(minWidth: 20, alignment: .leading)
                    Text(a.answer)
                        .font(.subheadline.bold())
                        .foregroundStyle(.white)
                        .frame(minWidth: 26)
                        .padding(.vertical, 2)
                        .background(tint)
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    if let reason = a.reason {
                        Text(reason).font(.caption).foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    Spacer(minLength: 0)
                }
            }
        }
        .manualCard()
    }
}

private struct GuidanceCard: View {
    let note: GuidanceNote
    let tint: Color
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(note.heading).font(.headline).foregroundStyle(tint)
            ForEach(Array(note.points.enumerated()), id: \.offset) { _, point in
                HStack(alignment: .top, spacing: 8) {
                    Text("•").foregroundStyle(tint)
                    Text(point).font(.subheadline).fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .manualCard()
    }
}
