//
//  SearchBarView.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 09/08/2025.
//

import SwiftUI

struct SearchBarView: View {
    @Binding var searchText: String

    var body: some View {
        TextField("Search cities...", text: $searchText)
            .textFieldStyle(RoundedBorderTextFieldStyle())
            .padding(.horizontal)
    }
}
