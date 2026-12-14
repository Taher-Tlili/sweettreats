//
//  Injector.swift
//  SweetTreats
//
//  Created by Taher Tlili on 14/12/2026.
//
class Injector {
    static let orderRepository = OrderRepositoryDummyImpl()
    static let priceRepository: PriceRepository = PriceRepositoryDummyImpl()
    static let messageService: MessageService = MessageServiceImpl()
}
