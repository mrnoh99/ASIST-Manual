import SwiftUI

struct AboutView: View {
    var body: some View {
        List {
            Section("프로그램 소개") {
                Text("ASIST(Adolescent Self-injury Intervention Skills Training)는 한국 청소년들의 자해행동 유형 분석에 기반해 개발된 집단 프로그램입니다. 4회기의 기본 모듈과 2회기의 선택 심화 모듈로 구성되며, 자해행동이 심각한 청소년의 경우 인지·해석 편향과 감정표현불능증을 다루는 심화 모듈을 추가로 진행할 수 있습니다.")
                    .font(.subheadline)
            }
            Section("진행자 유의사항") {
                Label("각 회기 45~50분, 주 1회 집단으로 진행합니다.", systemImage: "clock").font(.subheadline)
                Label("위험 수준이 높은 청소년은 개별 접근·전문 기관 연계를 고려하세요.", systemImage: "person.crop.circle.badge.exclamationmark").font(.subheadline)
                Label("자해뿐 아니라 수반되는 자살 위험을 함께 다루고 감소시키는 것이 목표입니다.", systemImage: "shield").font(.subheadline)
            }
            Section("개발") {
                LabeledContent("지은이", value: "서울대학교 어린이병원 기분과 불안 클리닉(MAY)")
                LabeledContent("발행처", value: "국립정신건강센터")
                LabeledContent("자료", value: "진행자 매뉴얼 및 안내서 (개정판)")
                LabeledContent("지원", value: "정신건강 R&D사업(HL19C0035)")
            }
            Section("주요 참고문헌") {
                Text("Seong et al. (2021). Frontiers in Psychology, 12.").font(.caption).foregroundStyle(.secondary)
                Text("Iyengar et al. (2018). Frontiers in Psychiatry, 9, 583.").font(.caption).foregroundStyle(.secondary)
                Text("보건복지부 (2019). 청소년 자해행동 예방 프로그램 개발 및 효과검증.").font(.caption).foregroundStyle(.secondary)
                Text("American Psychiatric Association (2013). DSM-5.").font(.caption).foregroundStyle(.secondary)
            }
            Section {
                Text("이 앱은 원 저작물(진행자 매뉴얼 및 안내서)의 내용을 진행 편의를 위해 디지털로 옮긴 것으로, 콘텐츠 저작권은 원 저작권자에게 있습니다.")
                    .font(.footnote).foregroundStyle(.secondary)
            }
        }
        .navigationTitle("정보")
    }
}
