# BasicABAP — Reports & Examples

A small collection of beginner ABAP examples and a simple ALV report used for learning ABAP procedural and OO concepts.

## Files

- `helloWelt.abap` — z_hello_world  
	Purpose: Minimal "Hello, World!" demo report to show basic `REPORT` structure.  
	How to run: Execute report `z_hello_world` in SE38/SE80.

- `CLASS player.abap` — `player` class example  
	Purpose: Simple ABAP Objects example demonstrating a constructor, instance method `write_player_details`, class method `display_list_of_players`, and `CLASS-DATA` table storing instances.  
	Usage: Instantiate with `NEW player( name = 'X' country = 'Y' club = 'Z' )`, then call `player=>display_list_of_players( )`.

## Notes & Suggestions
- Keep small demo files (like `helloWelt.abap`) as teaching references; add short inline comments if you plan to share them with others.

## Changes & History
- README created/updated to document the `BasicABAP` folder (2026-07-06).

----
If you want, I can also:
- consolidate documentation in the repository root `README.md`.

