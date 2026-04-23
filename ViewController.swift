//
//  ViewController.swift
//  collection_view
//
//  Created by Mobicip on 23/04/26.
//

import UIKit

class ViewController: UIViewController {

    var collectionView : UICollectionView!
    let colors: [UIColor] = [
            .systemRed, .systemBlue, .systemGreen, .systemYellow,
            .systemOrange, .systemPurple, .systemPink, .brown,
            .cyan, .magenta, .darkGray, .lightGray,
            .systemTeal, .systemIndigo, .systemMint, .systemGray
        ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupCollectionView()
    }
    
    private func setupCollectionView() {
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 20 //spacing between 2 consecutive rows
        layout.minimumInteritemSpacing = 20 //spacing between 2 consecutive cells in same row
        
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .white
                
        collectionView.register(ColourCell.self, forCellWithReuseIdentifier: "ColourCell")
        collectionView.dataSource = self
        collectionView.delegate = self
        
        view.addSubview(collectionView)

        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            collectionView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20)
        ])
    }
}

extension ViewController: UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return colors.count
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ColourCell", for: indexPath)
        cell.backgroundColor = colors[indexPath.row]
        return cell
    }
}

extension ViewController: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        //return CGSize(width: 100, height: 100) - fixed width and height
        let columns: CGFloat = 2
        let spacing: CGFloat = 20
        let totalSpacing = (columns - 1) * spacing
        let width = (collectionView.frame.width - totalSpacing) / columns
        return CGSize(width: width, height: width)
    }
    
}
