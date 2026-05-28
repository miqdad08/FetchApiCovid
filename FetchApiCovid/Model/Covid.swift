//
//  Covid.swift
//  FetchApiCovid
//
//  Created by Ahmad Miqdad on 23/05/26.
//

import Foundation
import SwiftUI

struct Total : Codable, Identifiable {
    var id: UUID?
    let jumlah_meninggal : Int
    let jumlah_sembuh : Int
    let jumlah_dirawat : Int
    let jumlah_positif : Int

}

struct Update : Codable{
    let total : Total
}

struct CovidResponse : Codable {
    let update : Update
}
