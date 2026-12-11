//
//  SecondViewController.swift
//  12. Delegate homework
//
//  Created by Павел Гарбацевич on 10.12.2026.
//

import UIKit

class SecondViewController: UIViewController {
    
    weak var delegate: SecondViewControllerDelegate?
    
    private let imageView = UIImageView()
    
    private let stackView = UIStackView()
    private let textField = UITextField()
    private let textField2 = UITextField()
    private let textField3 = UITextField()
    private let pushButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubviews()
        setupConstraints()
    }
    
    private func setupViewProperties() {
        
    }
    
    private func setupSubviews() {
        imageView.image = UIImage(named: "Kobe2")
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.isUserInteractionEnabled = true
        view.addSubview(imageView)
        imageView.addSubview(stackView)
        
        stackView.axis = .vertical
        stackView.alignment = .fill
        stackView.spacing = 20
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        textField.placeholder = "Enter name"
        textField.textColor = .black
        textField.backgroundColor = .white
        textField.borderStyle = .roundedRect
        textField.font = .systemFont(ofSize: 20)
        textField.textAlignment = .left
        
        textField2.placeholder = "Enter team"
        textField2.textColor = .black
        textField2.backgroundColor = .white
        textField2.borderStyle = .roundedRect
        textField2.font = .systemFont(ofSize: 20)
        textField2.textAlignment = .left
        
        textField3.placeholder = "Enter position"
        textField3.textColor = .black
        textField3.backgroundColor = .white
        textField3.borderStyle = .roundedRect
        textField3.font = .systemFont(ofSize: 20)
        textField3.textAlignment = .left
        
        pushButton.setTitle("Back to first page", for: .normal)
        pushButton.backgroundColor = .white
        pushButton.layer.cornerRadius = 15
        pushButton.clipsToBounds = true
        pushButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .medium)
        pushButton.tintColor = .black
        pushButton.addTarget(self, action: #selector(pushButtonTapped), for: .touchUpInside)
        
        [textField, textField2, textField3, pushButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            stackView.addArrangedSubview($0)
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: view.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            stackView.centerXAnchor.constraint(equalTo: imageView.centerXAnchor),
            stackView.topAnchor.constraint(equalTo: imageView.safeAreaLayoutGuide.topAnchor, constant: 200),
            stackView.leadingAnchor.constraint(equalTo: imageView.leadingAnchor, constant: 30),
            stackView.trailingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: -30)
        ])
    }
    
    @objc private func pushButtonTapped() {
        let name = textField.text ?? ""
        let team = textField2.text ?? ""
        let position = textField3.text ?? ""
        
        delegate?.doTextInLabel(text: "Name: \(name)\n Team: \(team)\n Position on court: \(position)")
        dismiss(animated: true)
        navigationController?.popViewController(animated: true)
    }
}
