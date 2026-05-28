//
//  ApiService.swift
//  FetchApiCovid
//
//  Created by Ahmad Miqdad on 23/05/26.
//

import Foundation
import SwiftUI
import Combine

class ApiService: ObservableObject {

    @Published var dataTotal = [Total]()

    init() {

        let jsonString = """
        {
            "update": {
                "total": {
                    "jumlah_positif": 2527203,
                    "jumlah_dirawat": 376015,
                    "jumlah_sembuh": 2084724,
                    "jumlah_meninggal": 66464
                }
            }
        }
        """

        guard let jsonData = jsonString.data(using: .utf8) else {
            return
        }

        do {

            let result = try JSONDecoder().decode(
                CovidResponse.self,
                from: jsonData
            )

            DispatchQueue.main.async {

                self.dataTotal = [result.update.total]

                print(self.dataTotal)
            }

        } catch {

            print(error.localizedDescription)
        }
    }
}
