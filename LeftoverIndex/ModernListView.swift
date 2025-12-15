import SwiftUI

// ======================================================
// MARK: - 🎨 Color Palette
// ======================================================
extension Color {
    static let bakeryBrown = Color(hex: "8D6E63")
    static let wheatGold = Color(hex: "F2C94C")
    static let ovenRed = Color(hex: "EB5757")
    static let compostGreen = Color(hex: "27AE60")
    static let deepBg = Color(hex: "1C1C1E")
    static let cardBg = Color(hex: "2C2C2E")
    static let softText = Color(hex: "E5E5E7")
    static let mutedText = Color(hex: "9A9AA0")

    init(hex: String) {
        let hex = hex.replacingOccurrences(of: "#", with: "")
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        self.init(
            red: Double((int >> 16) & 0xff) / 255,
            green: Double((int >> 8) & 0xff) / 255,
            blue: Double(int & 0xff) / 255
        )
    }
}

// ======================================================
// MARK: - 🧱 Generic Modern List View
// ======================================================
struct ModernListView<Entry: Identifiable, Card: View, AddView: View, EditView: View>: View {

    let title: String
    let entries: [Entry]
    let addView: AddView
    let editView: (Entry) -> EditView
    let cardView: (Entry) -> Card
    let delete: (IndexSet) -> Void

    @State private var showAdd = false

    var body: some View {
        NavigationView {
            ZStack {
                Color.deepBg.ignoresSafeArea()

                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(entries) { entry in
                            NavigationLink {
                                editView(entry)
                            } label: {
                                cardView(entry)
                                    .contextMenu {
                                        Button(role: .destructive) {
                                            withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                                                if let i = entries.firstIndex(where: { $0.id == entry.id }) {
                                                    delete(IndexSet(integer: i))
                                                }
                                            }
                                        } label: {
                                            Label("Delete", systemImage: "trash.fill")
                                        }
                                    }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                    .padding(.bottom, 90)
                }
            }
            .navigationTitle(title)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAdd = true
                    } label: {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [.wheatGold, .bakeryBrown],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 44, height: 44)
                            .overlay(
                                Image(systemName: "plus")
                                    .font(.title3.bold())
                                    .foregroundColor(.black)
                            )
                    }
                }
            }
            .sheet(isPresented: $showAdd) {
                addView
            }
        }
        .preferredColorScheme(.dark)
    }
}

// ======================================================
// MARK: - 🧾 Card Building Blocks
// ======================================================
struct ModernCard<Content: View>: View {
    let content: Content
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        VStack(spacing: 0) {
            content
        }
        .background(Color.cardBg)
        .cornerRadius(18)
        .shadow(color: .black.opacity(0.45), radius: 12, y: 6)
    }
}

struct CardHeader: View {
    let title: String
    let subtitle: String
    let gradient: [Color]

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.title3.bold())
                .foregroundColor(.white)

            Text(subtitle)
                .font(.caption)
                .foregroundColor(.white.opacity(0.85))
        }
        .padding()
        .background(
            LinearGradient(
                colors: gradient,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }
}

struct StatItem: View {
    let label: String
    let value: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.headline)
                .foregroundColor(color)
            Text(label)
                .font(.caption2)
                .foregroundColor(.mutedText)
        }
        .frame(maxWidth: .infinity)
    }
}

struct CardFooter: View {
    let text: String

    var body: some View {
        HStack {
            Image(systemName: "calendar")
            Text(text)
            Spacer()
        }
        .font(.caption)
        .foregroundColor(.mutedText)
        .padding()
        .background(Color.black.opacity(0.15))
    }
}

// ======================================================
// MARK: - 1️⃣ Daily Leftovers
// ======================================================
struct DailyLeftoverListView: View {
    @EnvironmentObject var manager: DailyLeftoverManager

    var body: some View {
        ModernListView(
            title: "Daily Leftovers",
            entries: manager.entries,
            addView: AddEditDailyLeftoverView(entryToEdit: nil)
                .environmentObject(manager),
            editView: { AddEditDailyLeftoverView(entryToEdit: $0).environmentObject(manager) },
            cardView: { DailyLeftoverCard(entry: $0) },
            delete: manager.deleteItem
        )
    }
}

struct DailyLeftoverCard: View {
    let entry: DailyLeftoverEntry

    var body: some View {
        ModernCard {
            CardHeader(
                title: entry.productName,
                subtitle: "Unsold: \(entry.unsoldQuantity)",
                gradient: [.bakeryBrown, .wheatGold]
            )

            HStack {
                StatItem(label: "Produced", value: "\(entry.totalProduced)", color: .wheatGold)
                StatItem(label: "Sold", value: "\(entry.totalSold)", color: .green)
                StatItem(label: "Loss", value: "₹\(Int(entry.totalUnsoldValue))", color: .ovenRed)
            }
            .padding()

            CardFooter(text: entry.date)
        }
    }
}

// ======================================================
// MARK: - 2️⃣ Salvage Value
// ======================================================
struct SalvageValueListView: View {
    @EnvironmentObject var manager: SalvageValueManager

    var body: some View {
        ModernListView(
            title: "Salvage Recovery",
            entries: manager.entries,
            addView: AddEditSalvageValueView(entryToEdit: nil)
                .environmentObject(manager),
            editView: { AddEditSalvageValueView(entryToEdit: $0).environmentObject(manager) },
            cardView: { SalvageValueCard(entry: $0) },
            delete: manager.deleteItem
        )
    }
}

struct SalvageValueCard: View {
    let entry: SalvageValueEntry

    var body: some View {
        ModernCard {
            CardHeader(
                title: entry.productName,
                subtitle: entry.salvageMethod,
                gradient: [.wheatGold, .compostGreen]
            )

            HStack {
                StatItem(label: "Qty", value: "\(entry.quantitySalvaged)", color: .compostGreen)
                StatItem(label: "Recovered", value: "₹\(Int(entry.totalSalvageValue))", color: .wheatGold)
            }
            .padding()

            CardFooter(text: entry.date)
        }
    }
}

// ======================================================
// MARK: - 3️⃣ Disposal Cost
// ======================================================
struct DisposalCostListView: View {
    @EnvironmentObject var manager: DisposalCostManager

    var body: some View {
        ModernListView(
            title: "Disposal Loss",
            entries: manager.entries,
            addView: AddEditDisposalCostView(entryToEdit: nil)
                .environmentObject(manager),
            editView: { AddEditDisposalCostView(entryToEdit: $0).environmentObject(manager) },
            cardView: { DisposalCostCard(entry: $0) },
            delete: manager.deleteItem
        )
    }
}

struct DisposalCostCard: View {
    let entry: DisposalCostEntry

    var body: some View {
        ModernCard {
            CardHeader(
                title: entry.productName,
                subtitle: entry.disposalMethod,
                gradient: [.ovenRed, .bakeryBrown]
            )

            HStack {
                StatItem(label: "Disposed", value: "\(entry.quantityDisposed)", color: .ovenRed)
                StatItem(label: "Cost", value: "₹\(Int(entry.totalDisposalCost))", color: .wheatGold)
            }
            .padding()

            CardFooter(text: entry.date)
        }
    }
}

// ======================================================
// MARK: - 4️⃣ Overproduction Patterns
// ======================================================
struct OverproductionPatternListView: View {
    @EnvironmentObject var manager: OverproductionPatternManager

    var body: some View {
        ModernListView(
            title: "Overproduction",
            entries: manager.entries,
            addView: EmptyView(),
            editView: { _ in EmptyView() },
            cardView: { OverproductionPatternCard(entry: $0) },
            delete: manager.deleteItem
        )
    }
}

struct OverproductionPatternCard: View {
    let entry: OverproductionPatternEntry

    var body: some View {
        ModernCard {
            CardHeader(
                title: entry.productName,
                subtitle: entry.priorityLevel,
                gradient: [.bakeryBrown, .ovenRed]
            )

            HStack {
                StatItem(label: "Avg Leftover", value: "\(entry.averageLeftover)", color: .ovenRed)
                StatItem(label: "Weekly Loss", value: "₹\(Int(entry.estimatedWeeklyLossValue))", color: .wheatGold)
            }
            .padding()

            CardFooter(text: entry.analysisDate)
        }
    }
}
