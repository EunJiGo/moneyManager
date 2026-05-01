//
//  HeaderView.swift
//  MoneyManager
//
//  Created by 고은지 on 4/17/26.
//
import SwiftUI

struct HeaderView: View {
    var body: some View {
        VStack(spacing: 0)      {
            HStack(spacing: 0) {
                Image(systemName: "magnifyingglass")
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text("家計簿")
                    .font(.headline)
                    .frame(maxWidth: .infinity, alignment: .center)
                HStack(spacing: 6) {
                    Image(systemName: "star")
                    Image(systemName: "list.star")
                }.frame(maxWidth: .infinity, alignment: .trailing)
                
            }
            .padding(10)
        }
    }
}
