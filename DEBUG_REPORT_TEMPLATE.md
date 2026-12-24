# Week 3 — Flutter UI Debug Report

**Student ID:** 116710905031-6  
**Repository URL:** https://github.com/Nattawadee21/mobile-application-development_116710905031-6  
**AI assistance used?** Yes. Used an AI assistant to spot visual, spacing, contrast, and overflow issues and to review targeted edits across Challenges 1–4 while preserving the original `StatelessWidget` structure. Every change was verified manually by saving in VS Code, running Hot Restart on Chrome, and comparing Before/After screenshots.

> Save this file as `DEBUG_REPORT.md` in your public repository.

## Challenge 1 — Profile
**Visible problem(s):** Pale yellow background, right-aligned `Column`, tight `4` px outer padding, small red avatar, inverted name/ID font hierarchy, unstyled orange `About Me` label separated from its body text, and low-contrast pink/yellow button.  
**Widget/property changed:** `Scaffold.backgroundColor`, `AppBar.centerTitle` / `foregroundColor`, `Padding.padding`, `Column.crossAxisAlignment`, `CircleAvatar` (`radius`, `backgroundColor`, icon `size`), `TextStyle` sizes/colors, and a rounded `Container` wrapping both `About Me` and its description; updated `ElevatedButton` colors.  
**Reason the fix works:** Consistent indigo/neutral styling, balanced padding, and grouping related profile text improve readability and visual hierarchy without changing the widget architecture.  
**Before screenshot:** `screenshots/challenge1_before.png`  
**After screenshot:** `screenshots/challenge1_after.png`

## Challenge 2 — Courses
**Visible problem(s):** Right-aligned `Column`, `3` px padding, red/pink/lime text and button colors, ungrouped course items with uneven spacing, and a mismatched red `Icons.calculate` icon on `CS202`.  
**Widget/property changed:** `Padding.padding` (`20`), `Column.crossAxisAlignment` (`start`), wrapped each course in an `Expanded` + rounded `Container` (`borderRadius: 12`), unified icon colors to `Colors.indigo`, added `maxLines` and `TextOverflow.ellipsis`, and updated `ElevatedButton` styling.  
**Reason the fix works:** `Expanded` shares horizontal space evenly across all three cards while preventing text clipping, and matching containers/icons make the course list easier to scan.  
**Before screenshot:** `screenshots/challenge2_before.png`  
**After screenshot:** `screenshots/challenge2_after.png`

## Challenge 3 — Schedule
**Visible problem(s):** Right-aligned `Column`, `5` px padding, harsh yellow and pink schedule rows, mismatched clock icon colors (`red` vs `green`), purple Tuesday text, and long course titles overflowing horizontally.  
**Widget/property changed:** `Padding.padding` (`20`), `Column.crossAxisAlignment` (`start`), standardized both schedule rows into matching `Container` cards, unified `Icons.schedule` size/color, constrained the time column, and wrapped course titles in `Expanded` with `maxLines: 2` and `TextOverflow.ellipsis`.  
**Reason the fix works:** Constraining flexible text inside a `Row` with `Expanded` and ellipsis prevents overflow at narrow widths while keeping time slots and course titles aligned.  
**Before screenshot:** `screenshots/challenge3_before.png`  
**After screenshot:** `screenshots/challenge3_after.png`  
**Narrow-screen evidence:** `screenshots/challenge3_narrow.png`

## Challenge 4 — Dashboard
**Visible problem(s):** Light green background, uncentered AppBar title, `2` px padding, right-aligned `Column`, unboxed service items with a red `Icons.assignment` icon, clashing orange/purple notice banner, and mismatched yellow/red action buttons.  
**Widget/property changed:** `Scaffold.backgroundColor`, `AppBar.centerTitle`, `SingleChildScrollView` + `Padding(20)`, `Column.crossAxisAlignment` (`start`), `Expanded` service cards with `28` px indigo icons, a soft blue notice `Container`, and paired `ElevatedButton` + `OutlinedButton` styles.  
**Reason the fix works:** Grouping actions into cards with uniform icon sizing, calm surface colors, and clear button hierarchy keeps the dashboard scannable even when scrolled.  
**Before screenshot:** `screenshots/challenge4_before.png`  
**After screenshot:** `screenshots/challenge4_after.png`

## Reflection
1. Which error was hardest to recognize and why?  
   Horizontal overflow on long course titles in Challenge 3 was easiest to miss on a wide desktop window and only became obvious once checked against narrow mobile-width behavior.
2. What did you learn about Row, Column, and Container?  
   `Row` and `Column` need explicit alignment and `Expanded` constraints so children share space cleanly, while `Container` is best used for consistent padding, borders, and grouping related widgets rather than raw color blocks.
3. What would you improve if you had another 30 minutes?  
   I would add responsive spacing/breakpoints for very narrow viewports, verify actual `390 px` narrow-screen captures for every challenge, and polish semantic theme colors instead of repeating `indigo` shades.
