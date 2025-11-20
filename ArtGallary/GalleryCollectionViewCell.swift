//
//  GalleryCollectionViewCell.swift
//  ArtGallary
//
//  Created by User on 18/09/25.
//

import UIKit

protocol GallaryCollectionViewCellDelegate : AnyObject {
    func didtapExploreBtn (_ cell : GalleryCollectionViewCell)
}
 

class GalleryCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var loactionbutn: UIButton!
    weak var delegate : GallaryCollectionViewCellDelegate?
    @IBOutlet weak var priceofgallary: UILabel!
    @IBOutlet weak var gallaryImage: UIImageView!
    override func awakeFromNib() {
        gallaryImage.layer.cornerRadius = 12
        gallaryImage.clipsToBounds = true
      
        
    }
    @IBAction func explioreGallery(_ sender: UIButton) {
        delegate?.didtapExploreBtn(self)
    }
}
