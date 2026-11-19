# BasicABAP — Reports & Examples

A small collection of beginner ABAP examples and a simple ALV report used for learning ABAP procedural and OO concepts.

## Files

- `helloWelt.abap` — z_hello_world  
	Purpose: Minimal "Hello, World!" demo report to show basic `REPORT` structure.  
	How to run: Execute report `z_hello_world` in SE38/SE80.

- `CLASS player.abap` — `player` class example  
	Purpose: Simple ABAP Objects example demonstrating a constructor, instance method `write_player_details`, class method `display_list_of_players`, and `CLASS-DATA` table storing instances.  
	Usage: Instantiate with `NEW player( name = 'X' country = 'Y' club = 'Z' )`, then call `player=>display_list_of_players( )`.

- `Calculator.abap` — `ZCODE_CALCULATOR` *(in progress, built test-first)*  
	Purpose: Self-contained calculator report, built with TDD (red → green → refactor). Contains a local class `lcl_calculator`, a selection screen (`p_a`, `p_b`) and a local ABAP Unit test class `ltc_calculator` in the same file.  
	Status: `add` is done (3 tests, including the integer overflow case `cx_sy_arithmetic_overflow`). Next: `TRY … CATCH` in the front door, then `subtract` → `multiply` → `divide`.  
	How to run: Execute with F8 for the selection screen, or run the unit tests in ADT with Ctrl+Shift+F10.

## TDD loop used for `ZCODE_CALCULATOR`

Claude writes the code in VS Code; the tests are run by hand in the SAP sandbox, because Claude cannot run ABAP Unit.

```mermaid
flowchart LR
    subgraph C["Claude (VS Code)"]
        seam["Agree seam<br/>method + signature<br/>(once per operation)"]
        test["Write ONE failing test<br/>(new method: empty body)"]
        code["Minimal code<br/>only enough to pass"]
        fix["Fix test / signature<br/>e.g. RAISING clause"]
        refactor["Refactor<br/>optional, separate step"]
    end
    subgraph Y["You (SAP sandbox, ADT)"]
        run["Paste & activate (Ctrl+F3)<br/>Run ABAP Unit (Ctrl+Shift+F10)"]
        result{"Result?"}
    end
    seam --> test
    test -- paste code --> run
    run --> result
    result -- "Red (F = 1, expected message)" --> code
    code -. run again .-> run
    result -- "Error (E = 1) or wrong reason" --> fix
    fix -. run again .-> run
    result -- Green --> refactor
    refactor -- "repeat: next test" --> test
```

Rules: one test per cycle · expected values are literals (`exp = 5`) · test only public methods · refactoring never mixed into a cycle.

## Notes & Suggestions
- Keep small demo files (like `helloWelt.abap`) as teaching references; add short inline comments if you plan to share them with others.

## Changes & History
- README created/updated to document the `BasicABAP` folder (2026-07-06)
- Added `Calculator.abap` (`ZCODE_CALCULATOR`, TDD rebuild) and the TDD loop diagram (2026-11-19)