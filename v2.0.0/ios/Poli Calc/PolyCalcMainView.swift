import SwiftUI

struct PolyCalcMainView: View {
    @State private var path: NavigationPath = NavigationPath()
    
    var body: some View {
        NavStack(path: $path){
           PriceCalculatorView()
        }
    }
}

#Preview {
    PolyCalcMainView()
}
