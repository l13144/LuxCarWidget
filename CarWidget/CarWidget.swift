import WidgetKit
import SwiftUI

@main
struct CarWidgetBundle: WidgetBundle {
    var body: some Widget {
        LuxCarWidget()
    }
}

struct StatusEntry: TimelineEntry {
    let date: Date
    let status: CarStatus
}

struct CarStatusProvider: TimelineProvider {
    func placeholder(in context: Context) -> StatusEntry {
        StatusEntry(date: Date(), status: CarStatus.demo())
    }

    func getSnapshot(in context: Context, completion: @escaping (StatusEntry) -> Void) {
        completion(StatusEntry(date: Date(), status: CarStatus.demo()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<StatusEntry>) -> Void) {
        var entries: [StatusEntry] = []
        let now = Date()
        for i in 0..<8 {
            let d = now.addingTimeInterval(Double(i) * 1800) // 每 30 分钟一个时间点
            entries.append(StatusEntry(date: d, status: CarStatus.demo(for: d)))
        }
        completion(Timeline(entries: entries, policy: .atEnd))
    }
}

struct LuxCarWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "LuxCarWidget", provider: CarStatusProvider()) { entry in
            CarWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Leoobot")
        .description("Ace Lee Roboot 出品 · 仿豪车车况小组件（模拟数据）")
        .supportedFamilies([.systemMedium])
    }
}

struct CarWidgetEntryView: View {
    var entry: StatusEntry

    var body: some View {
        CarStatusView(status: entry.status)
    }
}
