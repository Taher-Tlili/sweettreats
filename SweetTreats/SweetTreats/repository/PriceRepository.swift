//
//  PriceRepository.swift
//  SweetTreats
//
//  Created by Taher Tlili on 14/12/2026.
//
protocol PriceRepository {
    var whippedCreamPrice: Double { get }
    var hazelnutsPrice: Double { get }
    func sweetPrice(of order: Order) -> Double
    func toppingPrice(of topping: Topping) -> Double
    func totalPrice(of order: Order) -> Double
}


