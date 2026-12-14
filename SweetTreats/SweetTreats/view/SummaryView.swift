//
//  SummaryView.swift
//  SweetTreats
//
//  Created by Taher Tlili on 14/12/2026.
//
import SwiftUI

struct SummaryView: View {
    let order: Order
    let priceRepository = Injector.priceRepository
    let messageService = Injector.messageService
    @State var comment = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 16) {
                Image(imageName()).resizable().scaledToFit().frame(width: 100, height: 100)
                Text(messageService.summary(of: order))
            }
            Text(priceRepository.totalPrice(of: order), format: .currency(code: "EUR"))
            TextField("Your comment", text: $comment)
        }
        .frame(maxHeight: .infinity, alignment: .top)
        .padding()
        .navigationTitle("Your order")
    }
    func imageName() -> String {
        switch order.sweet {
        case .pancake:
            return "pancake"
        case .waffle:
            return "waffle"
        case .churros:
            return "churros"
        }
    }
}

