//
//  ContentView.swift
//  UnitConverter
//
//  Created by See Jun Long on 1/8/25.
//

import SwiftUI

struct ContentView: View {
    @State private var inputValue = 0.0
    @State private var inputUnit = "metre"
    @State private var outputUnit = "kilometre"
    @FocusState private var inputIsFocused: Bool
    
    let units = ["metre", "kilometre", "foot", "yard", "mile"]
    
    var initialConvert: Double {
        let userInput = Double(inputValue)
        
        switch inputUnit {
        case "metre":
            return userInput
        case "kilometre":
            return userInput * 1000
        case "foot":
            return userInput * 0.3048
        case "yard":
            return userInput * 0.9144
        case "mile":
            return userInput * 1609.344
        default:
            return 0.0
        }
    }
    
    var finalConvert: Double {
        let baseUnitValue = initialConvert
        
        switch outputUnit {
        case "metre":
            return baseUnitValue
        case "kilometre":
            return baseUnitValue / 1000
        case "foot":
            return baseUnitValue / 0.3048
        case "yard":
            return baseUnitValue / 0.9144
        case "mile":
            return baseUnitValue / 1609.344
        default:
            return 0.0
        }
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Input value") {
                    TextField("Input Value", value: $inputValue, format: .number)
                        .keyboardType(.decimalPad)
                        .focused($inputIsFocused)
                }
                
                Section("Input unit") {
                    Picker("Input unit", selection: $inputUnit) {
                        ForEach(units, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("Output unit") {
                    Picker("Output unit", selection: $outputUnit) {
                        ForEach(units, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("output value") {
                    Text(finalConvert, format: .number)
                }
            }
            .navigationTitle("Length Converter")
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
