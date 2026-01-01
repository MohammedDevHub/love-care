//
//  PlaySound.swift
//  Love&Care
//
//  Created by Ahmed Emad on 01/01/2026.
//

import SwiftUI
import AVFoundation

var audioPlayer : AVAudioPlayer?

func playSound(soundFile: String, soundType: String) {
    
    if let path = Bundle.main.path(forResource: soundFile, ofType: soundType) {
        
        do {
           audioPlayer = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
            audioPlayer?.play()
            
        } catch {
            print ("Unable to play sound file")
        }
    }
        
}
