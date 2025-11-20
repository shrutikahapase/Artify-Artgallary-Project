//
//  PaymentTableCell.swift
//  ArtGallary
//
//  Created by User on 27/10/25.
//

import UIKit

class PaymentTableCell: UITableViewCell {

    @IBOutlet weak var payDetails: UILabel!
    @IBOutlet weak var payThrough: UILabel!
    @IBOutlet weak var imgPayment: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
 
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

  
    }

}
