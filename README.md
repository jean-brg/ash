# ASH - Auto SHell

ASH is a lightweight CLI to easily create and organize different tools and commands, without putting everything in a single file.

## How to install
### 1. Clone the repository
Clone the ASH repository into your home directory:
```zsh
git clone https://github.com/jean-brg/ash.git ~/ash
```

### 2. Link ASH to your terminal
Add the following line in your `.zshrc` file:
```zsh
source ~/ash/ash.sh
```
\* Your `.zshrc` file also lives in your home directory (`~`) by default. If it lives somewhere else, use a path from it to `~/ash/ash.sh` (or `"$HOME/ash/ash.sh"`).
\* ASH only supports ZSH for the time being. BASH support will be implemented later

### 3. Start Automating
Everything is set up to start automating. You can import new tools by placing them in the `~/ash/tools` directory.

## How to create a new shell tool
In its simplest form, a tool is simply a folder in the `~/ash/tools` directory with an `init.sh` file. That file is then `source`'d when a new terminal session starts, and all functions defined in it are now accessible.
```text
~/ash
├── ash.sh
├── lib
└── tools
    └── helloworld
        └── init.sh
```

Inside the `init.sh`, you can place:
```zsh
function helloworld() {
    echo "Hello world from ASH!"
}
```

### Tool Performance Notice
Since the `init.sh` file is read with `source`, the file is executed, so any logic placed outside of a function will be performed. To avoid slow start up times, place all logic inside dedicated functions:
```zsh
# init.sh
function ash_tool() {
    # Only runs when function is called
    echo "Hello ASH"
}

# Runs on start up
echo "Hello world"
```

## How to create a new Python tool
Python tools use the same tool folder convention under `~/ash/tools`, and delegate execution to `$ASH_PYTHON_EXEC` (which points to `~/ash/lib/venv/bin/python` when available, or falls back to `python3` if not).

### 1. Create a Virtual Environment
Create a virtual environment inside the `~/ash/lib` directory, using `python3 -m venv ~/ash/lib/venv`.   
Having a shared `venv` reduces duplicate dependencies to save on space.   
```text
~/ash
├── ash.sh
├── lib
│   └── venv
└── tools
```

### 2. Create your Python script
Create a Python file and add it to the tool's directory
```py
import sys

print("Hello world!")
print(f"With the following args: {sys.argv[1:]}")
```

The file structure will resemble the following:
```text
~/ash
├── ash.sh
├── lib
│   └── venv
└── tools
    └── python_tool
        ├── init.sh
        └── python_tool.py
```

### 3. Expose it as a shell function in `init.sh` using `$ASH_PYTHON_EXEC` and `$ASH_TOOL_DIR`:
```zsh
function python_tool() {
    "$ASH_PYTHON_EXEC" "$ASH_TOOL_DIR/python_tool/python_tool.py" "$@"
}
```

### 4. Reload your shell (`source ~/.zshrc`) and run `python_tool <args>`.

## Future works
- Make ASH compatible with BASH-shells
- A command to list all new tools added by ASH
- A warning if a function name from one tool overrides a function name in another tool
- A way for people to easily share and download their tools with others