import UIKit

class TableViewController: UITableViewController {
    private var landmarks: [Landmark] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        do {
            landmarks = try Landmark.loadAll()
        } catch {
            assertionFailure("Could not read the landmarks: \(error)")
        }
        tableView.rowHeight = 100
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        landmarks.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        (cell as? TableViewCell)?.show(landmarks[indexPath.row])
        return cell
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let destination = segue.destination as? DetailViewController,
           let indexPath = tableView.indexPathForSelectedRow {
            destination.landmark = landmarks[indexPath.row]
        }
    }
}
