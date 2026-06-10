//
//  RocketData.swift
//  SpaceX
//
//  Created by Prem Kumar Gundu on 5/29/26.
//

func loadRocketData() -> [Rocket] {

    let rockets: [Rocket] = [

        Rocket(
            name: "Falcon 9",
            launchDate: "2010-06-04",
            budget: "$67 Million",
            launchSite: "Cape Canaveral",
            image: ["rocket1", "rocket2"],
            country: "USA",
            successRate: "98%",
            mass: "549,054 kg",
            description: "Falcon 9 is a partially reusable two-stage rocket designed and manufactured by SpaceX. It is used for transporting satellites, cargo, and astronauts into orbit. The rocket is known for its advanced reusability system, where the first stage lands vertically after launch, significantly reducing mission costs. Falcon 9 has successfully completed numerous NASA and commercial missions, including cargo resupply missions to the International Space Station and deployment of Starlink satellites."
        ),

        Rocket(
            name: "Falcon Heavy",
            launchDate: "2018-02-06",
            budget: "$90 Million",
            launchSite: "Kennedy Space Center",
            image: ["rocket2", "rocket3"],
            country: "USA",
            successRate: "95%",
            mass: "1,420,788 kg",
            description: "Falcon Heavy is one of the most powerful operational rockets in the world, developed by SpaceX. It consists of three Falcon 9 boosters strapped together, allowing it to carry extremely heavy payloads into orbit. Falcon Heavy is capable of supporting deep-space missions and launching large satellites. Its historic first launch included the successful landing of side boosters, showcasing SpaceX’s reusable rocket technology and engineering capabilities."
        ),

        Rocket(
            name: "Starship",
            launchDate: "2023-04-20",
            budget: "$2 Billion",
            launchSite: "Texas",
            image: ["rocket1", "rocket3"],
            country: "USA",
            successRate: "Experimental",
            mass: "5,000,000 kg",
            description: "Starship is a next-generation fully reusable spacecraft and rocket system developed by SpaceX for missions to the Moon, Mars, and beyond. It is designed to carry both crew and cargo for long-duration space travel. Starship aims to revolutionize space transportation by enabling rapid reusability and significantly reducing launch costs. The spacecraft features massive payload capacity and is intended to support NASA’s Artemis lunar missions and future Mars colonization plans."
        ),

        Rocket(
            name: "PSLV",
            launchDate: "1993-09-20",
            budget: "$30 Million",
            launchSite: "Sriharikota",
            image: ["rocket3", "rocket1"],
            country: "India",
            successRate: "96%",
            mass: "320,000 kg",
            description: "The Polar Satellite Launch Vehicle (PSLV) is one of ISRO’s most reliable and versatile rockets. It has been used extensively for launching Earth observation satellites, navigation satellites, and interplanetary missions. PSLV gained international recognition after successfully launching the Chandrayaan and Mars Orbiter missions. Known for its high reliability and cost-effectiveness, PSLV has launched hundreds of satellites for multiple countries around the world."
        ),

        Rocket(
            name: "Saturn V",
            launchDate: "1967-11-09",
            budget: "$185 Million",
            launchSite: "Kennedy Space Center",
            image: ["rocket2", "rocket1"],
            country: "USA",
            successRate: "100%",
            mass: "2,970,000 kg",
            description: "Saturn V was a legendary heavy-lift launch vehicle developed by NASA for the Apollo and Skylab programs. It remains one of the tallest, heaviest, and most powerful rockets ever built. Saturn V played a historic role in carrying astronauts to the Moon during the Apollo missions, including Apollo 11, the first crewed Moon landing. Its engineering excellence and massive thrust capabilities made it one of the greatest achievements in space exploration history."
        )
    ]

    return rockets
}
