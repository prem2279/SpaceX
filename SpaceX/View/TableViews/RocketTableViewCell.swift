//
//  RocketTableViewCell.swift
//  SpaceX
//
//  Created by Prem Kumar Gundu on 5/28/26.
//

import UIKit

class RocketTableViewCell: UITableViewCell {

    @IBOutlet weak var rocketIcon: UIImageView!
    @IBOutlet weak var rocketLaunchLocation: UILabel!
    @IBOutlet weak var rocketBudget: UILabel!
    @IBOutlet weak var rocketLaunchDate: UILabel!
    @IBOutlet weak var rocketName: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func loadData(_ rocket: Rocket){
        rocketName.text = rocket.name
        rocketLaunchDate.text = rocket.launchDate
        rocketBudget.text = rocket.budget
        rocketLaunchLocation.text = rocket.launchSite
        rocketIcon.image = UIImage(named: rocket.image?.first ?? "rocket3")
    }

}
