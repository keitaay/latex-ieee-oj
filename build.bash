#!/bin/bash

# Allow optional entry of main file name; default to "main.tex"
NAME_IN=${1:-main.tex}
NAME_OUT="./results/${NAME_IN%.tex}.pdf"

# Define local function for deleting auxiliary files
function delete_auxiliary_files() {
    # Define names of expected auxiliary files
    local name="$1"
    local files=(
        "${name%.tex}.aux"
        "${name%.tex}.bbl"
        "${name%.tex}.blg"
        "${name%.tex}.out"
        "${name%.tex}.toc"
    )

    # Loop through each file; delete files that exist
    for file in "${files[@]}"; do
        if [ -f "$file" ]; then
            rm "$file"
        fi
    done
}

# Delete existing PDF and auxiliary files
if [ -f "$NAME_OUT" ]; then
    rm "$NAME_OUT"
fi
delete_auxiliary_files "$NAME_IN"


# Wait for a brief moment to ensure that file system changes are registered
sleep 0.1

# Compile LaTeX document with "shell-escape" for SVG support
pdflatex --shell-escape "$NAME_IN"

# Run BibTeX for bibliography
bibtex "${NAME_IN%.tex}"

# If "main.blg" indicates any sort of error, terminate this script
if grep -q "I couldn't open file" "${NAME_IN%.tex}.blg" || grep -q "Warning--I didn't find a database entry" "${NAME_IN%.tex}.blg"; then
    printf "\n\nBibTeX error detected. Exiting.\n\n"
    exit 1
fi

# Run "pdflatex" two more times. The first run creates the necessary
# auxiliary files, and the second run resolves any cross-references.
# This is a common practice in LaTeX to ensure that all references are
# correctly resolved and that the document is fully compiled.
pdflatex --shell-escape "$NAME_IN"
pdflatex --shell-escape "$NAME_IN"

# If the resulting ".log" does not indicate any errors,
# then we can safely remove build artifacts.
if ! grep -q "LaTeX Error:" "${NAME_IN%.tex}.log"; then
    delete_auxiliary_files "$NAME_IN"
    mv "${NAME_IN%.tex}.pdf" "$NAME_OUT"
else
    printf "\n\nLaTeX compilation error detected in final pass. All build artifacts are retained for debugging.\n\n"
fi
