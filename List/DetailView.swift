//
//  detaialView.swift
//  List
//
//  Created by 松井奏人 on 2025/10/19.
//

import SwiftUI
import AVFAudio

struct DetaialView: View {
    @State var animal: Animal
    @State var player: AVAudioPlayer!
    
    var body: some View {
        VStack{
            Text(animal.name)
                .font(.title)
                .bold()
            Spacer()
            Image(animal.imageName)
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: 30))
                .shadow(radius: 10)
            Spacer()
            Spacer()
            Button{
                player.currentTime = 0
                player.play()
            }label:{
                Text("鳴き声を聞く")
            }
            .buttonStyle(BorderedProminentButtonStyle())
        }
        .padding()
        .onAppear {
            player = try! AVAudioPlayer(data: animal.sound)
        }
    }
}

#Preview {
    DetaialView(animal: .cat)
}
