//
//  ViewController.swift
//  Project6
//
//  Created by Thomas Shaffer on 2/15/26.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var usdTextField: UITextField!

    @IBOutlet weak var switch1: UISwitch!
    @IBOutlet weak var switch2: UISwitch!
    @IBOutlet weak var switch3: UISwitch!
    @IBOutlet weak var switch4: UISwitch!

    @IBOutlet weak var errorLabel: UILabel!

    // MARK: - Variables (Controller State)

    var usdAmount: Int = 0

    var selectedCurrencies: [String] = []

    let model = CurrencyModel()


    // MARK: - View Did Load

    override func viewDidLoad() {
        super.viewDidLoad()

        errorLabel.text = ""
    }


    // MARK: - Validate Input (INTEGER ONLY)

    func validateInput() -> Bool {

        guard let text = usdTextField.text,
              let amount = Int(text) else {

            errorLabel.text = "Please enter a valid integer amount"
            return false
        }

        usdAmount = amount
        errorLabel.text = ""

        return true
    }


    // MARK: - Get Selected Currencies From Switches

    func getSelectedCurrencies() {

        selectedCurrencies = []

        if switch1.isOn {
            selectedCurrencies.append("EUR")
        }

        if switch2.isOn {
            selectedCurrencies.append("GBP")
        }

        if switch3.isOn {
            selectedCurrencies.append("JPY")
        }

        if switch4.isOn {
            selectedCurrencies.append("CAD")
        }
    }


    // MARK: - Convert Button Pressed

    @IBAction func convertPressed(_ sender: UIButton) {

        // validate integer input
        if validateInput() {

            // collect selected switches
            getSelectedCurrencies()

            // go to results screen
            performSegue(withIdentifier: "showResults", sender: nil)
        }
    }


    // MARK: - Pass Data To ResultsViewController

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {

        if segue.identifier == "showResults" {

            let destination = segue.destination as! ResultsViewController

            destination.usdAmount = usdAmount

            destination.selectedCurrencies = selectedCurrencies
        }
    }

}

