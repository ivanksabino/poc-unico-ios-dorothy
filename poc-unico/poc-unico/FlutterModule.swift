//
//  FlutterModule.swift
//  poc-unico
//
//  Created by Ivan Kellermann Sabino on 13/08/25.
//


import Foundation
import Flutter
import FlutterPluginRegistrant

@objc class FlutterModule: NSObject {
    
    lazy var flutterEngine = FlutterEngine(name: "my-channel")
    
    var navigation: UINavigationController?
    var window: UIWindow?
    
    static let shared = FlutterModule()
    
    func initFlutter() {
        // Runs the default Dart entrypoint with a default Flutter route.
        flutterEngine.run()
        
        // Used to connect plugins (only if you have plugins with iOS platform code).
        GeneratedPluginRegistrant.register(with: self.flutterEngine)
        
    }
}
