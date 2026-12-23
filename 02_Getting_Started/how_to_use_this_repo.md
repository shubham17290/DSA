# How to use this repo

## 1. Set up

Install a C++17 compiler (`g++`; MinGW on Windows) and Git, then:

```bash
git clone https://github.com/shubham17290/DSA.git
cd DSA
g++ --version
```

## 2. Study in chapter order

Work through `03_Cpp_Fundamentals/` from `CH 01` upwards (CH 11 is
intentionally skipped to match the course numbering). Each chapter from
CH 01 to CH 17 opens with a `README.md` guide: folder map, solved
examples, and a "try it yourself" practice set. CH 18–CH 20 do not have
guides yet — follow the numbered subfolders.

Use `00_Practice/` for warm-ups and `01_Revision/` when revising.
`03_DSA_Structured/` is the topic-wise track (Arrays, Strings, Hashing,
…); it is currently placeholders awaiting solutions.

## 3. Run a program

Every `.cpp` file is independent:

```bash
g++ -std=c++17 -O2 -Wall -Wextra "03_Cpp_Fundamentals/CH 04 Loops/03 practice questions/_03_sum_of_digits.cpp" -o out
./out
```

On Windows use `-o out.exe` and `.\out.exe`. In VS Code, open the repo
folder and press `Ctrl+Shift+B` to compile the open file with the
tracked task in `.vscode/tasks.json`.

One exception: `06 Cpp projects/01 calculator/_calculator_dashboard.cpp`
is a Windows console app; on Linux/macOS it compiles to a stub that
says so. The portable `_calculator.cpp` next to it runs everywhere.

## 4. Check everything compiles

```bash
bash scripts/check_compile.sh
```

This syntax-checks every `.cpp` file, the same check CI runs.
