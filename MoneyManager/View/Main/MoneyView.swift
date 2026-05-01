//
//  Untitled 2.swift
//  MoneyManager
//
//  Created by 고은지 on 4/16/26.
//
import SwiftUI


struct MoneyView: View {
//    @ObservedObject var vm = TransactionViewModel()
    @ObservedObject var vm: TransactionViewModel
    
    var selectedTab: String
    let currentDate: Date
    
//    var filteredTransactions: [Transaction] {
//        vm.transactions.filter {
//            guard let date = MoneyRowView.dateParser.date(from: $0.date) else {return false}
//            return Calendar.current.isDate(date, equalTo: currentDate, toGranularity: .month)
//        }
//    }
    
    var grouped: [String: [Transaction]] {
//        Dictionary(grouping: filteredTransactions, by: { $0.date })
        Dictionary(grouping: vm.filteredTransactions(for: currentDate), by: { $0.date })
    }

    var sortedDates: [String] {
        grouped.keys.sorted(by: >)
    }
    
    var body: some View {
        ScrollView {
            LazyVStack (spacing: 10){
                ForEach(sortedDates, id: \.self) { date in
                    let transactionsItem = grouped[date]
                    VStack(spacing: 0) {
                        if(selectedTab == "一日"){
                            MoneyRowView(transactionsDate: date, transactionsItem: transactionsItem, selectedTab: selectedTab)
                        }
                    }
                }
            }
        }
        .background(Color.gray.opacity(0.1))
    }
}

//#Preview {
//    Money()
//}
