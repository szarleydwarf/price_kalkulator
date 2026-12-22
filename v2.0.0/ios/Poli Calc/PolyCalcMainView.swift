import SwiftUI

struct PolyCalcMainView: View {
    @AppStorage(SettingsKey.appearance) private var appearance = Appearance.system
    
    @State private var path: NavigationPath = NavigationPath()
    
    var body: some View {
        NavStack(path: $path){
           PriceCalculatorView()
        }
        .onChange(of: appearance, initial: true) { appearance.apply() }
    }
}

#Preview {
    PolyCalcMainView()
}
