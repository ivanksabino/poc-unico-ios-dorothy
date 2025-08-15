//
//  ViewController.swift
//  poc-unico
//
//  Created by Ivan Kellermann Sabino on 13/08/25.
//

import UIKit
import Flutter

class StartUnicoViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func openUnicoSdkFLutter(_ sender: Any) {
        let engine = FlutterModule.shared.flutterEngine
        let flutterViewController = BMFlutterViewController(engine: engine, nibName: nil, bundle: nil)
        
        DispatchQueue.main.async {
            self.navigationController?.pushViewController(flutterViewController, animated: false)
        }
    }
    
}


class BMFlutterViewController: FlutterViewController {
}
