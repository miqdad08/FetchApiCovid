//
//  ContentView.swift
//  FetchApiCovid
//
//  Created by Ahmad Miqdad on 23/05/26.
//

import SwiftUI

struct ContentView: View {

    @ObservedObject var fetch = ApiService()

    var body: some View {
        
        NavigationView{
            VStack {
                ForEach(fetch.dataTotal) { data in
                    HStack {
                        HStack {
                            Spacer()
                            VStack {
                                Image(systemName: "heart.fill")
                                    .foregroundColor(.white)
                                Text("Sembuh")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                Text("\(data.jumlah_sembuh)")
                                    .font(.headline)
                                    .foregroundColor(.white)
                            }
                            Spacer()
                        }
                        .frame(height: 100)
                        .padding()
                        .background(.green)
                        .cornerRadius(20)
                        
                        HStack {
                            Spacer()
                            VStack {
                                Image(systemName: "plus.circle.fill")
                                    .foregroundColor(.white)
                                Text("Positif")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                Text("\(data.jumlah_positif)")
                                    .font(.headline)
                                    .foregroundColor(.white)
                            }
                            Spacer()
                        }
                        .frame(height: 100)
                        .padding()
                        .background(.blue)
                        .cornerRadius(20)
                    }
                    
                    HStack {
                        HStack {
                            Spacer()
                            VStack {
                                Image(systemName: "bed.double.fill")
                                    .foregroundColor(.white)
                                Text("Dirawat")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                Text("\(data.jumlah_dirawat)")
                                    .font(.headline)
                                    .foregroundColor(.white)
                            }
                            Spacer()
                        }
                        .frame(height: 100)
                        .padding()
                        .background(.orange)
                        .cornerRadius(20)
                        
                        HStack {
                            Spacer()
                            VStack {
                                Image(systemName: "waveform.path.ecg")
                                    .foregroundColor(.white)
                                Text("Meninggal")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                Text("\(data.jumlah_meninggal)")
                                    .font(.headline)
                                    .foregroundColor(.white)
                            }
                            Spacer()
                        }
                        .frame(height: 100)
                        .padding()
                        .background(.red)
                        .cornerRadius(20)
                    }
                    
                    Spacer()
                }
            }
            .padding()
            
            .navigationBarTitle("Covid 19 Data")
        }
        
    }
}

#Preview {
    ContentView()
}
