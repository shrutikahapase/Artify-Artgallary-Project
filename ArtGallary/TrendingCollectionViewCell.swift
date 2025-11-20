//
//  TrendingCollectionViewCell.swift
//  ArtGallary
//
//  Created by User on 18/09/25.
//

import UIKit

protocol TrendingCollectionViewCellDelegate: AnyObject {
    func didTapTrendingEvent(_ cell: TrendingCollectionViewCell)
}
class TrendingCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var trendignLbl: UILabel!
    
    @IBOutlet weak var pricelbl: UILabel!
    @IBOutlet weak var TrendingImgs: UIImageView!
    
    @IBOutlet weak var btn: UIButton!
    
    @IBOutlet weak var exploreArtWorkBtn: UIButton!
    weak var delegate: TrendingCollectionViewCellDelegate?

    @IBAction func aartWorkBtn(_ sender: UIButton) {
        delegate?.didTapTrendingEvent(self)
      
    }
}
