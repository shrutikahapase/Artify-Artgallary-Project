//
//  GalleriesTableViewCell.swift
//  ArtGallary
//
//  Created by User on 09/10/25.
//

import UIKit

class GalleriesTableViewCell: UITableViewCell{

    @IBOutlet weak var gallaryEvent: UICollectionView!
  
    var  clr : UIColor {
        return UIColor(  red: 252/255.0,
                         green: 252/255.0,
                         blue: 228/255.0,
                         alpha: 1.0)
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        gallaryEvent.delegate = self
        gallaryEvent.dataSource = self
//        ApiService.shared.getData {
//            self.gallaryEvent.reloadData()
//        }
        gallaryEvent.backgroundColor = clr
        ApiService.shared.getgalrydata {
            self.gallaryEvent.reloadData()
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
extension GalleriesTableViewCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return ApiService.shared.gallryArr.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell =  collectionView.dequeueReusableCell(withReuseIdentifier: "gallaryCell", for: indexPath) as! GalleryCollectionViewCell
        cell.backgroundColor = clr
        cell.delegate = self
        cell.priceofgallary.text = ApiService.shared.gallryArr[indexPath.item].title
        cell.loactionbutn.setTitle( ApiService.shared.gallryArr[indexPath.item].artist, for: .normal)
        let clr = UIColor(
            red: 159/255.0,
            green: 129/255.0,
            blue: 91/255.0,
            alpha: 1.0
        )
        cell.loactionbutn.layer.borderWidth = 1
        cell.loactionbutn.layer.borderColor  = clr.cgColor
        cell.loactionbutn.tintColor = clr
        let str = ApiService.shared.gallryArr[indexPath.item].imageURL
    
        if let url = URL(string:  str) {
            URLSession.shared.dataTask(with: url) { data, response, error in
                if let data = data, let image = UIImage(data: data) {
                    DispatchQueue.main.async {
                        cell.gallaryImage.image = image
                    }
                }
            }.resume()
        }
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return  CGSize(width: 183, height: 192)
    }
    
 
}
extension GalleriesTableViewCell: GallaryCollectionViewCellDelegate {
    func didtapExploreBtn(_ cell: GalleryCollectionViewCell) {
        guard let indexPath = gallaryEvent.indexPath(for: cell) else { return }
        
        // Get the top-most view controller (HomeViewController in your case)
        if let parentVC = parentViewController {
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let detailsVC = storyboard.instantiateViewController(withIdentifier: "GallaryDetailsVC") as! GallaryDetailsVC
            detailsVC.hidesBottomBarWhenPushed = true
            detailsVC.selected = ApiService.shared.gallryArr[indexPath.item]
            parentVC.navigationController?.pushViewController(detailsVC, animated: true)
        }
    }
    
    
}
