# VARIABLES
local ASH_ROOT=$0:a:h

# EXPORTS
export ASH_PYTHON_EXEC=$ASH_ROOT/lib/venv/bin/python
if [[ ! -x $ASH_PYTHON_EXEC ]] {
    export ASH_PYTHON_EXEC=python3
}
export ASH_TOOL_DIR=$ASH_ROOT/tools

# INITIALIZE
mkdir -p $ASH_TOOL_DIR

# SOURCE
for entry in $ASH_TOOL_DIR/*; do
    if [[ -f "$entry/init.sh" ]] {
        source "$entry/init.sh"
    }
done
