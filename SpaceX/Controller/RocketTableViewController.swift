//
//  ViewController.swift
//  SpaceX
//
//  Created by Prem Kumar Gundu on 5/28/26.
//

import UIKit

protocol RocketProtocol{
    func getRocketData(for url: String) -> [Rocket]?
}

class RocketTableViewController: UIViewController {

    //MARK: Parameters
    
    var rocketsList : [Rocket]?
    var isInternetAvailable = false
    @IBOutlet weak var rocketTableView: UITableView!
    
    //MARK: ViewDidLoad Method
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        rocketsList = getRocketData(for: "https://google.com")
        rocketTableView.dataSource = self
        rocketTableView.delegate = self
        //rocketTableView.separatorColor = .lightGray
    }

}

//MARK: Extension for Data Source

extension RocketTableViewController: UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int{
        guard let rocketsList else {return 0}
        return rocketsList.count
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell{
        guard let rocketsList else {return UITableViewCell()}
        let cell = tableView.dequeueReusableCell(withIdentifier: Cells.RocketCell.rawValue) as? RocketTableViewCell
        let item = rocketsList[indexPath.row]
        cell?.loadData(item)
        //cell?.name.text = item.name
        return cell ?? UITableViewCell()
    }
    
}

//MARK: Extension for Delegate

extension RocketTableViewController: UITableViewDelegate{
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
        guard let rocketsList else {return}
        let destinationVC = self.storyboard?.instantiateViewController(withIdentifier: ViewController.DetailVC.rawValue) as? RocketDetailViewController
        if let detailVC = destinationVC{
            if let nav = navigationController{
                detailVC.title = rocketsList[indexPath.row].name
                detailVC.rocket = rocketsList[indexPath.row]
                nav.pushViewController(detailVC, animated: true)
                
            }else{
                print("No Navigation Controller")
            }
        }else{
            print("No Destination View Controller")
        }
    }
}

extension RocketTableViewController: RocketProtocol{
    func getRocketData(for url: String) -> [Rocket]? {
        if isInternetAvailable{
            return NetworkManager.sharedInstance.getRocketInfo(for: url)
        }
        
        return MockNetworkManager.sharedInstance.getRocketInfo(for: url)
    }
    
    
}

