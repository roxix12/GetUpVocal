import CoreGraphics
import Foundation

/// The GetUpVocal logo's shapes, in the 1024-unit space of app/Resources/AppIcon.svg.
public enum LogoGeometry {
    /// The tile behind the mark.
    public static let tile = CGRect(x: 100, y: 100, width: 824, height: 824)
    public static let tileRadius: CGFloat = 190
    /// The orange dot.
    public static let dot = CGPoint(x: 780, y: 752)
    public static let dotRadius: CGFloat = 48

    /// The "G" (a thick round-capped stroke) and the three voice bars, as one fillable path.
    public static func mark() -> CGPath {
        let center = CGPoint(x: 505, y: 505)
        let line = CGMutablePath()
        // The long way round, from the top-right opening to the crossbar.
        line.addArc(center: center, radius: 215, startAngle: atan2(395 - 505, 690 - 505),
                    endAngle: atan2(560 - 505, 712 - 505), clockwise: true)
        line.addLine(to: CGPoint(x: 600, y: 560))
        let g = line.copy(strokingWithWidth: 118, lineCap: .round, lineJoin: .round, miterLimit: 10)
        let all = CGMutablePath()
        all.addPath(g)
        for bar in [CGRect(x: 384, y: 458, width: 36, height: 96),
                    CGRect(x: 438, y: 412, width: 36, height: 188),
                    CGRect(x: 492, y: 446, width: 36, height: 120)] {
            all.addRoundedRect(in: bar, cornerWidth: 18, cornerHeight: 18)
        }
        return all
    }
}
