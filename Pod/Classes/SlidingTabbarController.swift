//
//  SlidingTabbarController.swift
//  SlidingTabbarController
//
//  Created by Yunus Eren Guzel on 13/02/16.
//  Copyright © 2016. All rights reserved.
//

import UIKit

internal protocol SlidingTabbarDelegate {
  func itemSelected(index: Int)
  func tabbarItemViewTitleColor() -> UIColor
  func tabbarItemViewIndicatorTitleColor() -> UIColor
  func tabbarImageViewIndicatorColor() -> UIColor
}


public class SlidingTabbarController: UIViewController, SlidingTabbarDelegate {
  public let tabbar = SlidingTabbar()
    
  public var items: [SlidingTabbarItem]? {
    didSet {
      configureViews()
    }
  }
  public var selectedIndex: Int = 0 {
    didSet {
        if oldValue == selectedIndex {
            if let controller = viewControllerAtIndex(index: oldValue) as? UINavigationController {
                controller.popToRootViewController(animated: false)
            }
        }
      replaceViewController(currentController: viewControllerAtIndex(index: oldValue), newController: viewControllerAtIndex(index: selectedIndex))
    }
  }
  public var tabbarHeight: CGFloat = 69 { //49
    didSet {
      guard isViewLoaded else { return }
      view.constraints.forEach {
        guard let view = $0.firstItem as? UIView, view == tabbar && $0.firstAttribute == .height else { return }
        $0.constant = tabbarHeight
      }
    }
  }
    public var tabbarTitleColor: UIColor = UIColor.lightGray {
    didSet {
      tabbar.views?.forEach { $0.titleLabel.textColor = tabbarTitleColor }
    }
  }
    
  // NOTE:- For to Enable this change your image Rendering Mode as Template Image instead of Original image.
    public var selectedTabImageColor: UIColor = UIColor.lightGray { 
    didSet {
        tabbar.views?.forEach {
            $0.imageView.tintColor = $0.imageView.isHighlighted ? selectedTabImageColor : selectedTabImageColor.withAlphaComponent(0.5) //UIColor.lightGray
        }
    }
  }
  public var selectedTabIndicatorColor: UIColor = UIColor.gray {
    didSet {
        //tabbar.views?.forEach { $0.topSelectionLabel.backgroundColor = selectedTabIndicatorColor }
    }
  }
  private let container: UIView = {
    let view = UIView()
    //view.backgroundColor = .yellow
    return view
  }()
  
  private func configureViews() {
    guard let items = items, isViewLoaded else { return }
    tabbar.items = items
    selectedIndex = 0
  }
  
  override public func viewDidLoad() {
    super.viewDidLoad()
    
    //tabbar.backgroundColor = UIColor.clear
    //self.view.backgroundColor = #colorLiteral(red: 0.04318799824, green: 0.164858669, blue: 0.2918147445, alpha: 1) //.white
    tabbar.tabbarDelegate = self
    container.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(container)
    tabbar.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(tabbar)
    applyConstraints()
    configureViews()
  }
  
  private func applyConstraints() {
    let views: [String : Any] = [
      "container": container,
      "tabbar": tabbar,
      "bottom": bottomLayoutGuide
      ]
    let metrics = ["tabbarHeight": tabbarHeight]
    view.addConstraints(NSLayoutConstraint
      .constraints(withVisualFormat: "H:|[tabbar]|", options: [], metrics: nil, views: views))
    view.addConstraints(NSLayoutConstraint
      .constraints(withVisualFormat: "H:|[container]|", options: [], metrics: nil, views: views))
    view.addConstraints(NSLayoutConstraint
      .constraints(withVisualFormat: "V:|[container][tabbar(tabbarHeight)][bottom]", options: [], metrics: metrics, views: views))
  }
  
  private func replaceViewController(currentController: UIViewController?, newController: UIViewController?) {
    
    guard let newController = newController else { return }
    currentController?.willMove(toParentViewController: nil)
    container.removeConstraints(container.constraints)
    currentController?.view.removeFromSuperview()
    currentController?.removeFromParentViewController()
    addChildViewController(newController)
    newController.view.translatesAutoresizingMaskIntoConstraints = false
    container.addSubview(newController.view)
    
    let views: [String: Any] = [ "view": newController.view ]
    container.addConstraints(NSLayoutConstraint
      .constraints(withVisualFormat: "H:|[view]|", options: [], metrics: nil, views: views))
    container.addConstraints(NSLayoutConstraint
      .constraints(withVisualFormat: "V:|[view]|", options: [], metrics: nil, views: views))
    newController.didMove(toParentViewController: self)
    
  }
    
//New method added for display bottom tab as selected
  public func selectedTabBarItemFromIndex(selIndex: Int) {
      if let tabbarItemview = tabbar.views?[selIndex] {
          self.selectedIndex = selIndex
          tabbar.selectTabBarItem(tapBarItem:tabbarItemview )
      }
  }
  
  public func viewControllerAtIndex(index: Int) -> UIViewController? {
    guard let items = items, index >= 0 && index < items.count else {
        return nil
    }
    return items[index].controller
  }
  
  internal func itemSelected(index: Int) {
    selectedIndex = index
  }
  
  internal func tabbarItemViewTitleColor() -> UIColor {
    return tabbarTitleColor
  }
    
  internal func tabbarItemViewIndicatorTitleColor() -> UIColor {
    return selectedTabIndicatorColor
  }
    
  internal func tabbarImageViewIndicatorColor() -> UIColor {
    return selectedTabImageColor
  }
    
}
