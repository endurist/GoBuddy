//
//  HomeView.swift
//  GoBuddy
//
//  Created by Chenyu Wang on 2/24/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack {
            Text("Hello World!")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding()
        }
        .padding()
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
