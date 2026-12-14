//
//  OrderView.swift
//  SweetTreats
//
//  Created by Taher Tlili on 14/12/2026.
//
import SwiftUI

struct OrderView: View {
    @StateObject var repository = Injector.orderRepository
    let priceRepository = Injector.priceRepository

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Your sweet").font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text(priceRepository.sweetPrice(of: repository.order), format: .currency(code: "EUR"))
            }
            SweetView(order: $repository.order)
            Text("Topping").font(.headline)
            ToppingView(order: $repository.order)
            Text("Extras").font(.headline)
            ExtrasView(order: $repository.order)
            HStack {
                Text("Price").font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text(priceRepository.totalPrice(of: repository.order), format: .currency(code: "EUR"))
            }
            NavigationLink(destination: SummaryView(order: repository.order)) {
                Text("Order")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
        }
        .frame(maxHeight: .infinity, alignment: .top)
        .padding()
        .navigationTitle("Sweet Treats")
    }
}
