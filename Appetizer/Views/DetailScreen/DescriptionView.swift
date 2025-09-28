//
//  DescriptionView.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/10/25.
//

import SwiftUI

struct DescriptionView: View {
    @EnvironmentObject var order: Order
    
    let appetizer: Appetizer
    @Binding var isShowingDescription: Bool
    
    var body: some View {
        VStack {
            RemoteImage(urlString: appetizer.imageURL)
                .aspectRatio(contentMode: .fill)
                .frame(width: 300, height: 225)
            
            
            VStack {
                Text(appetizer.name)
                    .padding()
                Text(appetizer.description)
                    .multilineTextAlignment(.center)
                    .font(.body)
                    .padding()
                
                HStack(spacing: 40) {
                    NutritionInfo(title: "Protein:", value: "\(appetizer.protein)g")
                    NutritionInfo(title: "Carbs:", value: "\(appetizer.carbs)g")
                    NutritionInfo(title: "Calories:", value: "\(appetizer.calories)kcal")
                }
            }
            Spacer()
            Button {
                order.add(appetizer)
                isShowingDescription = false
            }label : {
                Text("$\(appetizer.price, specifier: "%.2f)") - Add to Order")
            }
            .modifier(StandardButtonStyle())
            .padding(.bottom, 15)
        }
        .frame(width: 300, height: 525)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 40)
        .overlay(Button {
            isShowingDescription = false
        } label : {
            XDismissButton()
        }, alignment: .topTrailing)
    }
}

#Preview {
    DescriptionView(appetizer: MockData.orderItemOne, isShowingDescription: .constant(true))
}

struct NutritionInfo: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack (spacing: 5){
            Text(title)
            
            Text(value)
                .bold()
                .foregroundStyle(Color(.gray))
        }
    }
    
}

