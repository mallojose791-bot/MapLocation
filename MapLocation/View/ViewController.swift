import UIKit
import MapKit
import CoreLocation

class MapViewController: UIViewController {
    
    private let mapView = MKMapView()
    private let viewModel = LocationViewModel()
    

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bindViewModel()
        viewModel.requestLocationPermission()
    }
    
    private func setupUI() {
        view.addSubview(mapView)
        mapView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            mapView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            mapView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            mapView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            mapView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        mapView.showsUserLocation = true
    }
    
    private func bindViewModel() {
        viewModel.delegate = self
    }
}

extension MapViewController: LocationViewModelDelegate {
    func updateMapRegion(_ region: MKCoordinateRegion) {
        mapView.setRegion(region, animated: true)
    }
}
