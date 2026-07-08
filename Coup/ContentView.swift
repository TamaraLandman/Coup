//
//  ContentView.swift
//  Coup
//
//  Created by Tamara Landman on 7/1/26.
//

import SwiftUI
import SwiftData

struct
ContentView: View {
    @State var showNewCoup: Bool = false
    @State var couponList: [Coupon] = []
    
    
    var body: some View {
        TabView {
            // Pass the data down to the display view
            CouponsView(couponList: $couponList)
                .tabItem {
                    Label("My Coupons", systemImage: "ticket")
                }
            VStack{
                Text("Welcome to Coup")
                    .font(.system(size:40))
                //.fontWeight(.black)
                Spacer()
                Button {
                    self.showNewCoup = true
                } label: {
                    Image(systemName: "plus")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .padding(50)
                        .background(Color.blue)
                        .clipShape(Circle())
                        .offset(y: 10)
                }
                
                .sheet(isPresented: $showNewCoup) {
                    NewCoupView(companyName: "", expDate: .now, couponList: $couponList )
                }
                
            }
            
            //        if showNewCoup{
            //            NewCoupView(companyName: "", expDate: .now)
        }
        
    }
}
//}



#Preview {
    ContentView()
}
