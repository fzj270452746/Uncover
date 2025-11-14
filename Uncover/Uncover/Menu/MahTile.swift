//
//  MahTile.swift
//  Uncover
//
//  Created by Zhao on 2025/11/13.
//

import UIKit

struct MahTile {
    let image: UIImage
    let id: String
    
    static func getAllTiles() -> [MahTile] {
        return [
            // Ayi series
            MahTile(image: modelImageAyi1, id: "Ayi1"),
            MahTile(image: modelImageAyi2, id: "Ayi2"),
            MahTile(image: modelImageAyi3, id: "Ayi3"),
            MahTile(image: modelImageAyi4, id: "Ayi4"),
            MahTile(image: modelImageAyi5, id: "Ayi5"),
            MahTile(image: modelImageAyi6, id: "Ayi6"),
            MahTile(image: modelImageAyi7, id: "Ayi7"),
            MahTile(image: modelImageAyi8, id: "Ayi8"),
            MahTile(image: modelImageAyi9, id: "Ayi9"),
            
            // Byi series
            MahTile(image: modelImageByi1, id: "Byi1"),
            MahTile(image: modelImageByi2, id: "Byi2"),
            MahTile(image: modelImageByi3, id: "Byi3"),
            MahTile(image: modelImageByi4, id: "Byi4"),
            MahTile(image: modelImageByi5, id: "Byi5"),
            MahTile(image: modelImageByi6, id: "Byi6"),
            MahTile(image: modelImageByi7, id: "Byi7"),
            MahTile(image: modelImageByi8, id: "Byi8"),
            MahTile(image: modelImageByi9, id: "Byi9"),
            
            // Cyi series
            MahTile(image: modelImageCyi1, id: "Cyi1"),
            MahTile(image: modelImageCyi2, id: "Cyi2"),
            MahTile(image: modelImageCyi3, id: "Cyi3"),
            MahTile(image: modelImageCyi4, id: "Cyi4"),
            MahTile(image: modelImageCyi5, id: "Cyi5"),
            MahTile(image: modelImageCyi6, id: "Cyi6"),
            MahTile(image: modelImageCyi7, id: "Cyi7"),
            MahTile(image: modelImageCyi8, id: "Cyi8"),
            MahTile(image: modelImageCyi9, id: "Cyi9")
        ]
    }
}

