//
//  ViewController.swift
//  Project4
//
//  Created by Daffa Putera Kouseina on 21/12/26.
//

import UIKit
import WebKit

class ViewController: UIViewController, WKNavigationDelegate {
    var webview: WKWebView!
    
    override func loadView() {
        super.loadView()
        
        webview = WKWebView()
        webview.navigationDelegate = self
        view = webview
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        let url = URL(string: "https://www.hackingwithswift.com")!
        webview.load(url)
        webview.allowsBackForwardNavigationGestures = true
    }


}

