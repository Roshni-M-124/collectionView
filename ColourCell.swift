//
//  ColourCell.swift
//  collection_view
//
//  Created by Mobicip on 23/04/26.
//

import UIKit

class ColourCell: UICollectionViewCell {

    override init(frame: CGRect) {
        super.init(frame: frame)

        layer.cornerRadius = 10
        layer.masksToBounds = true
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
