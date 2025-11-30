//
//  ContentView.swift
//  TempConverter
//
//  Created by ByteDance on 30/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var input = 0.0
    @State private var fromUnit = "C"
    @State private var toUnit = "F"
    @FocusState private var isFocused: Bool
    
    let units = ["C", "F", "K"]
    
    var result: Double {
        if fromUnit == "C" {
            if toUnit == "F" { return celciusToFahrenheit(input) }
            if toUnit == "K" { return celciusToKelvin(input) }
            return input
        } else if fromUnit == "F" {
            if toUnit == "C" { return fahrenheitToCelcius(input) }
            if toUnit == "K" { return fahrenheitToKelvin(input) }
            return input
        } else if fromUnit == "K" {
            if toUnit == "C" { return kelvinToCelcius(input) }
            if toUnit == "F" { return kelvinToFahrenheit(input) }
            return input
        }
        return input
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("From") {
                    TextField("Enter value", value: $input, format: .number)
                        .keyboardType(.decimalPad)
                        .focused($isFocused)
                    
                    Picker("Unit", selection: $fromUnit) {
                        ForEach(units, id: \.self) {
                            Text($0)
                        }
                    }
                }
                
                Section("To") {
                    Picker("Unit", selection: $toUnit) {
                        ForEach(units, id: \.self) {
                            Text($0)
                        }
                    }
                }
                
                Section("Result") {
                    Text(result.formatted())
                }
            }
            .navigationTitle("TempConverter")
            .toolbar {
                if isFocused {
                    Button("Done") {
                        isFocused = false
                    }
                }
            }
        }
    }
    
    func celciusToFahrenheit(_ celcius: Double) -> Double {
        return 9 / 5 * celcius + 32
    }
    
    func celciusToKelvin(_ celcius: Double) -> Double {
        return celcius + 273.15
    }
    
    func fahrenheitToCelcius(_ fahrenheit: Double) -> Double {
        return (fahrenheit - 32) * 5 / 9
    }
    
    func fahrenheitToKelvin(_ fahrenheit: Double) -> Double {
        return (fahrenheit - 32) * 5 / 9 + 273.15
    }
    
    func kelvinToCelcius(_ kelvin: Double) -> Double {
        return kelvin - 273.15
    }
    
    func kelvinToFahrenheit(_ kelvin: Double) -> Double {
        return (kelvin - 273.15) * 9 / 5 + 32
    }
}

#Preview {
    ContentView()
}
