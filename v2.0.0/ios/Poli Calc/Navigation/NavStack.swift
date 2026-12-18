//
//  NavStack.swift
//  Poli Calc
//
//  Created by Rad on 18/12/2026.
//

import SwiftUI

struct NavStack<Content: View>: View {
    @Binding var path: NavigationPath
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        NavigationStack(path: $path) {
            content()
//                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}
