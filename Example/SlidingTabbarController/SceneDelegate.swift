//
//  SceneDelegate.swift
//  SlidingTabbarController_Example
//
//  Copyright © 2026 CocoaPods. All rights reserved.
//

import UIKit
import SlidingTabbarController

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var window: UIWindow?
    
    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else {
            return
        }
        
        let window = UIWindow(windowScene: windowScene)
        
        let slidingTabbarController = SlidingTabbarController()
        
        slidingTabbarController.items = [
            SlidingTabbarItem(
                image: UIImage(named: "alligator")!,
                highlightedImage: UIImage(named: "alligator_filled")!,
                title: "Alligator", highlightedTitleColor: .clear,
                controller: ViewController(imageName: "alligator_large")
            ),
            SlidingTabbarItem(
                image: UIImage(named: "ant")!,
                highlightedImage: UIImage(named: "ant_filled")!,
                title: "Ant", highlightedTitleColor: .clear,
                controller: ViewController(imageName: "ant_large")
            ),
            SlidingTabbarItem(
                image: UIImage(named: "bat_face")!,
                highlightedImage: UIImage(named: "bat_face_filled")!,
                title: "Bat", highlightedTitleColor: .clear,
                controller: ViewController(imageName: "bat_large")
            ),
            SlidingTabbarItem(
                image: UIImage(named: "bear")!,
                highlightedImage: UIImage(named: "bear_filled")!,
                title: "Bear", highlightedTitleColor: .clear,
                controller: ViewController(imageName: "bear_large")
            ),
            SlidingTabbarItem(
                image: UIImage(named: "beaver")!,
                highlightedImage: UIImage(named: "beaver_filled")!,
                title: "Beaver", highlightedTitleColor: .clear,
                controller: ViewController(imageName: "beaver_large")
            ),
            SlidingTabbarItem(
                image: UIImage(named: "bee")!,
                highlightedImage: UIImage(named: "bee_filled")!,
                title: "Bee", highlightedTitleColor: .clear,
                controller: ViewController(imageName: "bee_large")
            ),
            SlidingTabbarItem(
                image: UIImage(named: "bird")!,
                highlightedImage: UIImage(named: "bird_filled")!,
                title: "Bird", highlightedTitleColor: .clear,
                controller: ViewController(imageName: "bird_large")
            )
        ]
        
        slidingTabbarController.tabbarTitleColor = UIColor.gray
        
        window.rootViewController = slidingTabbarController
        
        self.window = window
        window.makeKeyAndVisible()
    }
    
    func sceneDidDisconnect(_ scene: UIScene) {}
    
    func sceneDidBecomeActive(_ scene: UIScene) {}
    
    func sceneWillResignActive(_ scene: UIScene) {}
    
    func sceneWillEnterForeground(_ scene: UIScene) {}
    
    func sceneDidEnterBackground(_ scene: UIScene) {}
}





