import SwiftUI

struct ContentView: View {

    // MARK: - Managers
    @StateObject private var dailyLeftoverManager = DailyLeftoverManager()
    @StateObject private var salvageValueManager = SalvageValueManager()
    @StateObject private var disposalCostManager = DisposalCostManager()
    @StateObject private var overproductionManager = OverproductionPatternManager()

    var body: some View {
        TabView {

            // 1️⃣ Daily Leftovers
            DailyLeftoverListView()
                .environmentObject(dailyLeftoverManager)
                .tabItem {
                    Label("Leftovers", systemImage: "bag.fill")
                }

            // 2️⃣ Salvage Value
            SalvageValueListView()
                .environmentObject(salvageValueManager)
                .tabItem {
                    Label("Salvage", systemImage: "arrow.triangle.2.circlepath")
                }

            // 3️⃣ Disposal Cost
            DisposalCostListView()
                .environmentObject(disposalCostManager)
                .tabItem {
                    Label("Disposal", systemImage: "trash.fill")
                }

            // 4️⃣ Overproduction
            OverproductionPatternListView()
                .environmentObject(overproductionManager)
                .tabItem {
                    Label("Patterns", systemImage: "chart.bar.fill")
                }
        }
        .preferredColorScheme(.dark)
    }
}
