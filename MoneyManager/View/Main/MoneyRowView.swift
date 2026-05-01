//
//  MoneyRowView.swift
//  MoneyManager
//
//  Created by 고은지 on 4/16/26.
//
import SwiftUI

struct MoneyRowView: View {
//    @StateObject var vm = TransactionViewModel()
    
    //    let i: Int
    let transactionsDate: String
    let transactionsItem: [Transaction]?
    
    var selectedTab: String
    
    static let dateParser: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()
    static let weekdayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ja_JP")
        formatter.dateFormat = "EEEE"
        return formatter
    }()
    //    var day: String {
    //        transactionsItem.date.split(separator: "-").last.map(String.init) ?? ""
    //    }
    
    var year: String {
        transactionsDate.split(separator: "-")[0].description
    }
    var month: String {
        transactionsDate.split(separator: "-")[1].description
    }
    var day: String {
        transactionsDate.split(separator: "-")[2].description
    }
    //    var weekday: String {
    //        let inputFormatter = DateFormatter()
    //        inputFormatter.dateFormat = "yyyy-MM-dd"
    //
    //        guard let date = inputFormatter.date(from: transactionsDate) else {
    //            return ""
    //        }
    //
    //        let outputFormatter = DateFormatter()
    //        outputFormatter.locale = Locale(identifier: "ja_JP")
    //        outputFormatter.dateFormat = "EEEE"
    //
    //        return outputFormatter.string(from: date)
    //    }
    var weekday: String {
        guard let date = Self.dateParser.date(from: transactionsDate) else { return "" }
        return Self.weekdayFormatter.string(from: date)
    }
    
    var income: Int {
        (transactionsItem ?? [])
            .filter{ $0.isIncome }
            .reduce(0) { $0 + $1.amount}
    }
    var expense: Int {
        (transactionsItem ?? [])
            .filter{ !$0.isIncome }
            .reduce(0) { $0 + $1.amount}
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                VStack{
                    Text("\(day)")
                        .font(.system(size: 25))
                        .fontWeight(.bold)
                }
                VStack(alignment: .leading, spacing: 2){
                    Text("\(year)年\(month)月")
                        .font(.system(size: 12))
                        .foregroundColor(.black.opacity(0.5))
                    Text("\(weekday)")
                        .font(.system(size: 10))
                        .foregroundColor(.white)
                        .padding(.horizontal, 4)
                        .padding(.vertical, 2)
                        .background(.black.opacity(0.3))
                        .cornerRadius(6)
                }
                Spacer()
                VStack{
                    Text("\(income)円")
                        .foregroundColor(.blue)
                        .font(.footnote)
                }
                .padding(.trailing, 10)
                VStack{
                    Text("\(expense)円")
                        .foregroundColor(.red)
                        .font(.footnote)
                }
            }
            
        }
        .padding(5)
        .frame(maxWidth: .infinity)
        .background(Color.white)
        
        Rectangle()
            .frame(height: 1)
            .frame(maxWidth: .infinity)
            .foregroundColor(Color(.systemGray5))
        
        VStack {
            ForEach(transactionsItem ?? []) { item in
                HStack {
                    VStack(alignment: .leading) {
                        Text(item.category)
                            .font(.caption)
                            .padding(.vertical, 4)
                        
                            .foregroundColor(.gray)
                    }
                    .frame(width: 80, alignment: .leading)
                    .padding(.trailing, 20)
                    
                    VStack(alignment: .leading) {
                        Text(item.title)
                            .font(.footnote)
                        Text(item.payment)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .padding(.leading, 4)
                    Spacer()
                    Text("\(item.amount)円")
                        .foregroundColor(item.isIncome ? .blue : .red)
                        .font(.footnote)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.white)
        
    }
    
}


