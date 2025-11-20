//
//  HomeViewController.swift
//  ArtGallary
//
//  Created by User on 26/08/25.
//

import UIKit
class HomeViewController: UIViewController {
//    var imageArr : [UIImage] = [UIImage(named: "image 1")!,UIImage(named: "image 1")!,UIImage(named: "image 1")!,UIImage(named: "image 1")!]
    
   
    var dataBaseArr :[Result] = []
    
    @IBOutlet weak var mainTableView: UITableView!
    var clr: UIColor {
          return UIColor(
              red: 252/255.0,
              green: 252/255.0,
              blue: 228/255.0,
              alpha: 1.0
          )
      }
    var currentCEllIndex = 0
    var timer : Timer?
    override func viewDidLoad() {
        super.viewDidLoad()
        tabBarController?.tabBar.isHidden = false
   view.backgroundColor = clr
   mainTableView.backgroundColor = clr
        
       
//           let appearance = UINavigationBarAppearance()
//           appearance.configureWithOpaqueBackground()


//        timer = Timer.scheduledTimer(timeInterval: 3.0,target: self,selector: #selector(slideToRight), userInfo: nil,repeats: true)
        
//    ApiService.shared.getData()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated )
        title = "Artify"
        navigationController?.navigationBar.prefersLargeTitles = true
        tabBarController?.tabBar.isHidden = false
    }
//    func getData(){
//    let str = "https://backend-u7r8.onrender.com/art/event/get-event"
//        guard let url = URL(string:str ) else { return }
//        URLSession.shared.dataTask(with: url) { data, datarResponse, error in
//            if error == nil {
//                if let data = data {
//                    do{
//                     let response = try JSONDecoder().decode(Welcome.self, from: data)
//                        self.dataBaseArr = response.result
//                        DispatchQueue.main.async {
//                            self.virticleCollectionView.reloadData()
//                        }
//                    }catch let error {
//                        print(error.localizedDescription)
//                    }
//                }
//            } else{
//                print(error!.localizedDescription)
//            }
//        }.resume()
//    }
//    @objc func slideToRight() .
    
}
extension HomeViewController : UITableViewDelegate,UITableViewDataSource{
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
          switch indexPath.row  {
        case 0:
            let cell1 = tableView.dequeueReusableCell(withIdentifier: "tableCell", for: indexPath) as! MainTableViewCell
            cell1.backgroundColor = clr
            return cell1
        case 1:
            let cell2 = tableView.dequeueReusableCell(withIdentifier: "tableCell2", for: indexPath) as! TrendingTableViewCell
            cell2.backgroundColor = clr
            return cell2
        case 2:
            let cell3 = tableView.dequeueReusableCell(withIdentifier: "tableCell3", for: indexPath) as! GalleriesTableViewCell
            cell3.backgroundColor = clr
            return cell3
        default:
            return UITableViewCell()
        }

    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 0 {
            return 180
        } else if indexPath.row == 1 {
            return 290
        }else {
            return 250
        }       
    }
        
    
}
//extension HomeViewController : trendingCollectionViewCellEplore {
//    func didtapTrendinfEvent(_ cell: TrendingCollectionViewCell) {
//        let storyboard = UIStoryboard(name: "Main", bundle: nil)
//           let detailsVC = storyboard.instantiateViewController(withIdentifier: "TrendingDetailsVC") as! TrendingDetailsVC
//           navigationController?.pushViewController(detailsVC, animated: true)
//    }
    
    
//}
