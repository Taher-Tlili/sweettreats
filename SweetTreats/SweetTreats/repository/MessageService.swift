//
//  MessageService.swift
//  SweetTreats
//
//  Created by Taher Tlili on 14/12/2026.
//
protocol MessageService {
    func summary(of order: Order) -> String
    func message(of order: Order, comment: String) -> String
}

class MessageServiceImpl: MessageService {
    func summary(of order: Order) -> String {
        var text = ""
        switch order.sweet {
        case .pancake:
            text = order.kingSize ? "Pancake king size" : "Pancake"
        case .waffle:
            text = "Waffle"
        case .churros:
            text = "\(order.churrosCount) churros"
        }

        var additions = extras(of: order)
        if order.topping != .noTopping {
            additions = [name(of: order.topping)] + additions
        }
        if !additions.isEmpty {
            text += " with " + additions.joined(separator: ", ")
        }
        return text
    }

    func message(of order: Order, comment: String) -> String {
        var sweetLine = ""
        switch order.sweet {
        case .pancake:
            sweetLine = "pancake: " + (order.kingSize ? "king size" : "normal")
        case .waffle:
            sweetLine = "waffle: 1"
        case .churros:
            sweetLine = "churros: \(order.churrosCount)"
        }

        let list = extras(of: order)
        let extrasText = list.isEmpty ? "none" : list.joined(separator: ", ")

        return """
        My order:
        * \(sweetLine)
        * topping: \(name(of: order.topping))
        * extras: \(extrasText)

        My comment:
        \(comment)
        """
    }

    private func name(of topping: Topping) -> String {
        switch topping {
        case .noTopping:
            return "none"
        case .sugar:
            return "sugar"
        case .chocolate:
            return "chocolate"
        case .marmalade:
            return "marmalade"
        }
    }

    private func extras(of order: Order) -> [String] {
        var list: [String] = []
        if order.whippedCream {
            list.append("whipped cream")
        }
        if order.hazelnuts {
            list.append("hazelnuts")
        }
        return list
    }
}
