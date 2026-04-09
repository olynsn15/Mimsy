# Mimsy 🏡🫂
### ADA 1st Challenge

This mobile application project was developed as my first individual project using Swift and SwiftUI. Mimsy explores a new way of forming social connections by transforming proximity into a playful, low-pressure interaction experience.
The app allows users to create their own villager persona and discover nearby users through vibe similarity, expressed through animations rather than direct conversation. This project reflects my journey in combining technology, design, and emotional interaction to create meaningful user experiences.
<br><br>

## Features
- **Villager Persona Creation** to represent user identity in a playful way
- **Proximity-Based Discovery** using Multipeer Connectivity (no internet required)
- **Similarity Interaction System** to reveal shared traits between users
- **Animated Character Experience** powered by SpriteKit
- **Mutual Agreement Flow** to ensure safe and low-pressure interaction
- **Haptic & Audio Feedback** to enhance immersion
- Designed with a **user-centered and emotional interaction approach**
<br><br>

## Frameworks Used
- Multipeer Connectivity
- SpriteKit
- AVfoundation
- Core Motion
- UIKit (Haptics)

## Tech Stack
![Figma](https://img.shields.io/badge/Figma-F24E1E?logo=figma&logoColor=white)
![Swift](https://img.shields.io/badge/Swift-F05138?logo=swift&logoColor=white)
<br><br>

## Project Structure
```
Mimsy-FIXED/
├── bgm.mp3
├── finish.mp3
├── Mimsy/
│   ├── Assets.xcassets/
│   │   ├── AccentColor.colorset/
│   │   │   └── Contents.json
│   │   ├── AppIcon.appiconset/
│   │   │   ├── Contents.json
│   │   │   └── Group 42-5.png
│   │   ├── Contents.json
│   │   ├── cookie_broken.imageset/
│   │   │   ├── Contents.json
│   │   │   └── Frame 9.png
│   │   ├── cookie_crack1.imageset/
│   │   │   ├── Contents.json
│   │   │   └── Frame 11.png
│   │   ├── cookie_crack2.imageset/
│   │   │   ├── Contents.json
│   │   │   └── Frame 10.png
│   │   ├── cookie_whole.imageset/
│   │   │   ├── Contents.json
│   │   │   └── Frame 12.png
│   │   └── home.imageset/
│   │       ├── Contents.json
│   │       └── iPhone 17 - 4-2.png
│   ├── ContentView.swift
│   ├── Info.plist
│   ├── MimsyApp.swift
│   ├── Models/
│   │   ├── QuizQuestion.swift
│   │   ├── SimilarityResult.swift
│   │   └── Villager.swift
│   ├── Multipeer/
│   │   └── MultipeerManager.swift
│   ├── SpriteKit/
│   │   ├── VillagerAnimator.swift
│   │   ├── VillagerNode.swift
│   │   └── VillagerScene.swift
│   ├── Utilities/
│   │   ├── AudioManager.swift
│   │   ├── ColorExtension.swift
│   │   └── HapticManager.swift
│   ├── ViewModels/
│   │   ├── HomeViewModel.swift
│   │   ├── QuizViewModel.swift
│   │   └── SimilarityViewModel.swift
│   └── Views/
│       ├── Home/
│       │   └── HomeView.swift
│       ├── Modal/
│       │   └── AgreementModalView.swift
│       ├── Quiz/
│       │   ├── AnswerButtonView.swift
│       │   └── QuizView.swift
│       └── Similarity/
│           └── SimilarityView.swift
├── Mimsy.xcodeproj/
│   ├── project.pbxproj
│   ├── project.xcworkspace/
│   │   └── contents.xcworkspacedata
│   └── xcuserdata/
│       └── carolynsantana.xcuserdatad/
│           └── xcschemes/
│               └── xcschememanagement.plist
├── nearby.mp3
├── Nunito-Bold.ttf
├── Nunito-Regular.ttf
├── reveal.mp3
├── Sprites/
│   ├── body_bear.png
│   ├── body_bunny.png
│   ├── body_cat.png
│   ├── body_deer.png
│   ├── hand_controller.png
│   ├── hand_drink.png
│   ├── hand_envelope.png
│   ├── hand_flower.png
│   ├── head_bear.png
│   ├── head_bunny.png
│   ├── head_cat.png
│   ├── head_deer.png
│   ├── headacc_bow.png
│   ├── headacc_sprout.png
│   ├── headacc_starpin.png
│   ├── headacc_tophat.png
│   ├── outfit_checkered.png
│   ├── outfit_floral.png
│   ├── outfit_polkadot.png
│   └── outfit_stripes.png
└── start.mp3
```
<br>

## Notes
```
Assets Used
- Fonts : Nunito Pro (via Google Fonts (https://fonts.google.com))   
- Illustration : Self made using Figma
- Background Music : [Towball's Crossing by Towball](https://towball.itch.io/towballs-crossing-deluxe)
- Sound Effects : [Animal Crossing Soundboard by Myinstants](https://www.myinstants.com/en/search/?name=animal%20crossing)

Developed independently as part of a challenge.
```
<br><br>
