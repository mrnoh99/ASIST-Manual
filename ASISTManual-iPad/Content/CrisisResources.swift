import Foundation

/// A crisis / support contact. In the facilitator app these double as referral
/// resources to share with youth and families.
struct CrisisContact: Identifiable {
    let id = UUID()
    let name: String
    let number: String
    let display: String
    let note: String
}

enum CrisisResources {
    static let contacts: [CrisisContact] = [
        CrisisContact(name: "자살예방 상담전화", number: "109", display: "109",
                      note: "24시간 자살·자해 위기 상담 (전화·문자)"),
        CrisisContact(name: "청소년 전화", number: "1388", display: "1388",
                      note: "청소년 상담 1388 · 카카오톡/문자 상담 가능"),
        CrisisContact(name: "정신건강 위기 상담전화", number: "15770199", display: "1577-0199",
                      note: "정신건강 위기 상담 · 지역 정신건강복지센터 연결"),
        CrisisContact(name: "한국 생명의 전화", number: "15889191", display: "1588-9191",
                      note: "24시간 위기 상담"),
        CrisisContact(name: "보건복지상담센터", number: "129", display: "129",
                      note: "보건복지 위기 대응 상담"),
        CrisisContact(name: "긴급 신고 (경찰)", number: "112", display: "112",
                      note: "생명이 위급한 응급 상황"),
        CrisisContact(name: "응급 의료 (구급)", number: "119", display: "119",
                      note: "응급 처치가 필요한 신체 위급 상황")
    ]

    static let facilitatorNote =
    "위험 수준이 높은 청소년(심각한 피부 손상 지속, 자살 사고·계획·시도)은 의료기관 등 " +
    "전문 기관과의 연계가 필요할 수 있습니다. 안전을 위해 보호자 소통이 필요한 경우, " +
    "청소년에게 고지한 뒤 긍정적 의사소통을 촉진하는 방향으로 진행하세요."
}
