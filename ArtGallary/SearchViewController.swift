//
//  SearchViewController.swift
//  ArtGallary
//
//  Created by User on 23/08/25.
//

import UIKit

class SearchViewController: UIViewController {

    @IBOutlet weak var catageoryCV: UICollectionView!
    var data : [Artwork] = []
    var searching = false
    var serachedData: [Artwork] = []
    var searchlist : [Artwork] = []
    let searchController = UISearchController(searchResultsController: nil)
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(
            red: 252/255.0,
            green: 252/255.0,
            blue: 228/255.0,
            alpha: 1.0
        )
        ApiService.shared.getTrendingEventData {
            self.catageoryCV.reloadData()
        }
         data = ApiService.shared.trendArr
        serachedData = ApiService.shared.trendArr
        searchlist = ApiService.shared.trendArr

    searchdata()
        
    }
    
    
    private func searchdata() {
        searchController.loadViewIfNeeded()
        searchController.searchResultsUpdater = self
        searchController.searchBar.delegate = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.enablesReturnKeyAutomatically = false
        searchController.searchBar.returnKeyType =  UIReturnKeyType.done
        self.navigationItem.searchController = searchController
        self.navigationItem.hidesSearchBarWhenScrolling = false
        definesPresentationContext = true
        searchController.searchBar.placeholder = "Search"
    }
}
extension SearchViewController : UICollectionViewDelegate , UICollectionViewDataSource ,UISearchBarDelegate,UISearchResultsUpdating ,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if searching {
            return serachedData.count
        }else {
            return searchlist.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! CatageoryCollectionViewCell
        if searching {
            cell.nameLbl.text = serachedData[indexPath.item].title
            let str = serachedData[indexPath.item].imageURL
          let url = URL(string:str )
            URLSession.shared.dataTask(with: url!) { data, response, error in
                if error == nil {
                    if let data = data  , let image = UIImage(data: data) {
                        DispatchQueue.main.async {
                            cell.catAImage.image =  image
                        }
                    }
                }
            }.resume()
        }else {
            cell.nameLbl.text = searchlist[indexPath.item].title
            let str = searchlist[indexPath.item].imageURL
          let url = URL(string:str )
            URLSession.shared.dataTask(with: url!) { data, response, error in
                if error == nil {
                    if let data = data  , let image = UIImage(data: data) {
                        DispatchQueue.main.async {
                            cell.catAImage.image =  image
                        }
                    }
                }
            }.resume()
        }
        
  return cell
    }
    
    func updateSearchResults(for searchController: UISearchController) {
        let searchtext = searchController.searchBar.text!
        if !searchtext.isEmpty {
            searching = true
            serachedData.removeAll()
            for catData in searchlist {
                if catData.title.lowercased().contains(searchtext.lowercased()) {
                    serachedData.append(catData)
                }
            }
        }else{
            searching = false
            serachedData.removeAll()
            serachedData = searchlist
        }
        catageoryCV.reloadData()
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searching = false
        serachedData.removeAll()
        catageoryCV.reloadData()
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
          return CGSize(width: 114, height: 157)
        }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        let vc =  storyboard?.instantiateViewController(withIdentifier: "TrendingDetailsVC") as! TrendingDetailsVC
        vc.selectedartwork = ApiService.shared.trendArr[indexPath.item]
        navigationController?.pushViewController(vc, animated: true)
    }
}
