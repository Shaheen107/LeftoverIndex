import SwiftUI

// ======================================================
// MARK: - 1️⃣ Add / Edit Daily Leftover
// ======================================================
struct AddEditDailyLeftoverView: View {
    @EnvironmentObject var manager: DailyLeftoverManager
    @Environment(\.dismiss) var dismiss
    let entryToEdit: DailyLeftoverEntry?
    
    @State private var date = Date()
    @State private var productName = ""
    @State private var category = ""
    @State private var batchNumber = ""
    @State private var totalProduced = ""
    @State private var totalSold = ""
    @State private var unitPrice = ""
    @State private var shelfLocation = ""
    @State private var shiftClosed = ""
    @State private var detectedBy = ""
    @State private var reasonForUnsold = ""
    @State private var repeatItem = false
    @State private var notes = ""
    
    var body: some View {
        Form {
            Section("Production") {
                TextField("Product Name", text: $productName)
                TextField("Category", text: $category)
                TextField("Batch Number", text: $batchNumber)
                TextField("Total Produced", text: $totalProduced).keyboardType(.numberPad)
                TextField("Total Sold", text: $totalSold).keyboardType(.numberPad)
                TextField("Unit Price", text: $unitPrice).keyboardType(.decimalPad)
            }
            
            Section("Tracking") {
                TextField("Shelf Location", text: $shelfLocation)
                TextField("Shift Closed", text: $shiftClosed)
                TextField("Detected By", text: $detectedBy)
                TextField("Reason for Unsold", text: $reasonForUnsold)
                Toggle("Repeat Item", isOn: $repeatItem)
                DatePicker("Date", selection: $date, displayedComponents: .date)
            }
            
            Section("Notes") {
                TextField("Notes", text: $notes)
            }
        }
        .navigationTitle(entryToEdit == nil ? "Add Leftover" : "Edit Leftover")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") { save() }
            }
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
            }
        }
        .onAppear { load() }
    }
    
    private func save() {
        let produced = Int(totalProduced) ?? 0
        let sold = Int(totalSold) ?? 0
        let unsold = max(produced - sold, 0)
        let price = Double(unitPrice) ?? 0
        
        let entry = DailyLeftoverEntry(
            id: entryToEdit?.id ?? UUID(),
            date: fmt(date),
            productName: productName,
            category: category,
            batchNumber: batchNumber,
            totalProduced: produced,
            totalSold: sold,
            unsoldQuantity: unsold,
            unitPrice: price,
            totalUnsoldValue: Double(unsold) * price,
            shelfLocation: shelfLocation,
            shiftClosed: shiftClosed,
            detectedBy: detectedBy,
            reasonForUnsold: reasonForUnsold,
            repeatItem: repeatItem,
            notes: notes
        )
        
        entryToEdit == nil ? manager.add(entry) : manager.update(entry)
        dismiss()
    }
    
    private func load() {
        guard let e = entryToEdit else { return }
        productName = e.productName
        category = e.category
        batchNumber = e.batchNumber
        totalProduced = "\(e.totalProduced)"
        totalSold = "\(e.totalSold)"
        unitPrice = "\(e.unitPrice)"
        shelfLocation = e.shelfLocation
        shiftClosed = e.shiftClosed
        detectedBy = e.detectedBy
        reasonForUnsold = e.reasonForUnsold
        repeatItem = e.repeatItem
        notes = e.notes
        date = parse(e.date)
    }
}

// ======================================================
// MARK: - 2️⃣ Add / Edit Salvage Value
// ======================================================
struct AddEditSalvageValueView: View {
    @EnvironmentObject var manager: SalvageValueManager
    @Environment(\.dismiss) var dismiss
    let entryToEdit: SalvageValueEntry?
    
    @State private var date = Date()
    @State private var productName = ""
    @State private var originalUnitPrice = ""
    @State private var salvageUnitPrice = ""
    @State private var quantitySalvaged = ""
    @State private var salvageMethod = ""
    @State private var staffResponsible = ""
    @State private var customerChannel = ""
    @State private var qualityAfterSalvage = ""
    @State private var successLevel = ""
    @State private var notes = ""
    
    var body: some View {
        Form {
            Section("Salvage Info") {
                TextField("Product Name", text: $productName)
                TextField("Original Unit Price", text: $originalUnitPrice).keyboardType(.decimalPad)
                TextField("Salvage Unit Price", text: $salvageUnitPrice).keyboardType(.decimalPad)
                TextField("Quantity Salvaged", text: $quantitySalvaged).keyboardType(.numberPad)
                TextField("Salvage Method", text: $salvageMethod)
            }
            
            Section("Tracking") {
                TextField("Staff Responsible", text: $staffResponsible)
                TextField("Customer Channel", text: $customerChannel)
                TextField("Quality After Salvage", text: $qualityAfterSalvage)
                TextField("Success Level", text: $successLevel)
                DatePicker("Date", selection: $date, displayedComponents: .date)
            }
            
            Section("Notes") {
                TextField("Notes", text: $notes)
            }
        }
        .navigationTitle(entryToEdit == nil ? "Add Salvage" : "Edit Salvage")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") { save() }
            }
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
            }
        }
        .onAppear { load() }
    }
    
    private func save() {
        let qty = Int(quantitySalvaged) ?? 0
        let salvagePrice = Double(salvageUnitPrice) ?? 0
        
        let entry = SalvageValueEntry(
            id: entryToEdit?.id ?? UUID(),
            date: fmt(date),
            productName: productName,
            originalUnitPrice: Double(originalUnitPrice) ?? 0,
            salvageUnitPrice: salvagePrice,
            quantitySalvaged: qty,
            totalSalvageValue: Double(qty) * salvagePrice,
            salvageMethod: salvageMethod,
            timeToSalvageHours: 0,
            staffResponsible: staffResponsible,
            recoveryRatePercent: 0,
            relatedBatch: "",
            customerChannel: customerChannel,
            qualityAfterSalvage: qualityAfterSalvage,
            successLevel: successLevel,
            notes: notes
        )
        
        entryToEdit == nil ? manager.add(entry) : manager.update(entry)
        dismiss()
    }
    
    private func load() {
        guard let e = entryToEdit else { return }
        productName = e.productName
        originalUnitPrice = "\(e.originalUnitPrice)"
        salvageUnitPrice = "\(e.salvageUnitPrice)"
        quantitySalvaged = "\(e.quantitySalvaged)"
        salvageMethod = e.salvageMethod
        staffResponsible = e.staffResponsible
        customerChannel = e.customerChannel
        qualityAfterSalvage = e.qualityAfterSalvage
        successLevel = e.successLevel
        notes = e.notes
        date = parse(e.date)
    }
}

// ======================================================
// MARK: - 3️⃣ Add / Edit Disposal Cost
// ======================================================
struct AddEditDisposalCostView: View {
    @EnvironmentObject var manager: DisposalCostManager
    @Environment(\.dismiss) var dismiss
    let entryToEdit: DisposalCostEntry?
    
    @State private var date = Date()
    @State private var productName = ""
    @State private var quantityDisposed = ""
    @State private var disposalMethod = ""
    @State private var disposalCostPerUnit = ""
    @State private var reasonForDisposal = ""
    @State private var handledBy = ""
    @State private var hygieneRisk = ""
    @State private var notes = ""
    
    var body: some View {
        Form {
            Section("Disposal") {
                TextField("Product Name", text: $productName)
                TextField("Quantity Disposed", text: $quantityDisposed).keyboardType(.numberPad)
                TextField("Disposal Method", text: $disposalMethod)
                TextField("Cost Per Unit", text: $disposalCostPerUnit).keyboardType(.decimalPad)
            }
            
            Section("Tracking") {
                TextField("Reason", text: $reasonForDisposal)
                TextField("Handled By", text: $handledBy)
                TextField("Hygiene Risk", text: $hygieneRisk)
                DatePicker("Date", selection: $date, displayedComponents: .date)
            }
            
            Section("Notes") {
                TextField("Notes", text: $notes)
            }
        }
        .navigationTitle(entryToEdit == nil ? "Add Disposal" : "Edit Disposal")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") { save() }
            }
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
            }
        }
        .onAppear { load() }
    }
    
    private func save() {
        let qty = Int(quantityDisposed) ?? 0
        let cost = Double(disposalCostPerUnit) ?? 0
        
        let entry = DisposalCostEntry(
            id: entryToEdit?.id ?? UUID(),
            date: fmt(date),
            productName: productName,
            quantityDisposed: qty,
            disposalMethod: disposalMethod,
            disposalCostPerUnit: cost,
            totalDisposalCost: Double(qty) * cost,
            reasonForDisposal: reasonForDisposal,
            disposalTime: "",
            handledBy: handledBy,
            hygieneRisk: hygieneRisk,
            regulatoryConcern: false,
            relatedBatch: "",
            preventable: true,
            incidentReported: false,
            notes: notes
        )
        
        entryToEdit == nil ? manager.add(entry) : manager.update(entry)
        dismiss()
    }
    
    private func load() {
        guard let e = entryToEdit else { return }
        productName = e.productName
        quantityDisposed = "\(e.quantityDisposed)"
        disposalMethod = e.disposalMethod
        disposalCostPerUnit = "\(e.disposalCostPerUnit)"
        reasonForDisposal = e.reasonForDisposal
        handledBy = e.handledBy
        hygieneRisk = e.hygieneRisk
        notes = e.notes
        date = parse(e.date)
    }
}

// ======================================================
// MARK: - Date Helpers
// ======================================================
private func fmt(_ d: Date) -> String {
    let f = DateFormatter()
    f.dateFormat = "yyyy-MM-dd"
    return f.string(from: d)
}

private func parse(_ s: String) -> Date {
    let f = DateFormatter()
    f.dateFormat = "yyyy-MM-dd"
    return f.date(from: s) ?? Date()
}
