# nand2tetris

My solutions to the exercises of the nand2tetris course (building a computer from logic gates up to an operating system). I did the course twice, so there are two versions of each exercise.

| Folder | What is in it |
| --- | --- |
| `projects/` | My later solutions, with the tests of the course. Start here. |
| `first-version/` | My first solutions, from 2017 and 2018. |
| `tools/` | The simulators and the compiler of the course. |

## The exercises

| Number | Subject |
| --- | --- |
| 01 | Logic gates |
| 02 | Adders and the arithmetic unit |
| 03 | Registers and memory |
| 04 | Programs in assembly |
| 05 | The processor and the computer |
| 06 | Assembler |
| 07 | Virtual machine translator, part 1 |
| 08 | Virtual machine translator, part 2 |
| 09 | A game in the Jack language |
| 10 | Jack compiler, part 1: reading the code |
| 11 | Jack compiler, part 2: writing the code |
| 12 | The operating system |

In `projects/`, the finished translator of 07 and 08 is in `vm_translator/`, and the finished compiler of 10 and 11 is in `jack_compiler/`.

## About first-version

- There is one folder for each exercise, 01 to 12. `hdlgen/` holds two small scripts that wrote repeated lines of code for me.
- `other-version/` inside an exercise holds a different state of the same files.
- No file is kept twice. A file that is the same as one in `projects/`, or in another exercise, is only there. For example, 08 also needs files of 07, and 11 needs the start script of 10.
- I handed in each exercise as a tar file. The tar files are unpacked here.
