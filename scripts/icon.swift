import AppKit
let out = CommandLine.arguments[1]
try? FileManager.default.createDirectory(atPath: out, withIntermediateDirectories: true)
for s in [16, 32, 128, 256, 512] {
  for scale in [1, 2] {
    let px = s * scale
    let img = NSImage(size: NSSize(width: px, height: px), flipped: false) { r in
      let path = NSBezierPath(roundedRect: r.insetBy(dx: r.width*0.06, dy: r.height*0.06), xRadius: r.width*0.22, yRadius: r.width*0.22)
      NSGradient(colors: [NSColor(red: 0.30, green: 0.55, blue: 1, alpha: 1), NSColor(red: 0.45, green: 0.30, blue: 0.95, alpha: 1)])!.draw(in: path, angle: -90)
      let cfg = NSImage.SymbolConfiguration(pointSize: r.width*0.5, weight: .semibold).applying(.init(paletteColors: [.white]))
      if let sym = NSImage(systemSymbolName: "doc.on.clipboard", accessibilityDescription: nil)?.withSymbolConfiguration(cfg) {
        let sz = sym.size; sym.draw(in: NSRect(x: (r.width-sz.width)/2, y: (r.height-sz.height)/2, width: sz.width, height: sz.height))
      }
      return true
    }
    let rep = NSBitmapImageRep(data: img.tiffRepresentation!)!
    let name = scale == 1 ? "icon_\(s)x\(s).png" : "icon_\(s)x\(s)@2x.png"
    try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: "\(out)/\(name)"))
  }
}
