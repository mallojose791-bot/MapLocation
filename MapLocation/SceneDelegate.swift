import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        window = UIWindow(windowScene: windowScene)
        let mapVC = MapViewController()
        window?.rootViewController = UINavigationController(rootViewController: mapVC)
        window?.makeKeyAndVisible()
        
        print(" SceneDelegate: MapViewController set!")
    }
}
