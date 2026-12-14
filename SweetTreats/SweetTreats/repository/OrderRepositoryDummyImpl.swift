//
//  OrderRepositoryDummyImpl.swift
//  SweetTreats
//
//  Created by Taher Tlili on 14/12/2026.
//
import Combine

class OrderRepositoryDummyImpl: OrderRepository {
    @Published var order = Order()
}
