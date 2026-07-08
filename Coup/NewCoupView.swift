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
    @Binding var couponList: [Coupon]
    @Environment(\.dismiss) var dismiss
    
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
                self.addCoupon(expDate: self.expDate, companyName: self.companyName)
                dismiss()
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
    
    private func addCoupon(expDate: Date, companyName: String){
        let coupon = Coupon(expDate: expDate, companyName: companyName)
        couponList.append(coupon)
        print("Completed")
        
    }
    
}

#Preview {
    NewCoupView(companyName:"Apple", expDate: .now, couponList: .constant([]))
}
