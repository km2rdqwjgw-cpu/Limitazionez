import SwiftUI

struct DotPattern: View {
    let spacing: CGFloat = 24
    let radius: CGFloat = 1

    var body: some View {
        Canvas { context, size in
            let cols = Int(size.width / spacing) + 1
            let rows = Int(size.height / spacing) + 1
            for row in 0...rows {
                for col in 0...cols {
                    let center = CGPoint(x: CGFloat(col) * spacing, y: CGFloat(row) * spacing)
                    let rect = CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2)
                    context.fill(Path(ellipseIn: rect), with: .color(Theme.dot))
                }
            }
        }
    }
}
