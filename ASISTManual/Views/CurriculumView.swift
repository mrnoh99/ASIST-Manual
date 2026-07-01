import SwiftUI

/// At-a-glance program map (교육과정 안내표): tracks, sessions, durations,
/// and the worksheets each session touches.
struct CurriculumView: View {
    var body: some View {
        List {
            Section {
                Text("ASIST는 4회기의 기본 모듈과 2회기의 선택 심화 모듈로 구성됩니다. 각 회기는 45~50분, 주 1회 집단으로 진행합니다. 중학생 대상으로 개발되었으나 초등 고학년~고등학생까지 적용 가능합니다.")
                    .font(.subheadline)
            }
            ForEach(ManualContent.sessions) { session in
                Section {
                    ForEach(session.activities) { activity in
                        HStack(alignment: .top, spacing: 10) {
                            Text(activity.step)
                                .font(.caption.bold())
                                .foregroundStyle(Theme.color(forTrack: session.track))
                                .frame(minWidth: 26, alignment: .leading)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(activity.title).font(.subheadline)
                                if !activity.workbookRefs.isEmpty {
                                    Text("워크북 " + activity.workbookRefs.joined(separator: ", "))
                                        .font(.caption2).foregroundStyle(.secondary)
                                }
                            }
                            Spacer()
                            if !activity.duration.isEmpty {
                                Text(activity.duration)
                                    .font(.caption.monospacedDigit())
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(.vertical, 2)
                    }
                } header: {
                    Text(session.track == "별첨"
                         ? "별첨 · \(session.title)"
                         : "\(session.track) \(session.index)회기 · \(session.title)")
                }
            }
        }
        .navigationTitle("교육과정 안내")
    }
}
