//
//  PriceCalculatorView.swift
//  Poli Calc
//
//  Created by Rad on 18/12/2026.
//


import SwiftUI

struct PriceCalculatorView: View {
    @AppStorage(SettingsKey.currency) private var currency = AppCurrency.automatic
    
    @Environment(\.locale) private var locale

    @State private var isShowingSetups = false
    @State private var replaced: (before: PriceDraft, after: PriceDraft)?
    
    @State private var draft = PriceDraft.stored()
    @State private var draftCostItem = DraftCostItem()
    @State private var isNaming = false
    @State private var isShowingCalculatorSettings = false
    
    @FocusState private var focus: Field?
    
    private enum Field: Hashable {
        case cost, profit, vat, item(UUID)
    }
    
    private var currencyCode: String {
        return currency.code(in: locale)
    }

    var body: some View {
        let result = draft.breakdown(locale: locale)

        Form {
            Section {
                PriceCalculatorLabel(
                    icon: "tag",
                    labelText: "Selling price",
                    currencyCode: currencyCode,
                    amount: amount(result?.grossPrice),
                    amountFont: .title.bold()
                )

                PriceCalculatorLabel(
                    icon: "banknote",
                    labelText: "You earn",
                    currencyCode: currencyCode,
                    amount: amount(result?.profit)
                )
               
                if let replaced, draft == replaced.after {
                    Button("Undo", systemImage: "arrow.uturn.backward") {
                        withAnimation { draft = replaced.before }
                    }
                }
            }
            
            Section("Your costs, without VAT") {
                field(Text("Cost"), text: $draft.cost, focus: .cost)
                ForEach(draft.items) { item in
                    field(Text(item.name), text: $draft[valueOf: item.id], focus: .item(item.id))
                        .swipeActions {
                            Button("Delete", role: .destructive) {
                                withAnimation { draft.delete(item) }
                            }
                            Button("Rename") { startNaming(item) }
                        }
                }
                Button("Add cost", systemImage: "plus") { startNaming(DraftCostItem()) }
                if let deleted = draft.deletedItems.last {
                    Button("Undo delete \(deleted.item.name)", systemImage: "arrow.uturn.backward") {
                        withAnimation { draft.undoDelete() }
                    }
                }
            }
            Section("Added on top") {
                field(Text("Profit %"), text: $draft.profitPercent, focus: .profit)
                field(Text("VAT %"), text: $draft.vatRate, focus: .vat)
            }
        }
        .navigationTitle("Price")
        .onChange(of: draft) { draft.store() }
        .alert("Name of the cost", isPresented: $isNaming) {
            TextField("e.g. Packaging", text: $draftCostItem.name)
            Button("Cancel", role: .cancel) {}
            Button("Save") {
                draft.save(draftCostItem)
                focus = .item(draftCostItem.id)
            }
        }
        .scrollDismissesKeyboard(.interactively)
        .sheet(isPresented: $isShowingSetups) { PriceSetupsView(draft: draft) { replaceDraft(with: draft.using($0)) } }
        .sheet(isPresented: $isShowingCalculatorSettings) { PriceCalcSettingsView() }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Menu("More", systemImage: "ellipsis.circle") {
                    Button("New calculation", systemImage: "square.and.pencil") {
                        replaceDraft(with: PriceDraft())
                    }
                    Button("My setups", systemImage: "list.bullet") { isShowingSetups = true }
                    Button("Price Calc Settings", systemImage: "gearshape.2") { isShowingCalculatorSettings = true }
                }
            }
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") { focus = nil }
            }
        }
    }

    private func replaceDraft(with new: PriceDraft) {
        focus = nil
        withAnimation {
            replaced = (before: draft, after: new)
            draft = new
        }
    }
    
    private func startNaming(_ item: DraftCostItem) {
        draftCostItem = item
        isNaming = true
    }

    private func field(_ title: Text, text: Binding<String>, focus field: Field) -> some View {
        LabeledContent {
            TextField(text: text, prompt: Text(verbatim: "0")) { title }
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.trailing)
                .focused($focus, equals: field)
                .accessibilityLabel(title)
        } label: {
            title
        }
    }

    private func amount(_ value: Decimal?) -> String {
        guard let value else { return "–" }
        return value.formatted(.number.precision(.fractionLength(2)).locale(locale))
    }
}

#Preview {
    NavigationStack { PriceCalculatorView() }
}
