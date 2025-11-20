import UIKit
class TrendingTableViewCell: UITableViewCell  {

    @IBOutlet weak var headerLbl: UILabel!
    @IBOutlet weak var trendingEvent: UICollectionView!
    var  clr : UIColor {
        return UIColor(  red: 252/255.0,
                         green: 252/255.0,
                         blue: 228/255.0,
                         alpha: 1.0)
    }
    var imageUrl :[String] = []
    override func awakeFromNib() {
        super.awakeFromNib()
        trendingEvent.dataSource = self
        trendingEvent.delegate = self
        trendingEvent.backgroundColor = clr
   
        ApiService.shared.getTrendingEventData {
            self.trendingEvent.reloadData()
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }

    @IBAction func exploreBtn(_ sender: UIButton) {
        print("Trending Event Explore")
    }
    
}
extension TrendingTableViewCell : UICollectionViewDelegate, UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
   func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       return ApiService.shared.trendArr.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell =  collectionView.dequeueReusableCell(withReuseIdentifier: "trendingCell", for: indexPath) as! TrendingCollectionViewCell
        var a = ApiService.shared.trendArr[indexPath.item]
        let artworkId =  a.id
//        UserDefaults.standard.set(artworkId, forKey: "artworkId")
        cell.btn.setTitle("\(a.title) >", for: .normal)
        cell.btn.tintColor = UIColor(
            red: 159/255.0,
            green: 129/255.0,
            blue: 91/255.0,
            alpha: 1.0
        )
        cell.pricelbl.text = "₹\(a.price)"
        cell.trendignLbl.text = a.type.rawValue
        cell.trendignLbl.layer.backgroundColor = UIColor(
            red: 159/255.0,
            green: 129/255.0,
            blue: 91/255.0,
            alpha: 1.0
        ).cgColor
  
        cell.trendignLbl.tintColor =  .white
        let str = ApiService.shared.trendArr[indexPath.item].imageURL
        cell.delegate = self
        cell.backgroundColor = clr
        if let url = URL(string:  str) {
            URLSession.shared.dataTask(with: url) { data, response, error in
                if let data = data, let image = UIImage(data: data) {
                    DispatchQueue.main.async {
                        cell.TrendingImgs.image = image
                        cell.TrendingImgs.layer.cornerRadius = 15
                        cell.TrendingImgs.layer.borderWidth = 2
                        cell.TrendingImgs.layer.borderColor = UIColor(  red: 159/255.0,
                                                                    green: 129/255.0,
                                                                    blue: 91/255.0,
                                                                    alpha: 1.0).cgColor
                    }
                }
            }.resume()
        }
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
          return CGSize(width: 220, height: 215)
        }
   
    
}
extension TrendingTableViewCell: TrendingCollectionViewCellDelegate {
    func didTapTrendingEvent(_ cell: TrendingCollectionViewCell) {
        // Get the index path for the tapped cell
        guard let indexPath = trendingEvent.indexPath(for: cell) else { return }
        
        // Get the top-most view controller (HomeViewController in your case)
        if let parentVC = parentViewController {
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let detailsVC = storyboard.instantiateViewController(withIdentifier: "TrendingDetailsVC") as! TrendingDetailsVC
            detailsVC.hidesBottomBarWhenPushed = true
            detailsVC.selectedartwork = ApiService.shared.trendArr[indexPath.item]
            detailsVC.artworkId = ApiService.shared.trendArr[indexPath.item].id
            parentVC.navigationController?.pushViewController(detailsVC, animated: true)
        }
    }
}

