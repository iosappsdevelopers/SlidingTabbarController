//
//  SlidingTabbar.swift
//  SlidingTabbarController
//
//  Created by Yunus Eren Guzel on 13/02/16.
//  Copyright © 2016. All rights reserved.
//

import UIKit


public class SlidingTabbar: UIView, UIScrollViewDelegate {
  
    public let maxNumberOfVisibleItems:Double = UIDevice.current.userInterfaceIdiom == .pad ? 6.5 : 4.5

    public override var tintColor: UIColor! {
    didSet {
      backgroundColor = tintColor
    }
  }

  var items = [SlidingTabbarItem]() {
    didSet {
      configureViews()
    }
  }
  
  internal var tabbarDelegate: SlidingTabbarDelegate?
  private let topBorder = UIView()
  private let scrollView = UIScrollView()

  internal var views: [SlidingTabbarItemView]?
  private var itemSize: CGSize {
    return CGSize(width: frame.width / CGFloat(min(Double(items.count), maxNumberOfVisibleItems)), height: frame.height)
  }
    
  var scrollIndicator = UIView(frame: CGRect(x: 3.0, y: 63.0, width: 205, height:7.0))
  
  override init(frame: CGRect) {
    super.init(frame: frame)
    initViews()
  }
  
  required public init?(coder aDecoder: NSCoder) {
    super.init(coder: aDecoder)
    initViews()
  }
    
    private func initViews() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.delegate = self
        scrollView.showsHorizontalScrollIndicator = true
        scrollView.showsVerticalScrollIndicator = false
        
        // Add Scroll Indicator
        self.scrollIndicator.backgroundColor = UIColor.white.withAlphaComponent(0.3)
        self.scrollIndicator.layer.cornerRadius = 3.5
        scrollView.addSubview(self.scrollIndicator)
      addSubview(scrollView)
        
        topBorder.translatesAutoresizingMaskIntoConstraints = false
        topBorder.backgroundColor = .clear //UIColor.black.withAlphaComponent(0.10)
        addSubview(topBorder)
        let views = [
          "scroll": scrollView,
          "view": self,
          "topBorder": topBorder
        ]
        addConstraints(NSLayoutConstraint
          .constraints(withVisualFormat: "H:|[scroll(view)]|", options: [], metrics: nil, views: views))
        addConstraints(NSLayoutConstraint
          .constraints(withVisualFormat: "V:|[scroll(view)]|", options: [], metrics: nil, views: views))
        addConstraints(NSLayoutConstraint
          .constraints(withVisualFormat: "H:|[topBorder]|", options: [], metrics: nil, views: views))
        addConstraints(NSLayoutConstraint
          .constraints(withVisualFormat: "V:|[topBorder(1)]", options: [], metrics: nil, views: views))
        backgroundColor = UIColor.white
        
      }
    
  
  private func configureViews() {
    views = items.map {
      let view = SlidingTabbarItemView()
      view.translatesAutoresizingMaskIntoConstraints = false
      view.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(selectItem)))
      view.image = $0.image
      view.highlightImage = $0.highlightedImage
        view.title = $0.title
        view.titleLabel.textColor = $0.highlightedTitleColor.withAlphaComponent(0.5) //self.tabbarDelegate?.tabbarItemViewTitleColor()
      view.titleLabel.highlightedTextColor = $0.highlightedTitleColor
      view.titleLabel.font = UIFont.init(name: "SourceSansPro-SemiBold", size: 11)
      //view.topSelectionLabel.backgroundColor = self.tabbarDelegate?.tabbarItemViewIndicatorTitleColor()
      scrollView.addSubview(view)
      return view
    }
    setNeedsLayout()
    layoutIfNeeded()
    views?.first?.selected = true
  }
  
    @objc func selectItem(tapGesture: UITapGestureRecognizer) {
        guard let views = views,
              let itemView = tapGesture.view as? SlidingTabbarItemView,
              let index = views.firstIndex(of: itemView) else { return }
        views.forEach {
            $0.selected = false
            $0.imageView.tintColor = self.tabbarDelegate?.tabbarImageViewIndicatorColor().withAlphaComponent(0.5)
        }
        itemView.selected = true
        itemView.imageView.tintColor = self.tabbarDelegate?.tabbarImageViewIndicatorColor()
        
        self.scrollView.flashScrollIndicators()
        
        tabbarDelegate?.itemSelected(index: index)
        
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.75, initialSpringVelocity: 0.8, options: .curveEaseInOut, animations: {
            
            var x = itemView.center.x - self.scrollView.frame.width * 0.5
            x = min(self.scrollView.contentSize.width - self.scrollView.frame.width, x)
            self.scrollView.contentOffset = CGPoint(x: max(x, 0), y:0)
            
            self.setScrollIndicatorFrame()
            
        }, completion: nil)
    }
    
    
    //New method added for display bottom tab as selected based on selected Index
    @objc func selectTabBarItem(tapBarItem: SlidingTabbarItemView) {
        guard let views = views,
              // let itemView = tapBarItem as? SlidingTabbarItemView,
              let index = views.firstIndex(of: tapBarItem) else { return }
        views.forEach {
            $0.selected = false
            $0.imageView.tintColor = self.tabbarDelegate?.tabbarImageViewIndicatorColor().withAlphaComponent(0.5) 
            $0.titleLabel.text = $0.title
        }
    
        tapBarItem.selected = true
        tapBarItem.imageView.tintColor = self.tabbarDelegate?.tabbarImageViewIndicatorColor()
        self.scrollView.flashScrollIndicators()
        
        tabbarDelegate?.itemSelected(index: index)
        
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.75, initialSpringVelocity: 0.8, options: .curveEaseInOut, animations: {
            
            var x = tapBarItem.center.x - self.scrollView.frame.width * 0.5
            x = min(self.scrollView.contentSize.width - self.scrollView.frame.width, x)
            self.scrollView.contentOffset = CGPoint(x: max(x, 0), y:0)
            
            self.setScrollIndicatorFrame()
            
        }, completion: nil)
    }
    
    
    func setScrollIndicatorFrame()  {
        
        if let verticalIndicator = (self.scrollView.subviews[(self.scrollView.subviews.count - 1)] as? UIImageView) {
            verticalIndicator.alpha = 0
            verticalIndicator.image = nil
            verticalIndicator.tintColor = UIColor.clear
            self.scrollIndicator.frame = CGRect(x: verticalIndicator.frame.origin.x, y: scrollView.frame.size.height-self.scrollIndicator.frame.size.height, width: verticalIndicator.frame.size.width, height: self.scrollIndicator.frame.size.height)
        }else //if let verticalIndicator = (self.scrollView.subviews[(self.scrollView.subviews.count - 1)] as? UIView)
        {//ioS 13 and above
            //verticalIndicator.alpha = 0
            let verticalIndicator = self.scrollView.subviews[(self.scrollView.subviews.count - 1)]
            
            verticalIndicator.subviews.first?.alpha = 0.0
            //self.scrollIndicator.backgroundColor = verticalIndicator.subviews.first?.backgroundColor
            self.scrollIndicator.frame = CGRect(x: verticalIndicator.frame.origin.x, y: scrollView.frame.size.height-self.scrollIndicator.frame.size.height, width: verticalIndicator.frame.size.width, height: self.scrollIndicator.frame.size.height)
            
        }
    }
    
    
  override public func layoutSubviews() {
    super.layoutSubviews()
    let size = itemSize
    scrollView.removeConstraints(scrollView.constraints)
    guard self.views != nil && self.views!.count > 0 else { return }
    var views: [String: UIView] = ["scrollView": scrollView]
    var horizontalFormat = "H:|"
    self.views!.forEach {
      guard let index = self.views?.firstIndex(of: $0) else { return }
      let key = "item\(index)"
      views[key] = $0
      horizontalFormat += "[\(key)(\(size.width))]-0-"
      scrollView.addConstraints(NSLayoutConstraint
        .constraints(withVisualFormat: "V:|[\(key)(==scrollView)]|", options: [], metrics: nil, views: views))
    }
    horizontalFormat += "|"
    scrollView.addConstraints(NSLayoutConstraint
      .constraints(withVisualFormat: horizontalFormat, options: [], metrics: nil, views: views))
  }
    
    public override func didMoveToWindow() {//call after scrollvview loaded for bottom scroll indicator
        super.didMoveToWindow()
        self.scrollView.flashScrollIndicators()
        scrollViewDidScroll(self.scrollView)
    }
    
    public func scrollViewDidScroll(_ scrollView: UIScrollView) {
        //self.setScrollIndicatorFrame()
        if let verticalIndicator = (scrollView.subviews[(scrollView.subviews.count - 1)] as? UIImageView) {
            verticalIndicator.alpha = 0
            verticalIndicator.image = nil
            verticalIndicator.tintColor = UIColor.clear
            //self.scrollIndicator.backgroundColor = verticalIndicator.backgroundColor
            self.scrollIndicator.frame = CGRect(x: verticalIndicator.frame.origin.x, y: scrollView.frame.size.height-self.scrollIndicator.frame.size.height, width: verticalIndicator.frame.size.width, height: self.scrollIndicator.frame.size.height)
        }else //if let verticalIndicator = (self.scrollView.subviews[(self.scrollView.subviews.count - 1)] as? UIView)
        {//ioS 13 and above
            //verticalIndicator.alpha = 0
            let verticalIndicator = scrollView.subviews[(scrollView.subviews.count - 1)]
            verticalIndicator.subviews.first?.alpha = 0.0
            //self.scrollIndicator.backgroundColor = verticalIndicator.subviews.first?.backgroundColor
            self.scrollIndicator.frame = CGRect(x: verticalIndicator.frame.origin.x, y: scrollView.frame.size.height-self.scrollIndicator.frame.size.height, width: verticalIndicator.frame.size.width, height: self.scrollIndicator.frame.size.height)
        }
        
    }
    
}
