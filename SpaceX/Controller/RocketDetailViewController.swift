//
//  RocketDetailViewController.swift
//  SpaceX
//
//  Created by Prem Kumar Gundu on 5/28/26.
//

import UIKit

//MARK: Protocals

protocol loadDetailData{
    func loadRocketData()
}

class RocketDetailViewController: UIViewController{
    
    //MARK: Outlets
    
    @IBOutlet weak var rocketLaunchSite: UILabel!
    @IBOutlet weak var rocketImage: UIImageView!
    @IBOutlet weak var rocketDescription: UILabel!
    @IBOutlet weak var rocketMass: UILabel!
    @IBOutlet weak var rocketName: UILabel!
    @IBOutlet weak var rocketSuccessRate: UILabel!
    @IBOutlet weak var rocketLaunchCountry: UILabel!
    @IBOutlet weak var rocketLaunchDate: UILabel!
    
    var rocket: Rocket?
    
    override func viewDidLoad(){
        super.viewDidLoad()
        loadRocketData()
    }
}

//MARK: Extension For Loading Data

extension RocketDetailViewController: loadDetailData{
    
    func loadRocketData(){
        guard let rocket = rocket else{return}
        rocketName.text = rocket.name
        rocketLaunchDate.text = rocket.launchDate
        rocketMass.text = rocket.mass
        rocketLaunchCountry.text = rocket.country
        rocketLaunchSite.text = rocket.launchSite
        rocketImage.image = UIImage(named: rocket.image?.first ?? "rocket3")
        rocketDescription.text = rocket.description
        rocketSuccessRate.text = rocket.successRate
    }
}

