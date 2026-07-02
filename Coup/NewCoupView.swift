//
//  NewCoupView.swift
//  Coup
//
//  Created by Tamara Landman on 7/2/26.
//

import SwiftUI

struct NewCoupView: View {
    @State var companyName: String
    @State var expDate: Date
    var body: some View {
        VStack{
            Text("Company Name:")
            TextField("Enter Company Name", text: $companyName)
                .font(.title)
                .padding()
                .background(Color(.systemGroupedBackground))
                .cornerRadius(20)
                .padding()
            DatePicker("Expiration Date", selection: $expDate)
                .datePickerStyle(.automatic)
                .padding()
                .padding()
            Button(action: {
                
            }) {
                Text("Add")
            }
            .padding()
            .backgroundExtensionEffect()
            .background(Color(.blue))
            .foregroundStyle(.white)
            .cornerRadius(30)
        }
    }
}

#Preview {
    NewCoupView(companyName:"Apple", expDate: .now)
}
