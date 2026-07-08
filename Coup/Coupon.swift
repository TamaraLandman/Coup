//
//  Item.swift
//  Coup
//
//  Created by Tamara Landman on 7/1/26.
//

import Foundation
import SwiftData


@Model
class Coupon: Identifiable {
    var expDate: Date
    var companyName : String
    var id = UUID()
    
    init(expDate: Date, companyName : String) {
        self.expDate = expDate
        self.companyName = companyName
        
        
    }
}
@available(iOS 26, *)

@Model
class GiftCard: Coupon {
    var amount: Double
    
    init(expDate: Date, companyName: String, amount: Double) {
        self.amount = amount
        super.init(expDate: expDate, companyName: companyName)
        
    }
        
    
}


@available(iOS 26, *)

@Model
class PromoCode: Coupon {
    var percentDiscount: Double
    
    init(expDate: Date, companyName: String, percentDiscount: Double) {
        self.percentDiscount = percentDiscount / 100
        super.init(expDate: expDate, companyName: companyName)
        
    }
        
    
}
