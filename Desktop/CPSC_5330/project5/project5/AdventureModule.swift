struct AdventureModel {

    let nodes: [AdventureNode] = [

        // 0
        AdventureNode(
            story: "You wake up in a dungeon.",
            option1Text: "Walk down the hallway",
            option2Text: "Enter the dark room"
        ),

        // 1
        AdventureNode(
            story: "You walk down a hallway.",
            option1Text: "Inspect the locked door",
            option2Text: "Enter the glowing loot room"
        ),

        // 2
        AdventureNode(
            story: "You enter a dark room.",
            option1Text: "Climb the staircase",
            option2Text: "Explore the tunnel"
        ),

        // 3
        AdventureNode(
            story: "You find a locked door with strange symbols.",
            option1Text: "Touch the symbols",
            option2Text: "Kick the door"
        ),

        // 4
        AdventureNode(
            story: "You discover a room filled with glowing loot.",
            option1Text: "Take the loot",
            option2Text: "Leave immediately"
        ),

        // 5
        AdventureNode(
            story: "You see a staircase with light above.",
            option1Text: "Climb the stairs",
            option2Text: "Go back down"
        ),

        // 6
        AdventureNode(
            story: "You find a narrow tunnel with fresh air.",
            option1Text: "Enter the tunnel",
            option2Text: "Turn around"
        ),

        // 7–14 (ENDINGS)
        AdventureNode(story: "Treasure! 🎉", option1Text: nil, option2Text: nil),
        AdventureNode(story: "Trap! 💀", option1Text: nil, option2Text: nil),
        AdventureNode(story: "Safe escape! 🎉", option1Text: nil, option2Text: nil),
        AdventureNode(story: "Cursed! 💀", option1Text: nil, option2Text: nil),
        AdventureNode(story: "Freedom! 🎉", option1Text: nil, option2Text: nil),
        AdventureNode(story: "You fall. 💀", option1Text: nil, option2Text: nil),
        AdventureNode(story: "Tunnel escape! 🎉", option1Text: nil, option2Text: nil),
        AdventureNode(story: "Tunnel collapse. 💀", option1Text: nil, option2Text: nil)
    ]
}
