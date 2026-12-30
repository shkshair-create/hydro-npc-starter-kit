# Hydro NPC Starter Kit

Godot 4.x • Compatibility renderer • no external assets or plugins.

## Setup
Download or clone this repository. In Godot Project Manager choose **Import** and select `project.godot`. Press F5 for the three-NPC demo. For the free one-NPC sample, open `Sample.tscn` and press F6.

## Reuse
Copy `PatrolNPC.tscn` and `patrol.gd` into the root of another Godot 4 project. Instance PatrolNPC in a 3D scene. Set `route` in the Inspector to local-space points relative to the NPC's initial transform. Put the first point at `(0,0,0)` to begin at its spawn. Set `speed`, `pause_seconds`, `display_name`, and `tint`. NPCs follow points cyclically; this is direct movement without collision avoidance, navmesh, or terrain following.

## Replace the placeholder
Create an inherited scene from PatrolNPC.tscn. Add an imported GLB scene under Visual, align its feet to local y=0 and its forward toward local -Z, then hide Visual/Body and Visual/Head. Use an AnimationPlayer or AnimationTree on the replacement model. The controller exposes `walking`; use that flag to switch between mapped walk and idle animations. No external character models are included; verify each replacement asset's redistribution terms before sharing it.

## Smoke check in Godot
F5: three labeled NPCs should loop separate routes and pause at corners. F6 on Sample: exactly one NPC should patrol. If either doesn't, check all six filenames and open Godot's Debugger for import or script errors. This build was not run in the Godot editor here.
