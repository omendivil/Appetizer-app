//
//  ApetizerListView.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/9/25.
//

import SwiftUI

struct ListView: View {
    @StateObject var viewModel = ListViewModel()
    
    var body: some View {
        ZStack {
            NavigationView {
                List(viewModel.appetizers) { appetizer in
                    ListCellView(appetizer: appetizer)
                        .listRowSeparator(.hidden)
                        .onTapGesture {
                            viewModel.selectedAppetizer = appetizer
                            viewModel.isShowingDescription = true
                        }
                }
                .navigationTitle("Food Menu")
                .listStyle(.plain)
                .disabled(viewModel.isShowingDescription)
            }
            .task {
                viewModel.getAppetizers()
            }
            .blur(radius: viewModel.isShowingDescription ? 20: 0)
            
            if viewModel.isShowingDescription {
                DescriptionView(appetizer: viewModel.selectedAppetizer!, isShowingDescription: $viewModel.isShowingDescription)
            }
            
            if viewModel.isLoading {
                LoadingView()
            }
        }
        .alert(item: $viewModel.alertItem) { alertItem in
            Alert(title: alertItem.title, message: alertItem.message, dismissButton: alertItem.dismissButton)
        }
    }
}

#Preview {
    ListView()
}
