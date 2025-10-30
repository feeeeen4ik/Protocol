//
//  SomeTableViewController.swift
//  Protocol
//
//  Created by Феликс on 30.10.2025.
//

import UIKit

class SomeTableViewController: UITableViewController, addStringOnTabelViewProtocol {
    
    var someStrings:[String] = []
    
    override func viewDidLoad() {
        showAlert()
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        someStrings.count
    }
    
    @IBAction func addString(_ sender: Any) {
        guard let VC = storyboard?.instantiateViewController(withIdentifier: "stringVC") as? ModalViewController else {
            return
        }
        
        VC.delegate = self
        VC.modalPresentationStyle = .overCurrentContext
        
        present(VC, animated: true, completion: nil)
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "cell",
            for: indexPath
        )
        
        var content = cell.defaultContentConfiguration()
        content.text = someStrings[indexPath.row]
        
        cell.contentConfiguration = content
        
        return cell
    }
    
    func addString(string:String) {
        someStrings.append(string)
        
        let newIndexPath = IndexPath(row: someStrings.count - 1, section: 0)
        tableView.insertRows(at: [newIndexPath], with: .automatic)
        
        //tableView.reloadData()
    }
    
    private func showAlert(){
        let alert = UIAlertController(
            title: "Добро пожаловать!",
            message: "По нажатию на '+' вы сможете добавить строку в таблицу!",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
