//
//  HomePageView.swift
//  GoBuddy
//
//  Created by Chenyu Wang on 2/26/25.
//

import SwiftUI

struct HomePageView: View {
    @State private var searchText = ""
    @State private var showFilter = false  // Controls the showing of filter modal
    @State private var indoorOutdoorSelection = "Indoor"
    @State private var citySelection = "within the city"
    @State private var distance: Double = 5.0
    @State private var minPeople = 1
    @State private var maxPeople = 5

    var body: some View {
        VStack {
            // Search bar at the top
            HStack {
                TextField("Search", text: $searchText)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                    .padding(.horizontal)
                    .padding(.top, 20)

                Button(action: {
                    showFilter.toggle()
                }) {
                    Text("Filter")
                        .foregroundColor(.blue)
                        .padding(.trailing)
                }
            }

            // Grid of activities (represented as grey blocks)
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                    ForEach(0..<6, id: \.self) { _ in
                        VStack {
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 150)
                                .cornerRadius(10)
                        }
                    }
                }
                .padding(.horizontal)
            }
            
            Spacer()
        }
        .navigationBarTitle("Home Page", displayMode: .inline)
        .sheet(isPresented: $showFilter) {
            FilterView(
                indoorOutdoorSelection: $indoorOutdoorSelection,
                citySelection: $citySelection,
                distance: $distance,
                minPeople: $minPeople,
                maxPeople: $maxPeople
            )
        }
    }
}

struct FilterView: View {
    @Binding var indoorOutdoorSelection: String
    @Binding var citySelection: String
    @Binding var distance: Double
    @Binding var minPeople: Int
    @Binding var maxPeople: Int
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Indoor/Outdoor")) {
                    Picker("Indoor/Outdoor", selection: $indoorOutdoorSelection) {
                        Text("Indoor").tag("Indoor")
                        Text("Outdoor").tag("Outdoor")
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }

                Section(header: Text("Within the city")) {
                    Picker("Within the city", selection: $citySelection) {
                        Text("within the city").tag("within the city")
                        Text("outside the city").tag("outside the city")
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }

                Section(header: Text("Distance")) {
                    Slider(value: $distance, in: 1...100, step: 1)
                    Text("Distance: \(Int(distance)) miles")
                        .foregroundColor(.gray)
                }

                Section(header: Text("Minimum number of people")) {
                    Picker("Min number of people", selection: $minPeople) {
                        ForEach(1..<6, id: \.self) { num in
                            Text("\(num)")
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }

                Section(header: Text("Maximum number of people")) {
                    Picker("Max number of people", selection: $maxPeople) {
                        ForEach(1..<6, id: \.self) { num in
                            Text("\(num)")
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
                
                Button(action: {
                    // Apply filters functionality
                    print("Filters applied")
                }) {
                    Text("Apply filters")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
            .navigationBarTitle("Filters", displayMode: .inline)
        }
    }
}

struct HomePageView_Previews: PreviewProvider {
    static var previews: some View {
        HomePageView()
    }
}
