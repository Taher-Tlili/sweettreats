//
//  SweetView.swift
//  SweetTreats
//
//  Created by Taher Tlili on 14/12/2026.
//
import SwiftUI

struct SweetView: View {
    @Binding var order: Order

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 16) {
                RadioButton(title: "Pancake", isSelected: order.sweet == .pancake) {
                    select(.pancake)
                }
                Image("pancake").resizable().scaledToFit().frame(width: 40, height: 40)
                Toggle("King size", isOn: $order.kingSize)
                    .disabled(order.sweet != .pancake)
            }
            HStack(spacing: 16) {
                RadioButton(title: "Waffle", isSelected: order.sweet == .waffle) {
                    select(.waffle)
                }
                Image("waffle").resizable().scaledToFit().frame(width: 40, height: 40)
            }
            HStack(spacing: 16) {
                RadioButton(title: "Churros", isSelected: order.sweet == .churros) {
                    select(.churros)
                }
                Image("churros").resizable().scaledToFit().frame(width: 40, height: 40)
                .frame(maxWidth: .infinity, alignment: .leading)
                Button("-") {
                    order.churrosCount -= 5
                }
                .buttonStyle(.bordered)
                .disabled(order.sweet != .churros || order.churrosCount <= 5)
                Button("+") {
                    order.churrosCount += 5
                }
                .buttonStyle(.bordered)
                .disabled(order.sweet != .churros || order.churrosCount >= 15)
                Text("\(order.churrosCount)")
            }
        }
    }

    private func select(_ sweet: Sweet) {
        order.sweet = sweet
        if sweet != .pancake {
            order.kingSize = false
        }
        if sweet == .churros {
            if order.topping == .marmalade {
                order.topping = .noTopping
            }
            order.whippedCream = false
            order.hazelnuts = false
        }
    }
}

struct ToppingView: View {
    @Binding var order: Order
    let priceRepository = Injector.priceRepository

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            row(title: "None", topping: .noTopping)
            row(title: "Sugar", topping: .sugar)
            row(title: "Chocolate", topping: .chocolate)
            row(title: "Marmalade", topping: .marmalade)
                .disabled(order.sweet == .churros)
        }
    }

    private func row(title: String, topping: Topping) -> some View {
        HStack {
            RadioButton(title: title, isSelected: order.topping == topping) {
                order.topping = topping
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if topping == .noTopping {
                Text("free")
            } else {
                Text(priceRepository.toppingPrice(of: topping), format: .currency(code: "EUR"))
            }
        }
    }
}

struct ExtrasView: View {
    @Binding var order: Order
    let priceRepository = Injector.priceRepository

    var body: some View {
        VStack(spacing: 16) {
            Toggle(isOn: $order.whippedCream) {
                HStack {
                    Text("Whipped cream")
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text(priceRepository.whippedCreamPrice, format: .currency(code: "EUR"))
                }
            }
            Toggle(isOn: $order.hazelnuts) {
                HStack {
                    Text("Hazelnuts")
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text(priceRepository.hazelnutsPrice, format: .currency(code: "EUR"))
                }
            }
        }
        .disabled(order.sweet == .churros)
    }
}

struct RadioButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: isSelected ? "largecircle.fill.circle" : "circle")
                Text(title)
            }
        }
    }
}
