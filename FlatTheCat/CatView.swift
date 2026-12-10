//
//  CatView.swift
//  FlatTheCat
//
//  Created by Shvabrik Rr on 05.12.2026.
//

import Foundation
import AppKit


protocol CatViewDelegate {
	var resultTextView: NSTextField { get }
	var isWaitingForResult: Bool { get set }
}

class CatView: NSImageView {
	lazy var height: NSLayoutConstraint = heightAnchor.constraint(equalToConstant: 95)
	lazy var width: NSLayoutConstraint = widthAnchor.constraint(equalToConstant: 95)
	
	var delegate: CatViewDelegate?
	
	var currentTimer: Timer?
	
	override init(frame frameRect: NSRect) {
		super.init(frame: frameRect)
		
		self.image = NSImage(named: "Cat")
		self.imageScaling = .scaleAxesIndependently
		
		self.translatesAutoresizingMaskIntoConstraints = false
		
		NSLayoutConstraint.activate([
			height,
			width
		])
	}
	
	required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
	
	override func mouseUp(with event: NSEvent) {
		var finalString = String()
		
		if frame.size.width > 150 {
			finalString = "Congratulations! Cat is flat."
		} else if frame.size.width > frame.size.height {
			finalString = "Warning! Cat is not enogh flat."
		} else {
			finalString = "Error! Cat is not flat."}
		
		delegate?.isWaitingForResult = true
		
		currentTimer?.invalidate()
		
		currentTimer = Timer.scheduledTimer(withTimeInterval:2, repeats:false) { timer in
			self.delegate?.isWaitingForResult = false
			self.delegate?.resultTextView.stringValue = finalString
		}
	}
	
	override func mouseDragged(with event: NSEvent) {
		let newHeight = height.constant - event.deltaY
		let newWidth = width.constant + event.deltaY
		
		height.constant = min(max(10, newHeight), 95 * 2)
		width.constant = min(max(10, newWidth), 95 * 2)
	}
}

