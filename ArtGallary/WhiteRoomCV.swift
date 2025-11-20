//
//  WhiteRoomCV.swift
//  ArtGallary
//
//  Created by User on 25/10/25.
//

import UIKit

class WhiteRoomCV: UICollectionViewCell {
    
    @IBOutlet weak var CartImages: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        CartImages.layer.cornerRadius = 15
    }
}
