//
//  FirstViewController.swift
//  12. Delegate homework
//
//  Created by Павел Гарбацевич on 10.12.2026.
//

import UIKit

protocol SecondViewControllerDelegate: AnyObject {
    func doTextInLabel(text: String)
}

class FirstViewController: UIViewController {
    
    private let imageView = UIImageView()
    private let label = UILabel()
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
        imageView.image = UIImage(named: "Kobe")
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.isUserInteractionEnabled = true
        view.addSubview(imageView)
        
        label.text = "Here will be Info"
        label.textAlignment = .center
        label.textColor = .blue
        label.font = .systemFont(ofSize: 20, weight: .medium)
        label.numberOfLines = 0
        label.backgroundColor = .white
        label.layer.cornerRadius = 15
        label.clipsToBounds = true
        
        pushButton.setTitle("Push me", for: .normal)
        pushButton.backgroundColor = .white
        pushButton.layer.cornerRadius = 15
        pushButton.clipsToBounds = true
        pushButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .medium)
        pushButton.tintColor = .black
        pushButton.addTarget(self, action: #selector(pushButtonTapped), for: .touchUpInside)
        
        [label, pushButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            imageView.addSubview($0)
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: view.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            label.centerXAnchor.constraint(equalTo: imageView.centerXAnchor),
            label.topAnchor.constraint(equalTo: imageView.topAnchor, constant: 500),
            label.widthAnchor.constraint(equalToConstant: 250),
            label.heightAnchor.constraint(equalToConstant: 100),
            
            pushButton.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 20),
            pushButton.leadingAnchor.constraint(equalTo: imageView.leadingAnchor, constant: 20),
            pushButton.trailingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: -20),
            pushButton.widthAnchor.constraint(equalToConstant: 250),
            pushButton.heightAnchor.constraint(equalToConstant: 50),
        ])
    }
    
    @objc private func pushButtonTapped() {
        let vc = SecondViewController()
        vc.delegate = self
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension FirstViewController: SecondViewControllerDelegate {
    func doTextInLabel(text: String) {
        label.text = text
        label.textColor = .red
    }
}
