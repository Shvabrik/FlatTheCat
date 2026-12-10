//
//  ViewController.swift
//  FlatTheCat
//
//  Created by Shvabrik Rr on 10.02.2026.
//

import Foundation
import AppKit


class ViewController: NSViewController, CatViewDelegate {
	
	lazy var resultTextView:NSTextField = NSTextField(labelWithString:"Please make cat flat.")
	
	lazy var catView:CatView = {
		let view = CatView(frame: view.frame)
		
		view.delegate = self
		
		return view
	}()
	
	lazy var bottomSpinner:NSProgressIndicator = NSProgressIndicator()
	lazy var bottomTextView:NSTextField = NSTextField(labelWithString:"Analyzing cat")
	
	var isWaitingForResult: Bool = false {
		didSet {
			bottomSpinner.isHidden = !isWaitingForResult
			bottomTextView.isHidden = !isWaitingForResult
		}
	}

	override func viewDidLoad() {
		super.viewDidLoad()
		
		let stackView = NSStackView(views: [resultTextView, catView])
		stackView.orientation = .vertical
		stackView.alignment = .centerX
		stackView.spacing = 10
		
		bottomSpinner.style = .spinning
		bottomSpinner.controlSize = .small
		bottomSpinner.startAnimation(nil)
		bottomSpinner.isHidden = true
		
		bottomTextView.isHidden = true
		
		let bottomStackView = NSStackView(views: [bottomSpinner, bottomTextView])
		bottomStackView.orientation = .horizontal
		bottomStackView.alignment = .centerY
		bottomStackView.spacing = 5

		view.subviews = [stackView, bottomStackView]
		
		stackView.translatesAutoresizingMaskIntoConstraints = false
		bottomStackView.translatesAutoresizingMaskIntoConstraints = false
		
		NSLayoutConstraint.activate([
			catView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
			catView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
			
			bottomStackView.topAnchor.constraint(equalTo: stackView.bottomAnchor, constant:10),
			bottomStackView.centerXAnchor.constraint(equalTo: view.centerXAnchor)
		])
	}
}
