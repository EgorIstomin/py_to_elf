# python_elf_builder

Internal utility for converting Python scripts into standalone ELF executables for Linux environments.

## Overview

python_elf_builder is a lightweight build tool that packages Python scripts into single-file Linux binaries using PyInstaller.  
It is designed for corporate infrastructure where distributing standalone executables is more reliable than managing Python runtime dependencies across multiple servers.

The tool automates the full build pipeline and produces ready-to-run binaries.

## Workflow

![Workflow diagram](example.jpg)

Execution flow:

1. Accept a Python script as input  
2. Create an isolated virtual environment  
3. Install PyInstaller inside the environment  
4. Package the script into a single executable  
5. Output a standalone ELF binary  

## Use Cases

Typical scenarios:

- Distribution of internal CLI tools without Python installation
- Packaging automation scripts for restricted environments
- Delivering operational utilities as standalone binaries
- Simplifying deployment in controlled or air-gapped networks

## Requirements

- Linux environment
- Python 3.8+
- Network access to install PyInstaller during build

## Quick Start

Make the script executable:

chmod +x python_elf_builder.sh

Build a binary from a Python script:

./python_elf_builder.sh path/to/script.py

## Output

After successful execution:

dist/<script_name>

The file in the `dist/` directory is a standalone ELF executable.

Verify the binary type:

file dist/<script_name>

Run it:

./dist/<script_name>

## Repository Structure

- python_elf_builder.sh  
  Main build script

- example.jpg  
  Workflow diagram (embedded in README)

- dist/  
  Output directory for generated binaries

- build/  
  Temporary build artifacts

## Notes

- Build on a compatible Linux distribution with the target environment.
- The resulting binary includes an embedded Python runtime.
- Clean build directories if rebuilding frequently.

## Status

Developed as an internal packaging tool for a specific corporate project.  
The tool may be extended as deployment requirements evolve.

