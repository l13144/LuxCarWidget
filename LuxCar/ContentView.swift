import SwiftUI

struct ContentView: View {
    @State private var brandIndex = 0
    private let brands: [(name: String, model: String)] = [
        ("Mercedes-Benz", "S 500 L 4MATIC"),
        ("BMW", "740Li 尊享型"),
        ("Porsche", "Panamera 4S"),
        ("Audi", "A8L 55 TFSI")
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("桌面小组件预览")
                        .font(.headline)
                        .foregroundColor(.primary)

                    CarStatusView(status: previewStatus)
                        .cornerRadius(14)

                    Text("切换品牌风格（小组件内置奔驰风格，切换仅影响此预览）")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    HStack(spacing: 8) {
                        ForEach(0..<brands.count, id: \.self) { i in
                            Button {
                                brandIndex = i
                            } label: {
                                Text(brands[i].name)
                                    .font(.system(size: 11, weight: .semibold))
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(brandIndex == i ? Color.blue : Color.gray.opacity(0.2))
                                    .foregroundColor(brandIndex == i ? .white : .primary)
                                    .cornerRadius(8)
                            }
                        }
                    }

                    GroupBox {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("如何添加小组件", systemImage: "rectangle.on.rectangle")
                                .font(.subheadline.bold())
                            Text("1. 长按桌面空白处进入编辑模式\n2. 点左上角 + 搜索「Leoobot」\n3. 选择中尺寸小组件添加\n4. 小组件数据为模拟演示数据，随时间自动变化")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.vertical, 4)
                    }

                    Text("本应用为个人娱乐项目，仅显示模拟数据，与任何汽车厂商无关。")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                .padding()
            }
            .navigationTitle("Leoobot")
        }
    }

    private var previewStatus: CarStatus {
        var s = CarStatus.demo()
        s.brandName = brands[brandIndex].name
        s.model = brands[brandIndex].model
        return s
    }
}
