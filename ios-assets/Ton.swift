// TON (Anfang): spielt die Timer-Töne direkt über iOS ab. Ton aus der Web-Ansicht bleibt nach einem App-Wechsel stumm.
// Wird von tools/prepare-ios.mjs an SceneDelegate.swift angehängt, hier ändern, nicht in ios/.
@objc(TonPlugin)
class TonPlugin: CAPPlugin, CAPBridgedPlugin {
    let identifier = "TonPlugin"
    let jsName = "Ton"
    let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "load", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "play", returnType: CAPPluginReturnPromise)
    ]
    private var players: [String: AVAudioPlayer] = [:]

    @objc func load(_ call: CAPPluginCall) {
        guard let id = call.getString("id"), let b64 = call.getString("data"),
              let data = Data(base64Encoded: b64), let player = try? AVAudioPlayer(data: data) else {
            call.reject("Ton nicht lesbar")
            return
        }
        DispatchQueue.main.async {
            player.prepareToPlay()
            self.players[id] = player
            call.resolve()
        }
    }

    @objc func play(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            // vor jedem Ton neu aktivieren; „ambient“ mischt mit Musik aus anderen Apps und folgt dem Stummschalter
            let session = AVAudioSession.sharedInstance()
            try? session.setCategory(.ambient)
            try? session.setActive(true)
            if let player = self.players[call.getString("id") ?? ""] {
                player.currentTime = 0
                player.play()
            }
            call.resolve()
        }
    }
}

class TonViewController: CAPBridgeViewController {
    override func capacitorDidLoad() {
        bridge?.registerPluginInstance(TonPlugin())
    }
}
