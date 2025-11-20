//
//  RecentEventCollectionViewCell.swift
//  ArtGallary
//
//  Created by User on 26/08/25.
//

import UIKit

class RecentEventCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var titleText: UILabel!
    @IBOutlet weak var titleLBL: UILabel!
    @IBOutlet weak var rEPageControl: UIPageControl!
    @IBOutlet weak var recentEventImg: UIImageView!
    override func awakeFromNib() {
          super.awakeFromNib()

          // Apply corner radius
          recentEventImg.layer.cornerRadius = 12
          recentEventImg.clipsToBounds = true
      }
}


