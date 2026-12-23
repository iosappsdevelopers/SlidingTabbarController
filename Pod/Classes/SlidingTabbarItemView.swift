//
//  SlidingTabbarItemView.swift
//  SlidingTabbarController
//
//  Created by Yunus Eren Guzel on 13/02/16.
//  Copyright © 2016. All rights reserved.
//

import UIKit

internal class SlidingTabbarItemView: UIView {
    
  var image: UIImage? {
    didSet {
      imageView.image = image
    }
  }
    
  var highlightImage: UIImage? {
    didSet {
      imageView.highlightedImage = highlightImage
    }
  }
    
  var title: String? {
    didSet {
      titleLabel.text = title
    }
  }
    
  var selected: Bool = false {
    didSet {
        imageView.isHighlighted = selected
        titleLabel.isHighlighted = selected
    }
  }
    
  let imageView: UIImageView = {
    let imageView = UIImageView()
    imageView.translatesAutoresizingMaskIntoConstraints = false
    imageView.clipsToBounds = true
    imageView.contentMode = .scaleAspectFit //.center
    return imageView
  }()
    
  let titleLabel: UILabel = {
    let titleLabel = UILabel()
    titleLabel.translatesAutoresizingMaskIntoConstraints = false
    titleLabel.textColor = UIColor.black
    titleLabel.textAlignment = .center
    return titleLabel
  }()
  
  override init(frame: CGRect) {
    super.init(frame: frame)
    setupViews()
  }
  
  required init?(coder aDecoder: NSCoder) {
    super.init(coder: aDecoder)
    setupViews()
  }
  
    func setupViews() {
        
        addSubview(imageView)
        addSubview(titleLabel)
        let views = [
          "imageView": imageView,
          "titleLabel": titleLabel
        ]
        addConstraints(NSLayoutConstraint
          .constraints(withVisualFormat: "H:[imageView]", options: [], metrics: nil, views: views))
        addConstraints(NSLayoutConstraint
          .constraints(withVisualFormat: "H:|[titleLabel]|", options: [], metrics: nil, views: views))
        addConstraint(NSLayoutConstraint(item: imageView, attribute: .centerX, relatedBy: .equal, toItem: self, attribute: .centerX, multiplier: 1, constant: 0))

        addConstraints(NSLayoutConstraint
          .constraints(withVisualFormat: "V:|-[imageView]-4-[titleLabel]-13-|", options: [], metrics: nil, views: views))//-3-|
    }
    
}
