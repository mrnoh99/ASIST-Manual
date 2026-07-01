import Foundation

/// Original-work attribution (원저작자 표시). This app is a derivative digital
/// edition and is used **on condition that the original authors are credited**,
/// so these facts are surfaced on the home screen and the 정보 tab.
enum Attribution {
    static let programName = "청소년 자해행동 예방과 개입 프로그램 ASIST"
    static let work = "진행자 매뉴얼 및 안내서 (개정판)"
    static let authors = "서울대학교 어린이병원 기분과 불안 클리닉(Mood and Anxiety clinic of Youth: MAY)"
    static let publisher = "국립정신건강센터"
    static let supervisor = "김재원 교수 · 서울대학교병원 정신건강의학과 / 서울대학교어린이병원 소아정신과"
    static let grant = "보건복지부 정신건강 R&D사업 지원(HL19C0035)"

    /// One-line credit shown persistently (home screen footer).
    static let shortCredit =
    "원저작 · 서울대학교 어린이병원 기분과 불안 클리닉(MAY) · 발행 · 국립정신건강센터"

    /// Full notice shown on the 정보 tab.
    static let notice =
    "이 앱은 위 원저작물의 내용을 진행 편의를 위해 디지털로 옮긴 2차적 저작물이며, " +
    "원저작자 표시를 조건으로 사용됩니다. 모든 콘텐츠의 저작권은 원저작자(국립정신건강센터 / " +
    "서울대학교 어린이병원 기분과 불안 클리닉)에게 있습니다."
}
