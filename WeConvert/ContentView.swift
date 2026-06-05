//
//  ContentView.swift
//  WeConvert
//
//  Created by Lucas Anacleto on 04/06/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var currentUnitTemperatureInput = "Celsius"
    @State private var currentUnitTemperatureOutput = "Fahrenheit"
    @State private var unitsOfTemperature = ["Celsius", "Fahrenheit", "Kelvin"]
    @State private var inputValue = 0.0
    @FocusState private var inputIsFocused: Bool
    
    func convertTemperature(value: Double, from: String, to: String) -> Double {

        switch (from, to) {

        case ("Celsius", "Fahrenheit"):
            return (value * 9 / 5) + 32

        case ("Fahrenheit", "Celsius"):
            return (value - 32) * 5 / 9

        case ("Celsius", "Kelvin"):
            return value + 273.15

        case ("Kelvin", "Celsius"):
            return value - 273.15

        case ("Fahrenheit", "Kelvin"):
            return (value - 32) * 5 / 9 + 273.15

        case ("Kelvin", "Fahrenheit"):
            return (value - 273.15) * 9 / 5 + 32

        default:
            return value
        }
    }
    
    var outputValue: Double {
        convertTemperature(value: inputValue, from: currentUnitTemperatureInput, to: currentUnitTemperatureOutput)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("From") {
                    Picker("Select the input unit", selection: $currentUnitTemperatureInput) {
                        ForEach(unitsOfTemperature, id: \.self) {
                            Text($0)
                        }
                        
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("To") {
                    Picker("Select the output unit", selection: $currentUnitTemperatureOutput) {
                        ForEach(unitsOfTemperature, id: \.self) {
                            Text($0)
                        }
                        
                    }
                    .pickerStyle(.segmented)
                }
                
                Section {
                    Text("From: \(currentUnitTemperatureInput)")
                    TextField("Enter a input value", value: $inputValue, format: .number )
                        .keyboardType(.decimalPad)
                        .fontWeight(.thin)
                        .focused($inputIsFocused)
                    
                    Text("To: \(currentUnitTemperatureOutput)")
                    Text(outputValue, format: .number.precision(.fractionLength(2)))
                }
            }
            .navigationTitle("WeConvert")
            .toolbar {
                if inputIsFocused {
                    Button("Done") {
                        inputIsFocused = false
                    }
                }
            }
        }
        
    }
}

#Preview {
    ContentView()
}
