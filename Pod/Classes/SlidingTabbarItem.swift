//
//  SlidingTabbarItem.swift
//  SlidingTabbarController
//
//  Created by Yunus Eren Guzel on 13/02/16.
//  Copyright © 2016. All rights reserved.
//

import UIKit

public struct SlidingTabbarItem {
    
    public var image: UIImage
    public var highlightedImage: UIImage
    public var title: String?
    public var highlightedTitleColor: UIColor
    public var controller: UIViewController

      public init(image: UIImage, highlightedImage: UIImage, title: String? = nil, highlightedTitleColor: UIColor, controller: UIViewController) {
      self.image = image
      self.highlightedImage = highlightedImage
      self.title = title
      self.highlightedTitleColor = highlightedTitleColor
      self.controller = controller
    }
    
  }
