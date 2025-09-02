//
//  ContentView.swift
//  RockPaperScissors
//
//  Created by Sanguo Joseph Ledoux on 8/30/25.
//

import SwiftUI

struct ContentView: View {
    
    let game = ["rock", "scissors", "paper"]
    
    @State private var aiSelection = 0
    @State private var playerSelection = 0
   @State private var showSelection = false
    @State private var aiScore = 0
    @State private var playerScore = 0
    @State private var showAlert = false
    @State private var userWon = false
    @State private var aiWon = false
    @State private var tie = false
    @State private var showResult = false
    @State private var centerTitle = "First To 5"
    
    
    func play(for value: Int){
        print("🔵 play() called with value: \(value)")
        
        aiSelection = Int.random(in: 0...2)
        playerSelection = value
        
        
        
        showSelection = true
        
        if(aiSelection == playerSelection){
            tie = true
            centerTitle = "Tied"
            return
        }
        else if((aiSelection == 0 && playerSelection == 1) || (aiSelection == 1  && playerSelection == 2) || (aiSelection == 2 && playerSelection == 0) ){
            aiScore += 1
            aiWon = true
            centerTitle = "AI WON"
        }else{
            playerScore += 1
            userWon = true
            centerTitle = "PLAYER WON"
            
        }
        
        if(aiScore == 5 || playerScore == 5){
            showResult = true
        }
        
        
    }
    
    func nextRound(){
        aiSelection = 0
        showSelection = false
        aiWon = false
        userWon = false
        tie = false
        centerTitle = "First To 5"
    }
    
    func resetGame(){
        nextRound()
        aiScore = 0
        playerScore = 0
    }
    
    
    
    struct GameOptions : View {
        
        let game : [String]
        var body : some View {
            HStack(alignment: .center, ){
                ForEach(game , id: \.self){
                    
                    
                    Image($0)
                    
                    
                }
            }.scaleEffect(0.5)
        }
    }
    var body: some View {
        NavigationStack {
            ZStack{
                Color.gray.opacity(0.2)
                
                VStack{
                    Spacer()
                    Spacer()
                    VStack{
                        if showSelection {
                            Image(game[aiSelection])
                                .scaleEffect(0.4)
                                .frame( width:60, height: 60)
                        } else {
                            Text("Waiting for Your Move...")
                                .foregroundStyle(.gray)
                                .font(.headline)
                        }
                    }.frame(height: 120)
                        .frame(maxWidth:.infinity)
                     .background(.white)
                     .clipShape(.rect(cornerRadius: 15))
                     .border(aiWon ? .green : .white.opacity(0), width: 2)
                     .border(userWon ? .red: .white.opacity(0), width:2)
                     .border(tie ? .gray : .white.opacity(0), width: 2)
                
            
            
            Spacer()
                    
                        VStack{
                            
                            VStack{
                                Text("\(aiScore)/5")
                                    .foregroundStyle(.gray.opacity(0.8))
                                    .font(.caption)
                                HStack(spacing : 0){
                                    ForEach(0..<5, id: \.self){id in
                                        Text("")
                                            .frame(maxWidth: .infinity, maxHeight: 10)
                                            .background(aiScore >= id + 1 ? .green : .gray.opacity(0.5))
                                            .clipShape(id == 0 ? UnevenRoundedRectangle(topLeadingRadius: 20, bottomLeadingRadius: 20, bottomTrailingRadius: 0, topTrailingRadius: 0, style: .continuous) : .rect())
                                            .clipShape(id == 4 ? UnevenRoundedRectangle(topLeadingRadius: 0, bottomLeadingRadius: 0, bottomTrailingRadius: 20, topTrailingRadius: 20, style: .continuous) : .rect())
                                    }
                                }.padding(.horizontal)
                                
                            }
                            
                            
                            VStack(alignment:.center){
                                Text(centerTitle)
                                    .font(.title.weight(.semibold))
                                    .padding(.vertical, 15)
                                
                                
                            }.frame(maxWidth:.infinity)
                                .listRowSeparator(.hidden, edges: .all)
                            
                            
                            VStack{
                                HStack(spacing : 0){
                                    ForEach(0..<5, id: \.self){id in
                                        Text("")
                                            .frame(maxWidth: .infinity, maxHeight: 10)
                                            .background(playerScore >= id + 1 ? .green : .gray.opacity(0.5))
                                            .clipShape(id == 0 ? UnevenRoundedRectangle(topLeadingRadius: 20, bottomLeadingRadius: 20, bottomTrailingRadius: 0, topTrailingRadius: 0, style: .continuous) : .rect())
                                            .clipShape(id == 4 ? UnevenRoundedRectangle(topLeadingRadius: 0, bottomLeadingRadius: 0, bottomTrailingRadius: 20, topTrailingRadius: 20, style: .continuous) : .rect())
                                    }
                                }
                                .padding(.horizontal)
                                Text("\(playerScore)/5")
                                    .foregroundStyle(.gray.opacity(0.8))
                                    .font(.caption)
                            }
                        }
                        
                        .frame(height: 170)
                        .background(.white)
                        
                        .clipShape(.rect(cornerRadius: 15))
                            
                   
                
                
                Spacer()
                
                Section{
                    HStack(alignment: .center, spacing: 40) {
                        ForEach(game.indices, id: \.self) { id in
                            let buttonId = id  // Capture the value explicitly
                            

                            if showSelection {
                                if buttonId == playerSelection {
                                    Image(game[buttonId])
                                        .scaleEffect(0.4)
                                    
                                        .frame(width: 60, height: 60) // Fixed frame
                                    
                                } else {
                                    Image(game[buttonId])
                                        .scaleEffect(0.4)
                                        .opacity(0.3)
                                        .frame(width: 60, height: 60) // Fixed frame
                                }
                            } else {
                                Button {
                                    play(for: buttonId)
                                } label: {
                                    Image(game[buttonId])
                                        .scaleEffect(0.4)
                                        .frame(width: 60, height: 60) // Constrain the image size
                                }
                                .buttonStyle(PlainButtonStyle())
                                // Constrain the button size
                                
                            }
                        }
                        
                    }
                    .frame(height: 120)
                    .frame(maxWidth: .infinity)
                    .background(.white)
                    
                    .clipShape(.rect(cornerRadius: 15))
                    .border(userWon ? .green : .white.opacity(0), width: 2)
                    .border(aiWon ? .red: .white.opacity(0), width:2)
                    .border(tie ? .gray : .white.opacity(0), width: 2)
                    
                    
                    Spacer()
                    
                    HStack{
                        Button("Reset"){
                            showAlert = true
                        }.alert("Restart Game", isPresented: $showAlert){
                            Button("Cancel", role:.cancel){
                                
                            }
                            Button("Reset", role:.destructive){
                                resetGame()
                            }
                        } message: {
                            Text("Running away from ai ??")
                        }
                        Spacer()
                        Button( showResult ? "Results": "Next Round"){
                            nextRound()
                        }.alert(playerScore > aiScore ? "PLAYER WINS" : "AI WINS", isPresented: $showResult){
                            Button("Close", role:.destructive){
                                showResult = false
                            }
                            Button("Restart", role:.cancel){
                                resetGame()
                            }
                            
                        } message: {
                            Text("player : \(playerScore) | ai : \(aiScore)")
                        }
                    }.padding(.horizontal,20)
                    Spacer()
                }
                }.padding(.horizontal , 20)
            


                
            }.navigationTitle("Rock Paper Scissors")
                .navigationBarTitleDisplayMode(.inline)
                .ignoresSafeArea()
                

}
            }
        
}

#Preview {
    ContentView()
}
