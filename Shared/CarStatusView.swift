import SwiftUI

/// 深色豪车风车况卡片 —— App 内预览与小组件共用
struct CarStatusView: View {
    let status: CarStatus

    private let syncFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "HH:mm"
        return f
    }()

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // 顶部：品牌 + 同步时间
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 1) {
                    Text(status.brandName)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white)
                    Text(status.model)
                        .font(.system(size: 9))
                        .foregroundColor(.gray)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 1) {
                    HStack(spacing: 2) {
                        Circle()
                            .fill(Color.green)
                            .frame(width: 4, height: 4)
                        Text("已同步")
                            .font(.system(size: 8))
                            .foregroundColor(.gray)
                    }
                    Text(syncFormatter.string(from: status.syncDate))
                        .font(.system(size: 8))
                        .foregroundColor(.gray)
                }
            }

            // 中部：续航 + 油量/电量条
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(status.rangeKm)")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.white)
                    Text("总续航 (km)")
                        .font(.system(size: 9))
                        .foregroundColor(.gray)
                }
                Spacer()
                VStack(alignment: .leading, spacing: 5) {
                    levelRow(icon: "drop.fill", label: "油量", tint: .cyan, pct: status.fuelPercent)
                    levelRow(icon: "bolt.fill", label: "电量", tint: .green, pct: status.batteryPercent)
                }
                .frame(maxWidth: 110)
            }

            Rectangle()
                .fill(Color.white.opacity(0.12))
                .frame(height: 0.5)

            // 底部：胎压 + 状态
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    Text("胎压监测")
                        .font(.system(size: 8))
                        .foregroundColor(.gray)
                    HStack(spacing: 8) {
                        tire("左前", status.frontLeftPSI)
                        tire("右前", status.frontRightPSI)
                        tire("左后", status.rearLeftPSI)
                        tire("右后", status.rearRightPSI)
                    }
                }
                Spacer()
                VStack(alignment: .leading, spacing: 4) {
                    row(icon: status.locked ? "lock.fill" : "lock.open.fill",
                        text: status.locked ? "车辆已上锁" : "车辆未上锁",
                        tint: status.locked ? .green : .orange)
                    row(icon: "thermometer.medium",
                        text: "车内 \(status.tempC)°C",
                        tint: .orange)
                }
            }
        }
        .padding(12)
        .background(
            LinearGradient(colors: [Color(red: 0.08, green: 0.09, blue: 0.11),
                                    Color(red: 0.13, green: 0.14, blue: 0.17)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
        )
    }

    private func levelRow(icon: String, label: String, tint: Color, pct: Double) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack(spacing: 3) {
                Image(systemName: icon)
                    .font(.system(size: 8))
                    .foregroundColor(tint)
                Text(label)
                    .font(.system(size: 8))
                    .foregroundColor(.gray)
                Spacer()
                Text("\(Int(pct * 100))%")
                    .font(.system(size: 8, weight: .semibold))
                    .foregroundColor(.white)
            }
            ZStack(alignment: .leading) {
                Capsule().fill(Color.white.opacity(0.15)).frame(height: 4)
                Capsule().fill(tint).frame(width: max(4, 88 * pct), height: 4)
            }
        }
    }

    private func tire(_ name: String, _ psi: Double) -> some View {
        VStack(spacing: 1) {
            Text("\(psi, specifier: "%.1f")")
                .font(.system(size: 10, weight: .semibold))
                .foregroundColor(.white)
            Text(name)
                .font(.system(size: 7))
                .foregroundColor(.gray)
        }
    }

    private func row(icon: String, text: String, tint: Color) -> some View {
        HStack(spacing: 3) {
            Image(systemName: icon)
                .font(.system(size: 8))
                .foregroundColor(tint)
            Text(text)
                .font(.system(size: 8))
                .foregroundColor(.white.opacity(0.85))
        }
    }
}
