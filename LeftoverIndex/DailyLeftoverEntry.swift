import Foundation
import SwiftUI
import Combine

// ======================================================
// MARK: - 1️⃣ Daily Leftover Entry
// ======================================================
struct DailyLeftoverEntry: Identifiable, Codable {
    var id = UUID()
    
    var date: String
    var productName: String
    var category: String
    var batchNumber: String
    var totalProduced: Int
    var totalSold: Int
    var unsoldQuantity: Int
    var unitPrice: Double
    var totalUnsoldValue: Double
    var shelfLocation: String
    var shiftClosed: String              // Morning / Evening
    var detectedBy: String
    var reasonForUnsold: String
    var repeatItem: Bool
    var notes: String
}

// ======================================================
// MARK: - 2️⃣ Salvage Value Entry
// ======================================================
struct SalvageValueEntry: Identifiable, Codable {
    var id = UUID()
    
    var date: String
    var productName: String
    var originalUnitPrice: Double
    var salvageUnitPrice: Double
    var quantitySalvaged: Int
    var totalSalvageValue: Double
    var salvageMethod: String            // Discount, Donation, Reuse
    var timeToSalvageHours: Int
    var staffResponsible: String
    var recoveryRatePercent: Double
    var relatedBatch: String
    var customerChannel: String
    var qualityAfterSalvage: String
    var successLevel: String
    var notes: String
}

// ======================================================
// MARK: - 3️⃣ Disposal Cost Entry
// ======================================================
struct DisposalCostEntry: Identifiable, Codable {
    var id = UUID()
    
    var date: String
    var productName: String
    var quantityDisposed: Int
    var disposalMethod: String           // Trash, Compost, Feed
    var disposalCostPerUnit: Double
    var totalDisposalCost: Double
    var reasonForDisposal: String
    var disposalTime: String
    var handledBy: String
    var hygieneRisk: String
    var regulatoryConcern: Bool
    var relatedBatch: String
    var preventable: Bool
    var incidentReported: Bool
    var notes: String
}

// ======================================================
// MARK: - 4️⃣ Overproduction Pattern Entry
// ======================================================
struct OverproductionPatternEntry: Identifiable, Codable {
    var id = UUID()
    
    var analysisDate: String
    var productName: String
    var category: String
    var averageDailyProduction: Int
    var averageDailySales: Int
    var averageLeftover: Int
    var recurringDaysPerWeek: Int
    var estimatedWeeklyLossValue: Double
    var rootCause: String
    var demandForecastAccuracyPercent: Double
    var productionAdjustmentSuggested: String
    var priorityLevel: String
    var supervisorName: String
    var reviewStatus: String
    var remarks: String
}

// ======================================================
// MARK: - 1️⃣ Daily Leftover Manager
// ======================================================
class DailyLeftoverManager: ObservableObject {
    @Published var entries: [DailyLeftoverEntry] = [] {
        didSet { save() }
    }
    private let key = "DailyLeftoverEntries"
    
    init() {
        load()
        if entries.isEmpty {
            entries = [
                DailyLeftoverEntry(
                    date: "2025-05-01",
                    productName: "White Loaf",
                    category: "Bread",
                    batchNumber: "WL-0501",
                    totalProduced: 200,
                    totalSold: 160,
                    unsoldQuantity: 40,
                    unitPrice: 2.5,
                    totalUnsoldValue: 100,
                    shelfLocation: "Rack A",
                    shiftClosed: "Evening",
                    detectedBy: "Supervisor",
                    reasonForUnsold: "Overproduction",
                    repeatItem: true,
                    notes: "Occurs mid-week consistently."
                ),
                DailyLeftoverEntry(
                    date: "2025-05-02",
                    productName: "Baguette",
                    category: "Bread",
                    batchNumber: "BG-0502",
                    totalProduced: 120,
                    totalSold: 95,
                    unsoldQuantity: 25,
                    unitPrice: 2.2,
                    totalUnsoldValue: 55,
                    shelfLocation: "Rack C",
                    shiftClosed: "Evening",
                    detectedBy: "Staff",
                    reasonForUnsold: "Low footfall",
                    repeatItem: false,
                    notes: "Rain affected sales."
                )
            ]
        }
    }
    
    func add(_ e: DailyLeftoverEntry) { entries.append(e) }
    func update(_ e: DailyLeftoverEntry) {
        if let i = entries.firstIndex(where: { $0.id == e.id }) { entries[i] = e }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func save() {
        if let data = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    private func load() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([DailyLeftoverEntry].self, from: data) {
            entries = decoded
        }
    }
}

// ======================================================
// MARK: - 2️⃣ Salvage Value Manager
// ======================================================
class SalvageValueManager: ObservableObject {
    @Published var entries: [SalvageValueEntry] = [] {
        didSet { save() }
    }
    private let key = "SalvageValueEntries"
    
    init() {
        load()
        if entries.isEmpty {
            entries = [
                SalvageValueEntry(
                    date: "2025-05-01",
                    productName: "White Loaf",
                    originalUnitPrice: 2.5,
                    salvageUnitPrice: 1.5,
                    quantitySalvaged: 30,
                    totalSalvageValue: 45,
                    salvageMethod: "Discount",
                    timeToSalvageHours: 2,
                    staffResponsible: "Manager",
                    recoveryRatePercent: 60,
                    relatedBatch: "WL-0501",
                    customerChannel: "Walk-in",
                    qualityAfterSalvage: "Good",
                    successLevel: "Moderate",
                    notes: "Sold during last hour."
                ),
                SalvageValueEntry(
                    date: "2025-05-02",
                    productName: "Baguette",
                    originalUnitPrice: 2.2,
                    salvageUnitPrice: 1.2,
                    quantitySalvaged: 15,
                    totalSalvageValue: 18,
                    salvageMethod: "Donation",
                    timeToSalvageHours: 4,
                    staffResponsible: "Supervisor",
                    recoveryRatePercent: 55,
                    relatedBatch: "BG-0502",
                    customerChannel: "Charity",
                    qualityAfterSalvage: "Acceptable",
                    successLevel: "High",
                    notes: "Partner NGO pickup."
                )
            ]
        }
    }
    
    func add(_ e: SalvageValueEntry) { entries.append(e) }
    func update(_ e: SalvageValueEntry) {
        if let i = entries.firstIndex(where: { $0.id == e.id }) { entries[i] = e }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func save() {
        if let data = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    private func load() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([SalvageValueEntry].self, from: data) {
            entries = decoded
        }
    }
}

// ======================================================
// MARK: - 3️⃣ Disposal Cost Manager
// ======================================================
class DisposalCostManager: ObservableObject {
    @Published var entries: [DisposalCostEntry] = [] {
        didSet { save() }
    }
    private let key = "DisposalCostEntries"
    
    init() {
        load()
        if entries.isEmpty {
            entries = [
                DisposalCostEntry(
                    date: "2025-05-01",
                    productName: "White Loaf",
                    quantityDisposed: 10,
                    disposalMethod: "Trash",
                    disposalCostPerUnit: 0.2,
                    totalDisposalCost: 2,
                    reasonForDisposal: "Stale",
                    disposalTime: "Night",
                    handledBy: "Cleaning Staff",
                    hygieneRisk: "Low",
                    regulatoryConcern: false,
                    relatedBatch: "WL-0501",
                    preventable: true,
                    incidentReported: false,
                    notes: "Could be reduced with better timing."
                ),
                DisposalCostEntry(
                    date: "2025-05-02",
                    productName: "Baguette",
                    quantityDisposed: 10,
                    disposalMethod: "Compost",
                    disposalCostPerUnit: 0.1,
                    totalDisposalCost: 1,
                    reasonForDisposal: "Hard texture",
                    disposalTime: "Evening",
                    handledBy: "Staff",
                    hygieneRisk: "Low",
                    regulatoryConcern: false,
                    relatedBatch: "BG-0502",
                    preventable: true,
                    incidentReported: false,
                    notes: "Candidate for feed reuse."
                )
            ]
        }
    }
    
    func add(_ e: DisposalCostEntry) { entries.append(e) }
    func update(_ e: DisposalCostEntry) {
        if let i = entries.firstIndex(where: { $0.id == e.id }) { entries[i] = e }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func save() {
        if let data = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    private func load() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([DisposalCostEntry].self, from: data) {
            entries = decoded
        }
    }
}

// ======================================================
// MARK: - 4️⃣ Overproduction Pattern Manager
// ======================================================
class OverproductionPatternManager: ObservableObject {
    @Published var entries: [OverproductionPatternEntry] = [] {
        didSet { save() }
    }
    private let key = "OverproductionPatternEntries"
    
    init() {
        load()
        if entries.isEmpty {
            entries = [
                OverproductionPatternEntry(
                    analysisDate: "2025-05-01",
                    productName: "White Loaf",
                    category: "Bread",
                    averageDailyProduction: 220,
                    averageDailySales: 170,
                    averageLeftover: 50,
                    recurringDaysPerWeek: 4,
                    estimatedWeeklyLossValue: 250,
                    rootCause: "Overestimated demand",
                    demandForecastAccuracyPercent: 72,
                    productionAdjustmentSuggested: "Reduce by 15%",
                    priorityLevel: "High",
                    supervisorName: "Operations Manager",
                    reviewStatus: "Pending",
                    remarks: "Immediate action required."
                ),
                OverproductionPatternEntry(
                    analysisDate: "2025-05-03",
                    productName: "Baguette",
                    category: "Bread",
                    averageDailyProduction: 130,
                    averageDailySales: 100,
                    averageLeftover: 30,
                    recurringDaysPerWeek: 3,
                    estimatedWeeklyLossValue: 180,
                    rootCause: "Weather sensitivity",
                    demandForecastAccuracyPercent: 68,
                    productionAdjustmentSuggested: "Reduce by 10%",
                    priorityLevel: "Medium",
                    supervisorName: "Bakery Manager",
                    reviewStatus: "Reviewed",
                    remarks: "Monitor for 2 weeks."
                )
            ]
        }
    }
    
    func add(_ e: OverproductionPatternEntry) { entries.append(e) }
    func update(_ e: OverproductionPatternEntry) {
        if let i = entries.firstIndex(where: { $0.id == e.id }) { entries[i] = e }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func save() {
        if let data = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    private func load() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([OverproductionPatternEntry].self, from: data) {
            entries = decoded
        }
    }
}
