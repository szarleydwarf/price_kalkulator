//
//  PriceSetupsView.swift
//  Poli Calc
//
//  Created by Rad on 20/12/2026.
//


import SwiftUI

struct PriceSetupsView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var list = PriceSetupList.stored()

    let draft: PriceDraft
    let onPick: (PriceSetup) -> Void

    var body: some View {
        NavigationStack {
            List {
                Section {
                    if list.canAdd(draft) {
                        Button("Save current setup", systemImage: "plus") {
                            withAnimation { list.add(draft) }
                        }
                    }
                } footer: {
                    Text("Up to \(PriceSetupList.limit) different setups. The product cost is not saved. Swipe left to delete.")
                }
                
                ForEach(list.setups) { setup in
                    Section {
                        Button {
                            onPick(setup)
                            dismiss()
                        } label: {
                            row(setup)
                        }
                        .swipeActions {
                            Button("Delete", role: .destructive) {
                                withAnimation { list.delete(setup) }
                            }
                        }
                    } header: {
                        Text("Setup: \(list.number(of: setup))")
                    }
                }
            }
            .navigationTitle("My setups")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
            }
            .onChange(of: list) { list.store() }
        }
        .presentationDetents([.medium, .large])
    }

    private func row(_ setup: PriceSetup) -> some View {
        let changes = setup.changes()
        return VStack(alignment: .leading, spacing: 6) {
            if changes.isEmpty { Text("Standard setup") }
            ForEach(changes.indices, id: \.self) { index in
                label(changes[index])
            }
        }
        .foregroundStyle(Color.primary)
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private func label(_ change: SetupChange) -> some View {
        switch change {
        case let .set(name, value):
            Label {
                Text("\(name) \(value)")
            } icon: {
                Image(systemName: "checkmark").foregroundStyle(Color.green)
                    .accessibilityLabel("Added")
            }
        case let .removed(name):
            Label {
                Text(name)
            } icon: {
                Image(systemName: "xmark").foregroundStyle(Color.red)
                    .accessibilityLabel("Removed")
            }
        }
    }
}
