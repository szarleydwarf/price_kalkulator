import SwiftUI

struct PolyCalcMainView: View {
    @AppStorage(SettingsKey.appearance) private var appearance = Appearance.system
    
    @State private var path: NavigationPath = NavigationPath()
    @State private var isShowingSettings = false

    var body: some View {
        NavStack(path: $path){
           PriceCalculatorView()
                .toolbar {
                    ToolbarItemGroup(placement: .topBarLeading) {
                        Button("Settings", systemImage: "gear") { isShowingSettings = true }
                    }
                }
        }
        .sheet(isPresented: $isShowingSettings) { GeneralSettingsView() }
        .onChange(of: appearance, initial: true) { appearance.apply() }
    }
}

#Preview {
    PolyCalcMainView()
}
