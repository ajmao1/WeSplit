//
//  ContentView.swift
//  WeSplit
//
//  Created by AJ Mao on 11/10/25.
//

import SwiftUI

struct ContentView: View {
    //Check Amount, number of people, and Tip Percentage
    
    @State private var checkAmount: Double = 0.0
    @State private var numberOfPeople: Int = 2
    @State private var tipPercentage: Int = 20
    @FocusState private var isFocused: Bool
    
    let tipPercentages: [Int] = [10, 15, 20, 25, 0]
    
    var totalPerPerson: Double {
        let peopleCount = Double(numberOfPeople + 2)
        let tipSelection = Double(tipPercentage)
        
        let tipAmount: Double = checkAmount / 100 * tipSelection
        let grandTotal: Double = checkAmount + tipAmount
        let amountperPerson: Double = grandTotal / peopleCount
        
        return amountperPerson
        
    }
    
    var body: some View {
        
        NavigationStack{
            Form {
                Section("Check Amount") {
                    TextField("Amount", value: $checkAmount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .keyboardType(.decimalPad)
                        .focused($isFocused)
                }
                
                Section("How much tip would you like to leave?") {
                    Picker("Tip Percentage", selection: $tipPercentage) {
                        ForEach(tipPercentages, id: \.self){
                            Text($0, format: .percent)
                        }
                    }.pickerStyle(.segmented)
                }
                
                Picker("Number of People", selection: $numberOfPeople) {
                    ForEach(2..<100){
                        Text("\($0)")
                    }
                }   .pickerStyle(.navigationLink)
                
                Section("Total per Person") {
                    Text(totalPerPerson, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
                
                    
            }   .navigationTitle(Text("WeSplit")).toolbarTitleDisplayMode(.inline)
                .toolbar {
                    if isFocused {
                        Button("Done") {
                        isFocused = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
