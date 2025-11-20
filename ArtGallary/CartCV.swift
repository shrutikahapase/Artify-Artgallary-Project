//
//  CartCV.swift
//  ArtGallary
//
//  Created by User on 25/10/25.
//

import UIKit
protocol CartVCdelegate : AnyObject {
    func didTapCancle (index :Int)
}

class CartCV: UICollectionViewCell {
    
    @IBOutlet weak var cancleOutlet: UIButton!
    @IBOutlet weak var medium: UILabel!
    @IBOutlet weak var priceOfPainting: UILabel!
    @IBOutlet weak var sizePaint: UILabel!
    @IBOutlet weak var artistName: UILabel!
  weak var delegate : CartVCdelegate?
    var index : Int?
    @IBOutlet weak var nameOfPaint: UILabel!
    @IBOutlet weak var imagePaint: UIImageView!
    
    @IBAction func cancleBtn(_ sender: UIButton) {
       
        delegate?.didTapCancle(index: index ?? 0)

    }
   override func awakeFromNib() {
       super.awakeFromNib()
//        cancleOutlet.layer.borderWidth = 2
//       cancleOutlet.layer.borderColor =  UIColor(red: 159/255.0,green: 129/255.0,blue: 91/255.0,alpha: 1.0).cgColor
//       cancledeOutlet.layer.cornerRadius = 15
       
       
    }
}
