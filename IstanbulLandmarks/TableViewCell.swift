import UIKit

class TableViewCell: UITableViewCell {
    @IBOutlet weak var cellImage: UIImageView!
    @IBOutlet weak var cellTitle: UILabel!
    @IBOutlet weak var cellDescription: UILabel!

    func show(_ landmark: Landmark) {
        cellTitle.text = landmark.name
        cellDescription.text = landmark.address
        cellImage.image = UIImage(named: landmark.image)
    }
}
