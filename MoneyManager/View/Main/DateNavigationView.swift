//
//  DateNavigationView.swift
//  MoneyManager
//
//  Created by 고은지 on 4/17/26.
//
import SwiftUI

struct DateNavigationView: View {
    // @Binding = 부모가 가진 값을 자식이 그대로 공유하고 수정까지 할 수 있게 해주는 것
    @Binding var currentDate: Date
    
    var yearMonthText: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy年M月"
        return formatter.string(from: currentDate)
    }
    
    func changeMonth(by value: Int) { // by: 외부에서 부를 때 쓰는 이름, value: 함수 안에서 쓰는 변수 이름 (둘 다 변경해도 됨)
        if let newDate = Calendar.current.date(byAdding: .month, value: value, to: currentDate) { // currentDate에서 value만큼 월을 더하거나 빼서 새 날짜를 만든다
            currentDate = newDate
        }
    }
    
    var body: some View {
        HStack(spacing: 0) {
            Image(systemName: "chevron.left")
                .onTapGesture {
                    changeMonth(by: -1)
                }
            Spacer()
            Text(yearMonthText)
                .font(.headline)
            Spacer()
            Image(systemName: "chevron.right")
                .onTapGesture {
                    changeMonth(by: 1)
                }
        }
        .padding(10)
    }
}
