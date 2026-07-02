//
//  Item.swift
//  Coup
//
//  Created by Tamara Landman on 7/1/26.
//

import Foundation
import SwiftData

@available(iOS 18.0, macOS 15.0, *)
@Model
class Coupon {
    var expDate: Date
    var companyName : String
    
    init(expDate: Date, companyName : String) {
        self.expDate = expDate
        self.companyName = companyName
        
        
    }
}
@available(iOS 18.0, macOS 15.0, *)
@Model
class GiftCard: Coupon {
    var amount: Double
    
    init(expDate: Date, companyName: String, amount: Double) {
        self.amount = amount
        super.init(expDate: expDate, companyName: companyName)
        
    }
        
    
}
