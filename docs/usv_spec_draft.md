# Unicode Separated Values (USV) Format Specification

## Overview
Unicode Separated Values (USV) is a data format that uses Unicode characters to mark parts. USV builds on ASCII separated values (ASV), and provides pragmatic ways to edit data in text editors by using visual symbols and layouts.

## USV Characters
The format uses specific Unicode separator characters:

### Separators:
- File Separator (FS): U+001C (␜) or U+241C
- Group Separator (GS): U+001D (␝) or U+241D
- Record Separator (RS): U+001E (␞) or U+241E
- Unit Separator (US): U+001F (␟) or U+241F

### Modifiers:
- Escape (ESC): U+001B (␛) or U+241B
- End of Transmission (EOT): U+0004 (␄) or U+2404

### Spacers:
- Carriage Return (CR): U+000D
- Line Feed (LF): U+000A

## Format Definition
- Units are separated by Unit Separator (U+001F)
- Records are sequences of units separated by Record Separator (U+001E) 
- Groups are sequences of records separated by Group Separator (U+001D)
- Files are sequences of groups separated by File Separator (U+001C)

## Basic Rules
1. A unit comprises content characters and runs until a Unit Separator (US)
2. A record comprises units and runs until a Record Separator (RS)
3. A group comprises records and runs until a Group Separator (GS)
4. A file comprises groups and runs until a File Separator (FS)
5. Escape (ESC) makes the next character content
6. End of Transmission (EOT) tells a reader to stop reading
7. Spacer characters (CR/LF) can be used for formatting

## Examples
### Simple units:
```
hello␟world␟
```

### Records with units:
```
hello␟world␟␞goodnight␟moon␟␞
```

### Complex structure (2 units by 2 records by 2 groups by 2 files):
```
a␟b␟␞c␟d␟␞␝e␟f␟␞g␟h␟␞␝␜i␟j␟␞k␟l␟␞␝m␟n␟␞o␟p␟␞␝␜
```

## Reference
This specification is based on the official IETF RFC draft: draft-unicode-separated-values-01.txt
- Official repository: https://github.com/SixArm/usv
- IETF tracking: https://datatracker.ietf.org/doc/draft-unicode-separated-values/01/