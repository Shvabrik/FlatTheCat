//
//  AppDelegate.swift
//  FlatTheCat
//
//  Created by Shvabrik Rr on 10.02.2026.
//

import Foundation
import AppKit


class AppDelegate: NSObject, NSApplicationDelegate {

	var window: NSWindow!

	func applicationDidFinishLaunching(_ aNotification:  Notification) {
		let contentRect = NSRect(x: 0, y: 0, width: 304, height: 280)
		
		window = NSWindow(contentRect: contentRect,
						  styleMask: [.closable, .miniaturizable, .titled, .resizable],
						  backing: .buffered,
						  defer: false)
		window.title = "Flat The Cat"
		
		window.contentViewController = ViewController()
		window.setContentSize(contentRect.size)
		window.acceptsMouseMovedEvents = true
		window.makeKeyAndOrderFront(nil)
		window.center()
		
		NSApplication.shared.servicesMenu = NSMenu()
		let servicesMenu = NSMenuItem(title: "Services", action: nil, keyEquivalent: ",")
		servicesMenu.submenu = NSApplication.shared.servicesMenu

		NSApplication.shared.helpMenu = NSMenu()

		let appMenu = NSMenu()

		let mainMenuItem = NSMenuItem()
		let mainMenu = NSMenu()
		mainMenu.addItem(withTitle: "About Flat The Cat", action: #selector(NSApp.orderFrontStandardAboutPanel(_: )), keyEquivalent: "")
		mainMenu.addItem(NSMenuItem.separator())
		mainMenu.addItem(withTitle: "Preferences…", action: nil, keyEquivalent: ".")
		mainMenu.addItem(NSMenuItem.separator())
		mainMenu.addItem(servicesMenu)
		mainMenu.addItem(withTitle: "Quit Flat The Cat", action: #selector(NSApp.terminate(_: )), keyEquivalent: "q")
		mainMenuItem.submenu = mainMenu

		let fileMenuItem = NSMenuItem()
		let fileMenu = NSMenu()
		fileMenu.addItem(withTitle: "Close", action: #selector(NSWindow.close), keyEquivalent: "w")
		fileMenuItem.submenu = fileMenu
		fileMenuItem.title = "File"

		let viewMenuItem = NSMenuItem()
		let viewMenu = NSMenu()
		viewMenu.addItem(withTitle: "Enter Full Screen", action: #selector(NSWindow.toggleFullScreen(_: )), keyEquivalent: "F")
		viewMenuItem.submenu = viewMenu
		viewMenuItem.title = "View"

		let windowMenuItem = NSMenuItem()
		let windowMenu = NSMenu()
		windowMenu.addItem(withTitle: "Minimize", action: #selector(NSWindow.miniaturize(_: )), keyEquivalent: "m")
		windowMenu.addItem(withTitle: "Zoom", action: #selector(NSWindow.zoom(_: )), keyEquivalent: "")
		windowMenuItem.submenu = windowMenu
		windowMenuItem.title = "Window"

		let helpMenuItem = NSMenuItem()
		helpMenuItem.submenu = NSApp.helpMenu
		helpMenuItem.title = "Help"


		appMenu.items = [mainMenuItem, fileMenuItem, viewMenuItem, windowMenuItem, helpMenuItem]
		NSApp.mainMenu = appMenu
	}

	func applicationWillTerminate(_ aNotification: Notification) {
		// Insert code here to tear down your application
	}
	
	func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { return true }

}
