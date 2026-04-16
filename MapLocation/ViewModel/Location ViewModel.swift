import Foundation
import CoreLocation
import MapKit

protocol LocationViewModelDelegate: AnyObject {
    func updateMapRegion(_ region: MKCoordinateRegion)
}

class LocationViewModel: NSObject {
    
    weak var delegate: LocationViewModelDelegate?
    private let locationManager = CLLocationManager()
    private var currentRegion = MKCoordinateRegion()
    
    override init() {
        super.init()
        locationManager.delegate = self
    }
    
    func requestLocationPermission() {
        locationManager.requestWhenInUseAuthorization()
    }
    
    func startUpdatingLocation() {
        locationManager.startUpdatingLocation()
    }
    
    var region: MKCoordinateRegion {
        return currentRegion
    }
}

extension LocationViewModel: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        if manager.authorizationStatus == .authorizedWhenInUse {
            startUpdatingLocation()
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.first else { return }
        
        currentRegion = MKCoordinateRegion(
            center: location.coordinate,
            latitudinalMeters: 1000,
            longitudinalMeters: 1000
        )
        
        delegate?.updateMapRegion(currentRegion)
    }
}
