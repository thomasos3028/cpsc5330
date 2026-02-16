//
//  ResultsViewController.swift
//  Project6
//
//  Created by Thomas Shaffer on 2/15/26.
//

import Foundation
import UIKit

class ResultsViewController: UIViewController {

    // MARK: - Data received from first screen

    var usdAmount: Int = 0

    var selectedCurrencies: [String] = []


    // MARK: - Model

    let model = CurrencyModel()


    // MARK: - Outlets

    @IBOutlet weak var usdLabel: UILabel!

    @IBOutlet weak var currency1Label: UILabel!
    @IBOutlet weak var currency2Label: UILabel!
    @IBOutlet weak var currency3Label: UILabel!
    @IBOutlet weak var currency4Label: UILabel!


    // MARK: - View Did Load

    override func viewDidLoad() {
        super.viewDidLoad()

        displayResults()
    }


    // MARK: - Display conversion results

    func displayResults() {

        // Show original USD amount
        usdLabel.text = "USD: \(usdAmount)"


        // Put labels in array for easier handling
        let labels = [
            currency1Label,
            currency2Label,
            currency3Label,
            currency4Label
        ]


        // Clear all labels first
        for label in labels {
            label?.text = ""
        }


        // Fill labels only for selected currencies
        for i in 0..<selectedCurrencies.count {

            let currency = selectedCurrencies[i]

            let result = model.convert(
                usd: usdAmount,
                currency: currency
            )

            labels[i]?.text = "\(currency): \(String(format: "%.2f", result))"
        }
    }
}
