# luapoemformats package

Creates macros to be used in the lua latex compilers

![Screenshot](screenshot.png)

## Install package

You will need to install **two files**: `luapoemformats.sty` and `luapoemformats.lua`.

You have two options:

### Option 1: Local installation in the same directory as your `.tex` file

Place **both files** (`luapoemformats.sty` and `luapoemformats.lua`) in the **same directory** as your main `.tex` file.

### Option 2: Install into the local TEXMF tree

1. Find your local TEXMF path by running:

    ```bash
    kpsewhich -var-value=TEXMFHOME
    ```
    
2. Suppose the command returns:

    ```bash
    /home/username/texmf
    ```

3. Then place the files in the following locations:

    ```bash
    /home/username/texmf/tex/latex/luapoemformats/luapoemformats.sty
    /home/username/texmf/scripts/luapoemformats/luapoemformats.lua
    ```

4. After placing the files, run:

    ```bash
    mktexlsr
    ```
    to update the TeX file database.
    
Note: If the .lua file is not found during compilation, you may manually specify its path in the .sty file using \directlua{dofile("...")} or \luadirect.


## Load the package

In the preamble of your `.tex` document, add:

```bash
\usepackage{luapoemformats}
```

Make sure to compile your document with LuaLaTeX, since the package uses Lua-specific features.
