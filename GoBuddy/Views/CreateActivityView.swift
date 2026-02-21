//
//  CreateActivityView.swift
//  GoBuddy
//
//  Created by Chenyu Wang on 3/1/25.
//

import SwiftUI

struct CreateActivityView: View {
    @State private var activitySummary = ""
    @State private var description = ""
    @State private var startDate = Date()
    @State private var endDate = Date()
    @State private var groupSize = ""
    @State private var permissionToJoin = false
    @State private var otherComments = ""
    @State private var selectedActivityType = 0
    @State private var image: Image? = nil
    @State private var showImagePicker = false
    
    let activityTypes = ["A drop down menu", "Type 1", "Type 2", "Type 3"] // Example activity types
    
    var body: some View {
        VStack {
            Text("New Activity")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding()

            // Quick Summary Field
            TextField("A quick summary of the activity:", text: $activitySummary)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()

            // Description Field
            TextField("Detail description:", text: $description)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()

            // Start and End Date Fields
            HStack {
                DatePicker("Start date:", selection: $startDate, displayedComponents: .date)
                    .padding()
                
                DatePicker("End date:", selection: $endDate, displayedComponents: .date)
                    .padding()
            }

            // Group Size Field
            TextField("Group size:", text: $groupSize)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()

            // Permission Checkbox
            Toggle("Permission to join?", isOn: $permissionToJoin)
                .padding()

            // Other Comments Field
            TextField("Other comments:", text: $otherComments)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()

            // Activity Type Dropdown
            Picker("Activity Type:", selection: $selectedActivityType) {
                ForEach(0..<activityTypes.count) { index in
                    Text(self.activityTypes[index])
                }
            }
            .pickerStyle(MenuPickerStyle())
            .padding()

            // Image Picker
            Button(action: {
                showImagePicker.toggle()
            }) {
                Text("Upload any image here")
                    .foregroundColor(.blue)
                    .padding()
                    .border(Color.gray, width: 1)
                    .frame(maxWidth: .infinity)
            }
            .sheet(isPresented: $showImagePicker) {
                ImagePicker(image: $image) // Create a custom ImagePicker View to handle image selection
            }

            // Post Now Button
            Button(action: {
                postActivity()
            }) {
                Text("Post now")
                    .font(.title)
                    .foregroundColor(.white)
                    .frame(width: 200, height: 50)
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            .padding()
            
            Spacer()
        }
        .padding()
    }

    private func postActivity() {
        // Handle the post activity logic (e.g., save to Firebase, etc.)
        print("Activity posted: \(activitySummary)")
    }
}

struct CreateActivityView_Previews: PreviewProvider {
    static var previews: some View {
        CreateActivityView()
    }
}

// Image Picker Component (for image upload functionality)
struct ImagePicker: View {
    @Binding var image: Image?

    var body: some View {
        // You can use an image picker framework like `UIImagePickerController`
        // for iOS to allow the user to pick an image. This is just a placeholder.
        Text("Image Picker Here")
            .padding()
    }
}
