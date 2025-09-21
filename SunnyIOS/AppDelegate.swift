// AppDelegate.swift

import SwiftUI

// If using iOS SDK 2.0.0+, use the following import:
import BranchSDK

// If using iOS SDK <2.0.0, use the following import:
// import Branch

class AppDelegate: UIResponder, UIApplicationDelegate {
   
  func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
     
    Branch.enableLogging()
   
    Branch.getInstance().initSession(launchOptions: launchOptions) { (params, error) in
      // This print statement is great for debugging
      print(params as? [String: AnyObject] ?? {})
        
      // ✅ MODIFICATION: Pass the deep link data to the DeepLinkManager
      // This makes the data available to your SwiftUI view.
      if error == nil, let deepLinkParams = params as? [String: Any] {
          DeepLinkManager.shared.linkData = deepLinkParams
      }
    }
     
    return true
  }
   
  func application(
      _ application: UIApplication,
      configurationForConnecting connectingSceneSession: UISceneSession,
      options: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {
      let config = UISceneConfiguration(
        name: nil,
        sessionRole: connectingSceneSession.role
      )
      // Assign our custom delegate class:
      config.delegateClass = SceneDelegate.self
      return config
    }
}
