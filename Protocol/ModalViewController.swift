//
//  ViewController.swift
//  Protocol
//
//  Created by Феликс on 30.10.2025.
//

import UIKit

protocol addStringOnTabelViewProtocol {
    func addString(string: String)
}

class ModalViewController: UIViewController, UIGestureRecognizerDelegate {
   
    @IBOutlet weak var customView: UIView!
    @IBOutlet weak var stringTextField: UITextField!
    
    var delegate: addStringOnTabelViewProtocol?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        
        customView.layer.cornerRadius = 20
        customView.clipsToBounds = true
        
        let tap:UITapGestureRecognizer = UITapGestureRecognizer(
            target: self,
            action: #selector(backgroundTapped)
        )
        
        tap.delegate = self
        view.addGestureRecognizer(tap)
        
    }
    
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        touch.view == view
    }
    
    @objc private func backgroundTapped() {
        dismiss(animated: true)
    }
    
    @IBAction func addButton(_ sender: Any) {
        guard let string = stringTextField.text, !string.isEmpty else {
            showAlert(title: "Ошибка", massage: "Текстовое поле пустое!")
            return
        }
        
        delegate?.addString(string: string)
        dismiss(animated: true)
    }

    private func showAlert(title: String, massage: String) {
        let alert = UIAlertController(
            title: title,
            message: massage,
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Ok", style: .default))
        present(alert, animated: true)
    }
}

