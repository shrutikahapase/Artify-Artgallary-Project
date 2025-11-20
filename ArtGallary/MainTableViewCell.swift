//
//  MainTableViewCell.swift
//  ArtGallary

//  Created by User on 26/09/25.
//

import UIKit
//import SDWebImage

class MainTableViewCell: UITableViewCell {

    @IBOutlet weak var recentEvent: UICollectionView!
    
    var dataBaseArr :[Result] = []
    var currentCEllIndex = 0
    var timer : Timer?
    var clr : UIColor {
        return UIColor(  red: 252/255.0,
                         green: 252/255.0,
                         blue: 228/255.0,
                         alpha: 1.0)
        
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        recentEvent.delegate = self
        recentEvent.dataSource = self
        print("CollectionView frame:", recentEvent.frame)
//        recentEvent.register(RecentEventCollectionViewCell.self, forCellWithReuseIdentifier: "recentCell")
        recentEvent.backgroundColor = clr
        ApiService.shared.getData(){
            self.recentEvent.reloadData()
        }
      
                timer = Timer.scheduledTimer(timeInterval: 3.0,target: self,selector: #selector(slideToRight), userInfo: nil,repeats: true)
        print("CollectionView frame:", recentEvent.frame)

    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    @IBAction func recentEexplore(_ sender: UIButton) {
        
        print("Recent event Explore")
    }
    
        @objc func slideToRight() {
            guard dataBaseArr.count > 0 else { return }
            if currentCEllIndex < dataBaseArr.count - 1 {
                currentCEllIndex += 1
            } else {
                currentCEllIndex = 0
            }
            let indexPath = IndexPath(item: currentCEllIndex, section: 0)

            if recentEvent.numberOfItems(inSection: 0) > currentCEllIndex {
                recentEvent.scrollToItem(at: indexPath,
                                                       at: .centeredHorizontally,
                                                       animated: true)
            }
        }
}
extension MainTableViewCell : UICollectionViewDelegate, UICollectionViewDataSource , UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return ApiService.shared.apiArr.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = recentEvent.dequeueReusableCell(withReuseIdentifier: "recentCell", for: indexPath) as! RecentEventCollectionViewCell
        cell.backgroundColor = clr
        let str = ApiService.shared.apiArr[indexPath.item].imageURL
      let url = URL(string:str )
        URLSession.shared.dataTask(with: url!) { data, response, error in
            if error == nil {
                if let data = data  , let image = UIImage(data: data) {
                    DispatchQueue.main.async {
                        cell.recentEventImg.image =  image
                    }
                }
            }
        }.resume()
            return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 300, height: 215)
    }
}
