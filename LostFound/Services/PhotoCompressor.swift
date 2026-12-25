//
//  PhotoCompressor.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.


import UIKit

enum PhotoCompressor {
    static func compress(_ data: Data, maxSide: CGFloat = 1200) -> Data? {
        guard let image = UIImage(data: data) else { return nil }

        let longestSide = max(image.size.width, image.size.height)
        guard longestSide > 0 else { return nil }

        let ratio = min(1, maxSide / longestSide)
        let size = CGSize(
            width: image.size.width * ratio,
            height: image.size.height * ratio
        )

        let format = UIGraphicsImageRendererFormat()
        format.scale = 1

        let renderer = UIGraphicsImageRenderer(size: size, format: format)
        return renderer.jpegData(withCompressionQuality: 0.8) { _ in
            image.draw(in: CGRect(origin: .zero, size: size))
        }
    }
}
