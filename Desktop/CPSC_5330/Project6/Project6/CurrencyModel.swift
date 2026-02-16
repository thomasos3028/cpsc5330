//
//  CurrencyModel.swift
//  Project6
//
//  Created by Thomas Shaffer on 2/15/26.
//
import Foundation

struct CurrencyModel {

    // Conversion rates relative to USD
    let rates: [String: Double] = [
        "EUR": 0.92,
        "GBP": 0.78,
        "JPY": 150.0,
        "CAD": 1.35
    ]

    // Function to convert USD to selected currency
    func convert(usd: Int, currency: String) -> Double {

        guard let rate = rates[currency] else {
            return 0.0
        }

        return Double(usd) * rate
    }
}
