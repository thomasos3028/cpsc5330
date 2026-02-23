//
//  DetailViewController.swift
//  project7
//
//  Created by Thomas Shaffer on 2/22/26.
//

import Foundation
import UIKit

class DetailViewController: UIViewController {

    var city: project7.City?

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var stateLabel: UILabel!
    @IBOutlet weak var populationLabel: UILabel!
    @IBOutlet weak var factLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()

        if let city = city {

            nameLabel.text = city.name
            stateLabel.text = "State: \(city.state)"
            populationLabel.text = "Population: \(city.population)"
            factLabel.text = city.fact
        }
    }
}
