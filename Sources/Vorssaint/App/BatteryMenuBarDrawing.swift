// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import AppKit

/// Draws the battery reading for the status item and for its samples in
/// Settings, so all of them show the same thing. Every look keeps the block's
/// height and reserves room for "100%", so a changing charge moves nothing.
enum BatteryMenuBarDrawing {
    /// `color` draws the outline, the bolt and the percentage, and the level
    /// too unless it is colored. A low battery warning takes over all of it.
    static func image(percent: Int,
                      pluggedIn: Bool,
                      warning: NSColor? = nil,
                      look: BatteryMenuBarLook,
                      readable: Bool,
                      color: NSColor = .labelColor) -> NSImage {
        let percent = max(0, min(100, percent))
        let color = warning ?? color
        let levelColor = look.colored && warning == nil ? chargeColor(percent: percent, pluggedIn: pluggedIn) : color
        let height: CGFloat = readable ? 22 : 20
        let iconSize = iconSize(look.icon, readable: readable)
        let font = NSFont.monospacedDigitSystemFont(ofSize: readable ? 13.0 : 12.0, weight: .semibold)
        let text = "\(percent)%" as NSString
        let textSize = text.size(withAttributes: [.font: font])
        let showsPercentage = look.style.showsPercentage
        let reservedText = showsPercentage
            ? max(textSize.width, ("100%" as NSString).size(withAttributes: [.font: font]).width) : 0
        let gap: CGFloat = showsPercentage ? (readable ? 5 : 4) : 0
        let width = ceil(iconSize.width + gap + reservedText)
        let percentFirst = look.style == .percentFirst

        let image = NSImage(size: NSSize(width: width, height: height), flipped: false) { rect in
            NSColor.clear.setFill()
            rect.fill()
            let icon = NSRect(x: percentFirst ? width - iconSize.width : 0,
                              y: (height - iconSize.height) / 2,
                              width: iconSize.width,
                              height: iconSize.height)
            if look.icon == .standard {
                drawSymbol(in: icon, percent: percent, pluggedIn: pluggedIn, readable: readable,
                           color: color, levelColor: levelColor)
            } else {
                drawLevel(look.icon, in: icon, fraction: CGFloat(percent) / 100, pluggedIn: pluggedIn,
                          color: color, levelColor: levelColor)
            }
            if showsPercentage {
                // Before the icon the digits end next to it, so the gap between
                // the two stays the same as the number changes.
                text.draw(at: NSPoint(x: percentFirst ? icon.minX - gap - textSize.width : icon.maxX + gap,
                                      y: (height - textSize.height) / 2),
                          withAttributes: [.font: font, .foregroundColor: color])
            }
            return true
        }
        image.isTemplate = false
        return image
    }

    /// The panel's battery colors, and green on external power.
    private static func chargeColor(percent: Int, pluggedIn: Bool) -> NSColor {
        if pluggedIn { return .systemGreen }
        switch MenuBarUsageBarSupport.batteryLevel(forPercent: percent) {
        case .critical: return .systemRed
        case .elevated: return .systemYellow
        case .normal: return .systemGreen
        }
    }

    /// Whole points and even heights, so the drawn icons stay sharp on
    /// displays without Retina.
    private static func iconSize(_ icon: BatteryMenuBarIcon, readable: Bool) -> NSSize {
        switch icon {
        case .standard: return NSSize(width: readable ? 20 : 18, height: readable ? 22 : 20)
        case .exact: return NSSize(width: 24, height: 12)
        case .vertical: return NSSize(width: 10, height: 18)
        case .ring: return NSSize(width: 16, height: 16)
        }
    }

    /// The system symbol, which knows five levels and shows a full battery
    /// behind its bolt.
    private static func drawSymbol(in slot: NSRect, percent: Int, pluggedIn: Bool, readable: Bool,
                                   color: NSColor, levelColor: NSColor) {
        let name = BatteryPowerSupport.menuBarSymbol(percent: percent, isCharging: false, externalConnected: pluggedIn)
        // The first layer is the level, or the bolt when there is one. A single
        // translucent color is not the same as that color for every layer: the
        // system draws it lighter, and that is how the plain icon looks.
        let palette = levelColor == color ? [color] : pluggedIn ? [color, levelColor] : [levelColor, color]
        let configuration = NSImage.SymbolConfiguration(pointSize: readable ? 17.0 : 15.5, weight: .regular)
            .applying(NSImage.SymbolConfiguration(paletteColors: palette))
        guard let symbol = NSImage(systemSymbolName: name, accessibilityDescription: nil)?
            .withSymbolConfiguration(configuration) else { return }
        // draw(in:) stretches the image to exactly fill the rect, so clamping
        // only the width while leaving height at the symbol's full natural size
        // squished wide glyphs like the battery icon. Scale both dimensions
        // together to keep the glyph's own proportions.
        let scale = min(slot.width / symbol.size.width, 1)
        let size = NSSize(width: symbol.size.width * scale, height: symbol.size.height * scale)
        symbol.draw(in: NSRect(x: slot.minX, y: slot.midY - size.height / 2, width: size.width, height: size.height))
    }

    /// The drawn icons, whose level follows the charge to the point. On
    /// external power the bolt is cut out of the level and drawn above it, so
    /// both read at any charge.
    private static func drawLevel(_ icon: BatteryMenuBarIcon, in rect: NSRect, fraction: CGFloat, pluggedIn: Bool,
                                  color: NSColor, levelColor: NSColor) {
        let outline = CGMutablePath()
        var level: CGPath = CGMutablePath()
        var center = CGPoint(x: rect.midX, y: rect.midY)
        var boltSize = CGSize(width: 6, height: 9)

        if icon == .ring {
            let lineWidth: CGFloat = 2.5
            func arc(_ turn: CGFloat) -> CGPath {
                let path = CGMutablePath()
                path.addArc(center: center, radius: (rect.width - lineWidth) / 2, startAngle: .pi / 2,
                            endAngle: .pi / 2 - 2 * .pi * turn, clockwise: true)
                return stroke(path, lineWidth)
            }
            outline.addPath(arc(1))
            if fraction > 0 { level = arc(fraction) }
        } else {
            // One battery lying down; the vertical one is the same, stood up.
            let vertical = icon == .vertical
            let length = vertical ? rect.height : rect.width
            let thickness = vertical ? rect.width : rect.height
            var place = vertical
                ? CGAffineTransform(a: 0, b: 1, c: 1, d: 0, tx: rect.minX, ty: rect.minY)
                : CGAffineTransform(translationX: rect.minX, y: rect.minY)
            let body = CGRect(x: 0, y: 0, width: length - 3, height: thickness)
            outline.addPath(stroke(rounded(body.insetBy(dx: 0.5, dy: 0.5), 2.5), 1), transform: place)
            outline.addPath(rounded(CGRect(x: length - 2, y: thickness / 2 - 2, width: 1.5, height: 4), 0.75),
                            transform: place)
            let inside = body.insetBy(dx: 2, dy: 2)
            if fraction > 0 {
                let filled = CGRect(x: inside.minX, y: inside.minY,
                                    width: max(1, inside.width * fraction), height: inside.height)
                level = rounded(inside, 1.25).intersection(CGPath(rect: filled, transform: nil))
                level = level.copy(using: &place) ?? level
            }
            center = CGPoint(x: body.midX, y: body.midY).applying(place)
            boltSize = CGSize(width: 5.6, height: vertical ? 9 : 8)
        }

        fill(outline, icon == .ring ? color.withAlphaComponent(0.3) : color)
        guard pluggedIn else { return fill(level, levelColor) }
        let bolt = bolt(center: center, size: boltSize)
        fill(level.subtracting(bolt), levelColor)
        fill(bolt.subtracting(level), color)
    }

    private static func bolt(center: CGPoint, size: CGSize) -> CGPath {
        let points: [CGPoint] = [CGPoint(x: 0.65, y: 1), CGPoint(x: 0, y: 0.43), CGPoint(x: 0.44, y: 0.43),
                                 CGPoint(x: 0.35, y: 0), CGPoint(x: 1, y: 0.57), CGPoint(x: 0.56, y: 0.57)]
        let path = CGMutablePath()
        path.addLines(between: points.map {
            CGPoint(x: center.x + ($0.x - 0.5) * size.width, y: center.y + ($0.y - 0.5) * size.height)
        })
        path.closeSubpath()
        return path
    }

    private static func rounded(_ rect: CGRect, _ radius: CGFloat) -> CGPath {
        CGPath(roundedRect: rect, cornerWidth: radius, cornerHeight: radius, transform: nil)
    }

    private static func stroke(_ path: CGPath, _ width: CGFloat) -> CGPath {
        path.copy(strokingWithWidth: width, lineCap: .butt, lineJoin: .round, miterLimit: 1)
    }

    private static func fill(_ path: CGPath, _ color: NSColor) {
        guard let context = NSGraphicsContext.current?.cgContext else { return }
        context.addPath(path)
        context.setFillColor(color.cgColor)
        context.fillPath()
    }
}
