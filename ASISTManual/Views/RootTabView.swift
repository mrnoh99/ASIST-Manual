import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            NavigationStack { SessionListView() }
                .tabItem { Label("회기", systemImage: "list.bullet.rectangle") }

            NavigationStack { CurriculumView() }
                .tabItem { Label("교육과정", systemImage: "calendar") }

            NavigationStack { CrisisView() }
                .tabItem { Label("위기 자원", systemImage: "phone.bubble") }

            NavigationStack { AboutView() }
                .tabItem { Label("정보", systemImage: "info.circle") }
        }
    }
}

/// Home: sessions grouped by track (기본모듈 / 별첨 / 심화모듈).
struct SessionListView: View {
    private var tracks: [String] {
        var seen: [String] = []
        for s in ManualContent.sessions where !seen.contains(s.track) { seen.append(s.track) }
        return seen
    }

    var body: some View {
        List {
            Section {
                VStack(alignment: .leading, spacing: 6) {
                    Text("청소년 자해행동 예방과 개입 프로그램")
                        .font(.subheadline).foregroundStyle(.secondary)
                    Text("ASIST 진행자 매뉴얼")
                        .font(.title2.bold())
                    Text("각 회기의 목표·활동·진행 스크립트와 진행자 안내(배경 지식)를 담고 있습니다.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
                .padding(.vertical, 4)
            } footer: {
                Text(Attribution.shortCredit)
            }
            ForEach(tracks, id: \.self) { track in
                Section(track) {
                    ForEach(ManualContent.sessions.filter { $0.track == track }) { session in
                        NavigationLink {
                            SessionDetailView(session: session)
                        } label: {
                            SessionRow(session: session)
                        }
                    }
                }
            }
        }
        .navigationTitle("진행자 매뉴얼")
    }
}

private struct SessionRow: View {
    let session: MSession
    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle().fill(Theme.color(forTrack: session.track).opacity(0.15))
                Image(systemName: session.systemImage)
                    .foregroundStyle(Theme.color(forTrack: session.track))
                    .font(.title3)
            }
            .frame(width: 44, height: 44)
            VStack(alignment: .leading, spacing: 3) {
                Text(session.track == "별첨" ? session.title : "\(session.index)회기 · \(session.title)")
                    .font(.headline)
                Text(session.subtitle)
                    .font(.caption).foregroundStyle(.secondary).lineLimit(2)
            }
        }
        .padding(.vertical, 4)
    }
}
