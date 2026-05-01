//
//  SummaryView.swift
//  MoneyManager
//
//  Created by 고은지 on 4/17/26.
//
import SwiftUI
struct SummaryView: View {
    // @Binding = 부모가 가진 값을 자식이 그대로 공유하고 수정까지 할 수 있게 해주는 것
    @Binding var currentDate: Date
    @ObservedObject var vm: TransactionViewModel
    
//    let transactions: [Transaction]
//    
//    var filteredTransactions: [Transaction] {
//        transactions.filter {
//            guard let date = MoneyRowView.dateParser.date(from: $0.date) else {return false}
//            return Calendar.current.isDate(date, equalTo: currentDate, toGranularity: .month)
//        }
//    }
    
    var income: Int {
//        filteredTransactions
        vm.filteredTransactions(for: currentDate)
            .filter{$0.isIncome}
            .reduce(0) {$0 + $1.amount}
    }
    
    var expense: Int {
//        filteredTransactions
        vm.filteredTransactions(for: currentDate)
            .filter{$0.isIncome == false}
            .reduce(0) {$0 + $1.amount}
    }
    
    var total: Int {
        income - expense
    }
    
    var body: some View {
        VStack {
            HStack {
                Text("収入")
                    .frame(maxWidth: .infinity)
                    .font(.footnote)
                    .foregroundColor(.black.opacity(0.7))
                Text("支出")
                    .frame(maxWidth: .infinity)
                    .font(.footnote)
                    .foregroundColor(.black.opacity(0.7))
                Text("合計")
                    .frame(maxWidth: .infinity)
                    .font(.footnote)
                    .foregroundColor(.black.opacity(0.7))
            }

            HStack {
                Text("\(income)円")
                    .frame(maxWidth: .infinity)
                    .font(.footnote)
                    .foregroundColor(.blue)
                Text("\(expense)円")
                    .frame(maxWidth: .infinity)
                    .font(.footnote)
                    .foregroundColor(.red)
                Text("\(total)円")
                    .frame(maxWidth: .infinity)
                    .font(.footnote)
            }
        }
        .padding(.vertical, 5)
    }
}
