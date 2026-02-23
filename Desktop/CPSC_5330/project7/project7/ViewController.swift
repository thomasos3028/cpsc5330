//
//  ViewController.swift
//  project7
//
//  Created by Thomas Shaffer on 2/22/26.
//

import Foundation
import UIKit

class ViewController: UITableViewController {

    // MARK: - Data (Controller uses Model)

    let cities: [project7.City] = [

        project7.City(name: "New York", state: "NY",
             population: "8.5 Million",
             fact: "Known as the Big Apple."),

        project7.City(name: "Los Angeles", state: "CA",
             population: "4 Million",
             fact: "Home of Hollywood."),

        project7.City(name: "Chicago", state: "IL",
             population: "2.7 Million",
             fact: "Famous for deep dish pizza."),

        project7.City(name: "Houston", state: "TX",
             population: "2.3 Million",
             fact: "Home of NASA's Johnson Space Center."),

        project7.City(name: "Phoenix", state: "AZ",
             population: "1.6 Million",
             fact: "Known for desert heat."),

        project7.City(name: "Philadelphia", state: "PA",
             population: "1.5 Million",
             fact: "Birthplace of America."),

        project7.City(name: "San Antonio", state: "TX",
             population: "1.4 Million",
             fact: "Home of the Alamo."),

        project7.City(name: "San Diego", state: "CA",
             population: "1.4 Million",
             fact: "Beautiful beaches."),

        project7.City(name: "Dallas", state: "TX",
             population: "1.3 Million",
             fact: "Major business hub."),

        project7.City(name: "Austin", state: "TX",
             population: "1 Million",
             fact: "Live music capital.")
    ]


    // MARK: - TableView Data Source

    override func tableView(_ tableView: UITableView,
                            numberOfRowsInSection section: Int) -> Int {
        return cities.count
    }

    override func tableView(_ tableView: UITableView,
                            cellForRowAt indexPath: IndexPath)
    -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "cell",
            for: indexPath
        )

        let city = cities[indexPath.row]

        cell.textLabel?.text = city.name
        cell.detailTextLabel?.text = city.state

        return cell
    }


    // MARK: - Pass Data Using Segue

    override func prepare(for segue: UIStoryboardSegue,
                          sender: Any?) {

        if segue.identifier == "showDetail" {

            let destination =
                segue.destination as! DetailViewController

            if let indexPath =
                tableView.indexPathForSelectedRow {

                destination.city =
                    cities[indexPath.row]
            }
        }
    }
}

