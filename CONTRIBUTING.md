# Contributing to DSA (C++)

Thanks for helping improve this learning archive. Contributions of all
sizes are welcome: a fixed bug, a clearer comment, a new practice
problem, or a whole topic folder.

## Setup

You need `g++` with C++17 support (MinGW on Windows) and Git.

```bash
git clone https://github.com/shubham17290/DSA.git
cd DSA
g++ --version
```

Browse the code online at https://shubham17290.github.io/DSA/ or open any
chapter folder and start from its `README.md` guide (guides exist for
`00_Practice` and CH 01–CH 17; CH 18–CH 20 guides are a welcome
contribution).

## Conventions

- One concept per file; each `.cpp` file is self-contained with its own
  `int main()` and compiles on its own.
- File names use numbered prefixes (`_01_`, `_02_`, …) to keep lessons in
  teaching order, inside the existing chapter/subfolder structure.
- Beginner readability first: `#include <iostream>` and
  `using namespace std;` are the house style here.
- Comment *why*, not *what*. Add time/space complexity notes when you
  know them.
- No build artifacts: `.exe`, `a.out` and object files are git-ignored
  and must not be committed.

## Adding a problem or solution

1. Pick the right chapter folder under `03_Cpp_Fundamentals/`, or a topic
   under `03_DSA_Structured/` (see good first contributions below).
2. Add your file with the next `_NN_` prefix in that subfolder.
3. Make sure it compiles and runs (see the compile check below) and
   handles the obvious edge cases.
4. If the chapter has a `README.md` guide, add your file to its index.

## Compile check (required)

Every `.cpp` file in this repo must syntax-compile with C++17. CI runs
this on every push and pull request; run it locally before opening a PR:

```bash
bash scripts/check_compile.sh
```

It checks all files in parallel and lists any that fail. There are no
exclusions: even the Windows-only calculator dashboard compiles to a
portable stub on other platforms.

## Good first contributions

- Add solutions under `03_DSA_Structured/` — its 12 topic folders
  (Arrays, Strings, Hashing, Two Pointers/Sliding Window, Recursion/
  Backtracking, Linked List, Stack/Queue, Trees/BST, Heap, Graphs,
  Dynamic Programming, Bit Manipulation) currently contain only
  placeholders. Put problem statements in `code/` and solutions in
  `solutions/`, following the conventions above.
- Write the missing chapter guides for CH 18 (OOPS Part 01),
  CH 19 (OOPS Part 02) and CH 20 (Recursion), modelled on the existing
  chapter `README.md` files.
- Add complexity notes or edge-case handling to existing solutions.
- Fill in the LeetCode tracker template with problems you have solved,
  or add a pattern to the pattern cheatsheet with a worked example.
- Fix typos in comments and guides.

## Pull request checklist

- [ ] New/changed `.cpp` files compile: `bash scripts/check_compile.sh` passes
- [ ] One topic per PR; no unrelated reformatting
- [ ] Chapter guide index updated if you added a file to a guided chapter
- [ ] No build artifacts, binaries or personal files committed
- [ ] PR description explains what changed and why

By contributing, you agree that your contributions are licensed under
the repository's [MIT License](LICENSE).
