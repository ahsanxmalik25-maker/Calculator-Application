# Calculator Application — COAL Project

A basic calculator project prepared for a Computer Organization and Assembly Language (COAL) course. It includes an 8086 Assembly implementation for EMU8086 and a separate browser-based graphical interface. The source files in this package are reconstructed implementations based on the supplied project poster and pseudocode, not extracted original source files.

## Overview
The calculator demonstrates addition, subtraction, multiplication, and division. It also includes clear/reset, result display, invalid-choice handling, and division-by-zero protection.

## Features
- Addition, subtraction, multiplication, and division
- Division-by-zero handling
- Clear / Reset
- Result display
- Menu-based Assembly interaction
- Browser GUI with input validation

## Technologies
- 8086 Assembly Language (EMU8086)
- HTML, CSS, JavaScript
- Replit for running the browser GUI

## Project structure
```text
Calculator-Application/
├── src/calculator.asm
├── docs/algorithm.md
├── docs/flowchart.md
├── screenshots/
├── index.html
├── style.css
├── script.js
├── README.md
└── .gitignore
```

## Run the Assembly program in EMU8086
1. Open EMU8086.
2. Open `src/calculator.asm`.
3. Compile/emulate the program.
4. Run it in the emulator and follow the menu.

The Assembly version uses signed 16-bit integer inputs and supports results in the range -32768 to 32767. It is an educational console program.

## Run the GUI on Replit
1. Sign in at https://replit.com/.
2. Create an **HTML, CSS, JS** or static website project.
3. Upload/copy `index.html`, `style.css`, and `script.js` into the project root.
4. Ensure `index.html` is at the root level.
5. Click **Run** and use the Replit preview.
6. Test all four operations, division by zero, and Clear / Reset.

**Important:** Replit runs the browser GUI only. The EMU8086 Assembly program is assembled and run separately in EMU8086. The GUI is not connected to the Assembly source in this project.

## Sample GUI tests
| First | Operation | Second | Expected |
|---:|---|---:|---:|
| 25 | Addition | 17 | 42 |
| 25 | Subtraction | 7 | 18 |
| 6 | Multiplication | 7 | 42 |
| 10 | Division | 2 | 5 |
| 10 | Division | 0 | Cannot divide by zero |

## Documentation
- [Algorithm](docs/algorithm.md)
- [Flowchart](docs/flowchart.md)

## Screenshots
Add screenshots of the running Replit GUI and EMU8086 output to the `screenshots/` folder when available.

## Contributors
- Ahsan Mehmood
- Kashaf Sohail

## Future improvements
- Integrate the GUI with an Assembly emulator/service.
- Add more operations such as modulus and percentage.
- Improve input-range validation and automated testing.

## Academic note
This is an educational COAL project, not a production calculator.
