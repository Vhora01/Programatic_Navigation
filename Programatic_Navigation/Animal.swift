//
//  Animal.swift
//  Programatic_Navigation
//
//  Created by Prakash on 29/08/25.
//

import Foundation

enum AnimalType:String, Hashable,CaseIterable{
    case mammals
    case bird
    case reptile
    case fish
}

protocol AnimalCharacteristic:Identifiable,Hashable{
    var id : UUID {get}
    var name : String {get}
    var desciption : String {get}
    var type: AnimalType {get}
}


struct Animal:AnimalCharacteristic{
    var desciption: String
    
    var id: UUID = UUID()
    var name: String
    
    var type: AnimalType
    
    init(name: String, type: AnimalType,desciption: String) {
        self.name = name
        self.type = type
        self.desciption = desciption
    }
}


let animals : [Animal] = [
    Animal(name: "tiger", type: .mammals,desciption: "Tiger is powerful hunters with sharp teeth, strong jaws and agile bodies. It is the largest terrestrial mammal whose diet consists entirely of meat; the largest tiger ever recorded was an Amur tiger. The tiger's closest relative is the lion. In fact, without fur, it is difficult to distinguish a tiger from a lion."),
    Animal(name: "bat", type: .mammals,desciption: "Bat is very light weight to make it easier for them to fly. The western pipistrelle bat weighs less than a penny, while the greater mastiff bat weighs about two ounces (57 grams). Bats have fur on their bodies, sometimes including their head. Their wings, however, do not have fur."),
    Animal(name: "elephant", type: .mammals,desciption: "Elephant is the largest land mammal on earth and have distinctly massive bodies, large ears, and long trunks. They use their trunks to pick up objects, trumpet warnings, greet other elephants, or suck up water for drinking or bathing, among other uses."),
    Animal(name: "rabbit", type: .mammals,desciption: "Rabbit is small, furry mammal with long ears, short fluffy tails, and strong, large hind legs. Rabbit has 2 pairs of sharp incisors (front teeth), one pair on top and one pair on the bottom."),
    Animal(name: "lizard", type: .reptile,desciption: "Lizard is scaly-skinned reptile that are usually distinguished from snakes by the possession of legs, movable eyelids, and external ear openings. However, some traditional (that is, non-snake) lizards lack one or more of these features."),
    Animal(name: "snake", type: .reptile,desciption: "Long, scale-covered vertebrates with limbless bodies. They also lack eyelids and external ear openings. Along the underside of the body, snakes have a specialized row of scales. Some families of snake retain vestigial pelvic girdles although none have pectoral girdles."),
    Animal(name: "turtle", type: .reptile,desciption: "Turtle is reptile of the order Testudines, characterized by a special shell developed mainly from their ribs. Modern turtles are divided into two major groups, the Pleurodira (side necked turtles) and Cryptodira (hidden necked turtles), which differ in the way the head retracts."),
    Animal(name: "crocodile", type: .reptile,desciption: "Crocodile is grayish-green and prefer coastal, brackish and salt-water habitats. It has a narrow, tapered, triangular snout. Also, the fourth tooth on either side of the lower jaw of an alligator fits into an internal socket in the upper jaw so that these teeth are hidden when the mouth is closed."),
    Animal(name: "chicken", type: .bird,desciption: "Chicken is average-sized fowls, characterized by smaller heads, short beaks and wings, and a round body perched on featherless legs. Exact size varies greatly among breeds, as does color. In many breeds, both sexes will have fleshy skin folds on the chin and atop the head, known as wattles and combs, respectively."),
    Animal(name: "hummingbird", type: .bird,desciption: "Hummingbird has compact bodies with relatively long, bladelike wings having anatomical structure enabling helicopter-like flight in any direction, including the ability to hover. Particularly while hovering, the wing beats produce the humming sounds, which function to alert other birds."),
    Animal(name: "parrot", type: .bird,desciption: "Parrot (Psittaciformes), also known as psittacines (/ˈsɪtəsaɪnz/), is bird with a strong curved beak, upright stance, and clawed feet. Parrot is classified in four families that contain roughly 410 species in 101 genera, found mostly in tropical and subtropical regions."),
    Animal(name: "crow", type: .bird,desciption: "Crow is large birds with shiny black feathers. It often live together in large families. Crow is known for their loud voices and their intelligence. These clever, curious birds have a reputation as thieves and pranksters."),
    Animal(name: "pigeon", type: .bird,desciption: "Pigeon is gentle, plump, small-billed birds with a skin saddle (cere) between the bill and forehead. All pigeons strut about with a characteristic bobbing of the head. Because of their long wings and powerful flight muscles, they are strong, swift fliers."),
    Animal(name: "eel", type: .fish,desciption: "Eel is characterized by their elongated, wormlike bodies. Unlike most fish, eels do not have pelvic fins, and most species do not have pectoral fins. Eels have a continuous dorsal, anal, and caudal fin that runs around the tail tip. To swim, eels generate waves that travel the length of their bodies"),
    Animal(name: "shark", type: .fish,desciption: "Shark is fishe and most have the typical fusiform body shape. Like other fishes, shark is ectothermic (cold-blooded), live in water, has fins, and breathe with gills. However, shark differ from Osteichthyes fish. One difference is that a shark's skeleton is made of cartilage instead of bone."),
    Animal(name: "salmon", type: .fish,desciption: "Salmon has sleek, streamlined bodies that typically change color throughout their lifetimes. While in freshwater, Atlantic salmon are brown and spotted. When they migrate to the ocean, they turn silvery. Atlantic salmon is the largest salmon species, typically growing to just under four feet in length."),
    Animal(name: "seahorse", type: .fish,desciption: "Seahorse is elongate with rigid body armor and swim upright. Pectoral fins on the sides and a small dorsal fin on the back of a seahorse's body wave rapidly to move the seahorse through the water. They feed using small mouths at the end of tubular snouts."),
]
