import SwiftUI

/// Referral / crisis resources for facilitators to use and share.
struct CrisisView: View {
    var body: some View {
        List {
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    Label("전문 기관 연계 · 위기 대응", systemImage: "cross.case")
                        .font(.headline).foregroundStyle(Theme.crisis)
                    Text(CrisisResources.facilitatorNote)
                        .font(.subheadline).foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.vertical, 4)
            }
            Section("상담·위기 전화 (탭하여 연결)") {
                ForEach(CrisisResources.contacts) { contact in
                    ContactRow(contact: contact)
                }
            }
            Section {
                Text("생명이 위급한 상황이라면 즉시 112(경찰) 또는 119(구급)로 연락하세요.")
                    .font(.footnote).foregroundStyle(.secondary)
            }
        }
        .navigationTitle("위기 자원")
    }
}

private struct ContactRow: View {
    let contact: CrisisContact
    var body: some View {
        Button {
            if let url = URL(string: "tel://\(contact.number)"),
               UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
            }
        } label: {
            HStack(spacing: 14) {
                ZStack {
                    Circle().fill(Theme.crisis.opacity(0.15))
                    Image(systemName: "phone.fill").foregroundStyle(Theme.crisis)
                }
                .frame(width: 40, height: 40)
                VStack(alignment: .leading, spacing: 2) {
                    Text(contact.name).font(.headline).foregroundStyle(.primary)
                    Text(contact.note).font(.caption).foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer()
                Text(contact.display)
                    .font(.subheadline.bold().monospacedDigit())
                    .foregroundStyle(Theme.crisis)
            }
            .padding(.vertical, 4)
        }
        .buttonStyle(.plain)
    }
}
