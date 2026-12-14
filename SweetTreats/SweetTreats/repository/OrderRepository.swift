//
//  OrderRepository.swift
//  SweetTreats
//
//  Created by Taher Tlili on 14/12/2026.
//
import Combine

protocol OrderRepository: ObservableObject {
    var order: Order { get }
}
