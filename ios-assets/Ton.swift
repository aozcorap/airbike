// TON (Anfang): spielt die Timer-Töne direkt über iOS ab. Ton aus der Web-Ansicht bleibt nach einem App-Wechsel stumm.
// Wird von tools/prepare-ios.mjs an SceneDelegate.swift angehängt, hier ändern, nicht in ios/.
@objc(TonPlugin)
class TonPlugin: CAPPlugin, CAPBridgedPlugin {
    let identifier = "TonPlugin"
    let jsName = "Ton"
    let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "load", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "play", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "plan", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "stop", returnType: CAPPluginReturnPromise)
    ]
    private var players: [String: AVAudioPlayer] = [:]
    // Signalplan: Zeitpunkte (Uhr seit Gerätestart) und Ton, der Reihe nach
    private var plan: [(zeit: TimeInterval, id: String)] = []
    private var uhr: DispatchSourceTimer?
    private var beobachtet = false

    // mischt mit Musik aus anderen Apps und läuft im Hintergrund weiter (auch bei Stummschalter)
    private func sitzung() {
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, options: [.mixWithOthers])
        try? session.setActive(true)
    }

    private func spiele(_ id: String) {
        if let player = players[id] {
            player.currentTime = 0
            player.play()
        }
    }

    // Stille in Dauerschleife: solange sie läuft, hält iOS die App im Hintergrund nicht an
    private func wachHalten() {
        sitzung()
        players["stille"]?.numberOfLoops = -1
        players["stille"]?.play()
    }

    private func ende() {
        uhr?.cancel()
        uhr = nil
        plan = []
        players["stille"]?.stop()
    }

    private func tick() {
        let jetzt = CACurrentMediaTime()
        while let next = plan.first, next.zeit <= jetzt {
            plan.removeFirst()
            if jetzt - next.zeit < 0.7 { spiele(next.id) } // Verpasstes (Anruf) nicht nachholen
        }
        if plan.isEmpty {
            uhr?.cancel()
            uhr = nil
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                if self.uhr == nil { self.players["stille"]?.stop() }
            }
        }
    }

    @objc func plan(_ call: CAPPluginCall) {
        let cues = call.getArray("cues", JSObject.self) ?? []
        DispatchQueue.main.async {
            self.ende()
            if !self.beobachtet {
                self.beobachtet = true
                // nach einem Anruf oder Siri weiterlaufen
                NotificationCenter.default.addObserver(forName: AVAudioSession.interruptionNotification, object: nil, queue: .main) { [weak self] _ in
                    if let self = self, self.uhr != nil { self.wachHalten() }
                }
            }
            let jetzt = CACurrentMediaTime()
            self.plan = cues.compactMap { cue in
                guard let t = (cue["t"] as? NSNumber)?.doubleValue, let id = cue["id"] as? String else { return nil }
                return (zeit: jetzt + t, id: id)
            }.sorted { $0.zeit < $1.zeit }
            self.wachHalten()
            let uhr = DispatchSource.makeTimerSource(queue: .main)
            uhr.schedule(deadline: .now(), repeating: 0.05)
            uhr.setEventHandler { [weak self] in self?.tick() }
            self.uhr = uhr
            uhr.resume()
            call.resolve()
        }
    }

    @objc func stop(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            self.ende()
            call.resolve()
        }
    }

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
            self.sitzung()
            self.spiele(call.getString("id") ?? "")
            call.resolve()
        }
    }
}

class TonViewController: CAPBridgeViewController {
    override func capacitorDidLoad() {
        bridge?.registerPluginInstance(TonPlugin())
    }
}
