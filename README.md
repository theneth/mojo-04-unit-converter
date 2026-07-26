# Project 4: Unit Converter

A Mojo command-line application that performs length and weight conversions using modular, reusable mathematical functions and category menus.

## Overview

Unit Converter is designed to demonstrate multi-level CLI menu architecture, input normalization, and value validation (such as non-negative physical values).

This project demonstrates experience in:
- Constructing nested, text-based menus and submenus
- Designing reusable mathematical helper routines
- Validating inputs against physical/domain restrictions (non-negative length and weight)
- Type conversion safety

## Key Features

- **Length Conversion:** Meters to Feet, Feet to Meters, Kilometers to Miles, and Miles to Kilometers.
- **Weight Conversion:** Kilograms to Pounds and Pounds to Kilograms.
- **Negative Input Rejection:** Rejects negative inputs for physical measurements.
- **Modular Functions:** Decouples conversion ratios and formulas into pure functions.

## Technology Stack

- **Backend:** Mojo (1.0 Beta)
- **Security:** Standard threshold and type validation

## Getting Started

### Prerequisites

- Mojo installed via `magic`

### Installation and Run

1. Run directly:
```bash
mojo level_1/04_unit_converter/main.mojo
```

2. Compile and run:
```bash
mojo build level_1/04_unit_converter/main.mojo
./main
```

## Usage

1. Choose category (e.g., `1` for Length).
2. Choose operation (e.g., `3` for Kilometers to Miles).
3. Input the value (e.g., `100`).
4. Output shows result (`Result: 62.1371 miles`).

## Security Considerations

- Rejects negative inputs which could otherwise lead to logic issues in systems utilizing converted outputs.
- Gracefully handles non-numeric exceptions during user inputs.

## Project Structure

```text
04_unit_converter/
├── main.mojo
└── README.md
```

## Project Status

Completed portfolio demonstration.

## Responsible Use

This project is intended for educational purposes.

## License

This project is licensed under the MIT License. See `LICENSE` for details.

## Author

**Ariyarathna B.D.T.S.P.**  
Security Software Engineer

- [LinkedIn](https://www.linkedin.com/in/ariyarathne/)
- [GitHub](https://github.com/theneth)
- Email: stheneth@gmail.com
