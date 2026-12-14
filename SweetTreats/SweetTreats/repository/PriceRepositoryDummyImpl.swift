class PriceRepositoryDummyImpl: PriceRepository {
    let whippedCreamPrice = 0.95
    let hazelnutsPrice = 1.30

    func sweetPrice(of order: Order) -> Double {
        switch order.sweet {
        case .pancake:
            return order.kingSize ? 3.95 : 2.95
        case .waffle:
            return 3.50
        case .churros:
            if order.churrosCount == 5 {
                return 3.00
            } else if order.churrosCount == 10 {
                return 5.50
            } else {
                return 7.50
            }
        }
    }

    func toppingPrice(of topping: Topping) -> Double {
        switch topping {
        case .noTopping:
            return 0
        case .sugar:
            return 0.50
        case .chocolate:
            return 2.00
        case .marmalade:
            return 1.50
        }
    }

    func totalPrice(of order: Order) -> Double {
        var total = sweetPrice(of: order) + toppingPrice(of: order.topping)
        if order.whippedCream {
            total += whippedCreamPrice
        }
        if order.hazelnuts {
            total += hazelnutsPrice
        }
        return total
    }
}
