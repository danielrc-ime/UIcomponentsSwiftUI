import SwiftUI

struct CardView: View {
    var body: some View {
        VStack(alignment: .center, spacing: 20) {
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundColor(.white)
                .padding([.top])
            Text("Daniel Rodriguez")
                .foregroundStyle(.white)
            .font(.largeTitle)
            .padding([.leading, .trailing], 40)
            Text("iOS Developer")
                .foregroundStyle(.white)
                .font(.headline)
            Text("Likes motorcycles")
                .foregroundStyle(.white)
                .font(.caption)
                .padding([.bottom])
        }
//        .padding()
        .background(.orange) // Always before cornerRadius or clipShape
        // .cornerRadius(20)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: .black.opacity(0.5), radius: 20)
    }
}

struct SheetView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        Button("Go Back") {
            dismiss()
        }
    }
}

struct ContentView: View {
    
    @State var inputText: String = ""
    @State var sliderValue: Float = 50
    @State var showAlert: Bool = false
    @State var showSheet: Bool = false

    
    var body: some View {
        ScrollView {
            VStack {
                CardView()
                    .padding()
                TextField("Test String", text: $inputText)
                    .textFieldStyle(.roundedBorder)
                    .foregroundStyle(.mint)
                    .padding()
                SecureField("Enter password", text: $inputText)
                    .textFieldStyle(.roundedBorder)
                    .foregroundStyle(.mint)
                    .padding()
                Picker("Select Country", selection: .constant("India")) {
                    Text("India").tag("India")
                    Text("USA").tag("USA")
                    Text("UK").tag("UK")
                }
                .padding()
                Slider(value: $sliderValue, in: 0...100)
                    .padding()
                DatePicker("Select Date", selection: .constant(Date()))
                    .padding()
                
                HStack {
                    Button {
                        inputText = "Hello, World!"
                    } label: {
                        Text("Tap Me")
                    }
                    .tint(.blue)
                    .buttonStyle(.bordered)
                    
                    Button {
                        inputText = "Delete Me Pressed"
                    } label: {
                        Label {
                            Text("Delete")
                        } icon: {
                            Image(systemName: "trash")
                        }
                    }
                    .tint(.red)
                    .buttonStyle(.bordered)
                }
                
                Button("Show Alert") {
                    showAlert = true
                }
                .padding()
                
                .alert("Alerta Alerta", isPresented: $showAlert) {
                    Button("OK") {
                        showAlert = false
                    }
                } message: {
                    Text("Just checking...")
                }

                Button("Show New View") {
                    showSheet = true
                }
                
                .sheet(isPresented: $showSheet) {
                    SheetView()
                }
                                    
            }
        }
        .frame(maxWidth: .infinity)
        .background(.black.opacity(0.2))
        
    }
}
