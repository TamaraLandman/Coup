//
//  CouponsView.swift
//  Coup
//
//  Created by Tamara Landman on 7/8/26.
//

import SwiftUI

struct CouponsView: View {
    @Binding var couponList: [Coupon]

    var body: some View {
        VStack{
            
        
            List {
                ForEach (couponList) { coupon in
                    Text(coupon.companyName)
                }
            }
        }
    }
}

#Preview {
    CouponsView(couponList: .constant([Coupon(expDate: .now, companyName: "Mock Sample")]))
}
