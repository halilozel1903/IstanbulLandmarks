import MapKit
import UIKit

class DetailViewController: UIViewController {
    @IBOutlet weak var detailImage: UIImageView!
    @IBOutlet weak var detailTitle: UILabel!
    @IBOutlet weak var detailDescription: UITextView!
    @IBOutlet weak var detailMapView: MKMapView!

    var landmark: Landmark?

    override func viewDidLoad() {
        super.viewDidLoad()
        guard let landmark else { return }

        navigationItem.title = landmark.name
        detailTitle.text = landmark.name
        detailDescription.text = landmark.description
        // Long descriptions scroll.
        detailDescription.isSelectable = true
        detailImage.image = UIImage(named: landmark.image)

        let span = MKCoordinateSpan(latitudeDelta: 0.005, longitudeDelta: 0.005)
        detailMapView.setRegion(MKCoordinateRegion(center: landmark.coordinate, span: span), animated: false)

        let pin = MKPointAnnotation()
        pin.coordinate = landmark.coordinate
        pin.title = landmark.name
        detailMapView.addAnnotation(pin)
    }

    /// Opens Apple Maps with directions to the landmark.
    @IBAction func directions(_ sender: Any) {
        guard let landmark else { return }
        let item = MKMapItem(placemark: MKPlacemark(coordinate: landmark.coordinate))
        item.name = landmark.name
        item.openInMaps(launchOptions: [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeDefault])
    }
}
