// ChinApex 应用图标（亮色版 · 对齐 iOS 系统图标语言）
// 设计：暖米纸/淡金满版渐变背景（明亮、干净）+ 居中朱砂印章（圆角方印，柔和投影，
// 内嵌白色篆刻边框）+ 印中白色「文」字（衬线，落款气质）+ 顶部柔光。
// 红印在亮底上跳出，国风 + 现代亮色观感。无暗底、无 alpha。
// 运行：swift scripts/make_icon.swift
//
// 注意：使用 noneSkipLast（无 alpha 通道）上下文，输出 PNG 不含透明通道，
// 直接满足 App Store「图标不允许 alpha」的要求，无需再压平。

import AppKit
import CoreGraphics

let S = 1024
let cs = CGColorSpace(name: CGColorSpace.sRGB)!
let ctx = CGContext(data: nil, width: S, height: S, bitsPerComponent: 8,
                    bytesPerRow: 0, space: cs,
                    bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!

func color(_ r: CGFloat, _ g: CGFloat, _ b: CGFloat, _ a: CGFloat = 1) -> CGColor {
    CGColor(colorSpace: cs, components: [r, g, b, a])!
}

// MARK: 1. 暖米纸/淡金满版渐变背景（明亮）
let bg = CGGradient(colorsSpace: cs,
                    colors: [color(1.00, 0.99, 0.95),   // 顶：暖白
                             color(1.00, 0.95, 0.84),   // 中：米金
                             color(0.99, 0.89, 0.72)] as CFArray, // 底：淡金
                    locations: [0, 0.55, 1])!
ctx.drawLinearGradient(bg,
                       start: CGPoint(x: 0, y: S),
                       end: CGPoint(x: S, y: 0),
                       options: [])

// MARK: 2. 顶部柔光高光
let glow = CGGradient(colorsSpace: cs,
                      colors: [color(1, 1, 1, 0.55), color(1, 1, 1, 0)] as CFArray,
                      locations: [0, 1])!
ctx.drawRadialGradient(glow,
                       startCenter: CGPoint(x: S/2, y: Int(Double(S) * 0.88)), startRadius: 0,
                       endCenter: CGPoint(x: S/2, y: Int(Double(S) * 0.88)), endRadius: CGFloat(S) * 0.6,
                       options: [])

// MARK: 3. 朱砂印章（圆角方印）
let sealSize: CGFloat = 540
let sealRect = CGRect(x: (CGFloat(S) - sealSize) / 2,
                      y: (CGFloat(S) - sealSize) / 2,
                      width: sealSize, height: sealSize)
let sealPath = CGPath(roundedRect: sealRect, cornerWidth: 96, cornerHeight: 96, transform: nil)

// 投影
ctx.saveGState()
ctx.setShadow(offset: CGSize(width: 0, height: -16), blur: 36, color: color(0.55, 0.18, 0.10, 0.28))
ctx.addPath(sealPath)
ctx.setFillColor(color(0.80, 0.25, 0.20))   // 朱砂
ctx.fillPath()
ctx.restoreGState()

// 印面细微渐变（让朱砂更有体积）
ctx.saveGState()
ctx.addPath(sealPath); ctx.clip()
let sealGrad = CGGradient(colorsSpace: cs,
                          colors: [color(0.88, 0.32, 0.26), color(0.72, 0.20, 0.16)] as CFArray,
                          locations: [0, 1])!
ctx.drawLinearGradient(sealGrad,
                       start: CGPoint(x: sealRect.minX, y: sealRect.maxY),
                       end: CGPoint(x: sealRect.maxX, y: sealRect.minY),
                       options: [])
ctx.restoreGState()

// MARK: 4. 篆刻白边（印章内框）
let inset: CGFloat = 38
let innerRect = sealRect.insetBy(dx: inset, dy: inset)
let innerPath = CGPath(roundedRect: innerRect, cornerWidth: 64, cornerHeight: 64, transform: nil)
ctx.addPath(innerPath)
ctx.setStrokeColor(color(1, 1, 1, 0.92))
ctx.setLineWidth(12)
ctx.strokePath()

// MARK: 5. 印中白「文」字
NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current = NSGraphicsContext(cgContext: ctx, flipped: false)
let charAttrs: [NSAttributedString.Key: Any] = [
    .font: NSFont(name: "STSong", size: 380)
        ?? NSFont.systemFont(ofSize: 380, weight: .bold),
    .foregroundColor: NSColor.white,
]
let ch = NSAttributedString(string: "文", attributes: charAttrs)
let csz = ch.size()
ch.draw(at: NSPoint(x: (CGFloat(S) - csz.width) / 2,
                    y: (CGFloat(S) - csz.height) / 2 - 8))
NSGraphicsContext.restoreGraphicsState()

// MARK: 输出
let img = ctx.makeImage()!
let rep = NSBitmapImageRep(cgImage: img)
let png = rep.representation(using: .png, properties: [:])!
let out = URL(fileURLWithPath: "ChinApex/Resources/Assets.xcassets/AppIcon.appiconset/AppIcon-1024.png")
try! png.write(to: out)
print("✅ icon written to \(out.path)  (no alpha)")
