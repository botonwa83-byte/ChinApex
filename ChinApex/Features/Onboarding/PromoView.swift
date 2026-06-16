import SwiftUI

// MARK: - 启动广告页（家族约定：宣传页 + 特殊能力 + 开发者署名 Top King）

struct PromoView: View {
    var onEnter: () -> Void

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.apexStarBlue, Color.apexBackground],
                startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: Spacing.xl) {
                    Spacer(minLength: 40)

                    // 品牌
                    VStack(spacing: Spacing.sm) {
                        Image(systemName: "scroll.fill")
                            .font(.system(size: 56))
                            .foregroundColor(.white)
                        Text("语文登顶")
                            .font(.system(size: 34, weight: .black, design: .serif))
                            .foregroundColor(.white)
                        Text("ChinApex · 语文制高点")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.85))
                    }

                    // 特殊能力
                    VStack(spacing: Spacing.sm) {
                        Text("解锁特殊能力")
                            .font(.caption).foregroundColor(.white.opacity(0.8))
                        Text("🩻 阅卷人之眼")
                            .font(.system(size: 24, weight: .bold, design: .serif))
                            .foregroundColor(.apexGold)
                        Text("看穿采分点，把语文从玄学变成踩点得分")
                            .font(.footnote)
                            .foregroundColor(.white.opacity(0.9))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, Spacing.xxl)
                    }
                    .padding(.vertical, Spacing.lg)
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(Radius.card)
                    .padding(.horizontal, Spacing.xl)

                    // 数据
                    HStack(spacing: Spacing.xl) {
                        promoStat("64", "必背篇目")
                        promoStat("采分点", "逐题透视")
                        promoStat("2", "解法对照")
                    }

                    Spacer(minLength: 20)

                    Button(action: onEnter) {
                        Text("进入制高点")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.apexLava)
                            .cornerRadius(Radius.inner)
                    }
                    .padding(.horizontal, Spacing.xl)

                    Text("开发者 · Top King")
                        .font(.caption2)
                        .foregroundColor(.white.opacity(0.6))
                        .padding(.bottom, Spacing.xl)
                }
                .readableWidth(520)
                .frame(maxWidth: .infinity)
            }
        }
    }

    private func promoStat(_ value: String, _ label: String) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundColor(.white)
            Text(label)
                .font(.caption2)
                .foregroundColor(.white.opacity(0.8))
        }
    }
}
