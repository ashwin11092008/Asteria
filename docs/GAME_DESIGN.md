# Asteria — Game Design

## High concept

A stylized 3D open-world action-adventure about a young survivor who builds a community-led movement to restore independence to a fictional island nation.

**Working title:** Asteria — The Broken Frontier  
**Protagonist:** Aren  
**Age at game start:** 19  
**Primary companion:** Morrow, a dark-chestnut horse  
**Player-created organization:** The Frontier Union  
**Antagonist organization:** Laser  
**World:** Asteria, a fictional island nation

## Narrative premise

Aren was eleven when the Laser organization invaded his hometown during the period of civil conflict. He lost his parents during that event and grew up believing that the remaining authorities would eventually restore order.

After the civil war, central government control had weakened across much of Asteria. Local offices and police services were unable to protect many settlements, while Laser expanded its influence.

At nineteen, Aren decides that waiting for outside help is no longer enough. He begins forming the Frontier Union: a network of people who want to protect their communities, restore local services and regain control of their future.

Aren's goal begins with anger and grief, but the story challenges him to decide what kind of leader he will become. The player's choices should shape whether the Frontier Union becomes a trusted community movement or repeats the mistakes of the groups it opposes.

A later story mystery may reveal that the invasion and Aren's family history are connected to a larger political event. This should be developed carefully rather than explained immediately.

## Core pillars

1. **Exploration:** Travel through ten distinct regions with meaningful landmarks, paths and settlements.
2. **Community:** Help residents, restore services and build trust.
3. **Companionship:** Morrow is a persistent horse companion with care, trust and travel systems.
4. **Faction development:** Recruit allies and establish the Frontier Union through story choices.
5. **Living settlements:** NPCs follow routines and respond to persistent world changes.
6. **Action-adventure:** Missions include traversal, stealth-like avoidance, puzzles, rescue, investigation and stylized fictional confrontations.

## Main character — Aren

Aren is nineteen at the beginning of the game. He is determined, observant and resourceful, but his grief can make him impatient. His character arc is about moving from revenge toward responsibility without losing his sense of justice.

The player should be able to influence his leadership style through decisions, dialogue and community outcomes.

## Horse companion — Morrow

Morrow is a dark-chestnut horse with a charcoal mane, a small white forehead marking and one white lower-leg marking. The saddle is worn brown leather, paired with a dark-green travel blanket and practical saddle bags.

Planned systems:
- Follow, wait and call behaviours.
- Idle grazing and resting animations.
- Walk, trot, canter and gallop locomotion.
- Stamina and recovery.
- Trust that grows through calm interactions and care.
- Limited inventory for travel supplies.
- Safe mount and dismount interactions.

Morrow should feel like a companion, not a disposable vehicle.

## Laser organization

Laser is a fictional criminal organization that grew in influence after public institutions weakened. Six territorial leaders control six settlements. They have distinct personalities and different relationships with the central leader.

Laser's story role is to show how fear, dependency and promises of stability can replace accountable public institutions. Avoid presenting all residents in controlled areas as supporters of Laser; many are ordinary people trying to survive.

## Frontier Union

The Frontier Union is formed by Aren and recruited residents. Its purpose is to help settlements recover essential services and make their own decisions.

Planned systems:
- Recruitable named companions and community specialists.
- Settlement trust and recovery status.
- Shared resources for rebuilding.
- A small central hub that grows as the story progresses.
- Character relationships and personal questlines.
- Non-lethal and cooperative mission solutions where appropriate.

## NPC simulation architecture

Every NPC should have authored data:
- Identity and occupation.
- Personality traits.
- Daily schedule.
- Needs and priorities.
- Relationships.
- A small persistent memory of important player/world events.
- Current activity and current location.

Use deterministic game AI for moment-to-moment behaviour:
- Schedule manager selects the current activity.
- Utility or priority scoring selects a response when needs conflict.
- State machines handle movement, work, conversation, rest and reactions.
- NavigationAgent3D handles pathfinding.
- Event memories and relationship values influence dialogue options.

Do not run a separate large language model for every NPC. That would be expensive and unnecessary for ordinary routines. An optional dialogue model may later support a small number of important interactions, with authored lore and safe response limits.

## World response

Each region should track a small set of values:
- Community trust.
- Access to essential services.
- Local stability.
- Frontier Union support.
- Laser influence.

These values should affect available services, NPC schedules, dialogue and visible settlement details. Avoid changing every NPC independently when a single region-level event can produce the same result.

## Visual direction

- Stylized low-poly 3D with readable silhouettes.
- Distinct colour palettes and architecture for each biome.
- Strong landmarks visible from a distance.
- Compact settlements with meaningful interiors before adding large empty spaces.
- Compatibility renderer and scalable environment settings for modest PCs.

## First playable milestone

Build a small Brambleford countryside slice:
1. Procedural terrain and surrounding water.
2. Third-person player movement and camera.
3. A simple village layout with a few buildings.
4. Morrow as a basic rideable companion.
5. Three NPCs with different schedules.
6. One short community quest.

Only after the slice is playable and tested should the world expand toward all ten regions.

## Scope and production rules

- Build and test in small milestones.
- Prefer free and openly licensed assets; record attribution and license details.
- Keep source code and data in version control.
- Do not copy Free Fire's map, art, characters, UI or assets. Use only broad inspiration such as varied biomes and recognizable landmarks.
- Keep all gangs, locations, leaders and events fictional.
