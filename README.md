# LaTeX Template for IEEE Publications

This is a LaTeX template for writing papers for the IEEE. It is based off of the IEEE's official templates, with some folder reorganizations and quality-of-life improvements to make the document's structure more modular.

The main text of the document is defined in `main.tex`. The document's dependencies are spread out between a `source` folder for text and figures, `ieee` for template-related materials provided by the IEEE, `references.bib` for the bibliography, and `.vscode` for settings to edit this in Microsoft Visual Studio Code.

The IEEE LaTeX templates are originally designed by Michael Shell, who suggests [this document](https://tug.ctan.org/info/lshort/english/lshort.pdf) as a more general introduction to LaTeX.

## ✨ Features

- Easily organize your text, figures, and templates with a modular project structure.

- Support various IEEE outlets by using different class files.

- Start writing quickly using settings for Visual Studio Code with the LaTeX Workshop extension.

- Easily build your document and convert it to other formats using Pandoc.

Note that this template is designed to be a simple, bare-bones way to get started with writing IEEE publications in LaTeX. More complex features are available in other packages such as the [Enhanced IEEE](https://github.com/latextemplates/ieee-enhanced) template.

## 📝 Contents

- `.vscode/` - Recommended settings for Visual Studio Code, including the LaTeX Workshop extension.

- `ieee/` - Folder containing the IEEE class files and templates for various IEEE outlets.

- `source/` - Folder containing the main text of the document, figures, and other resources.

- `results/` - Folder for storing generated results, such as PDFs, figures and tables.

- `references.bib` - Bibliography file for managing references.

- `main.tex` - Main LaTeX document file that defines the structure of your document.

- `build.bash` - Bash script for quickly building the LaTeX document and generating a PDF.

- `convert.bash` - Bash script for converting the LaTeX document to other formats using Pandoc.

> ### 💡 Tip
> 
> The recommended settings for VSCode includes document build recipes that call `build.bash` and `convert.bash`. Use them to quickly build your document or convert it to other formats like HTML or Markdown!

## 🚀 Usage

To use this template, you will need to have a LaTeX distribution like [TeX Live](https://www.tug.org/texlive/) or [MiKTeX](https://miktex.org/) installed on your computer.

You can use any LaTeX editor. However, this template is designed to work particularly well with:

- [Visual Studio Code](https://code.visualstudio.com/), a multi-language, multi-platform code editor that supports LaTeX editing and building.
  
- LaTeX Workshop, a VSCode extension available in [the VSCode Marketplace](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop) and [OpenVSX](https://open-vsx.org/extension/James-Yu/latex-workshop).

- [Pandoc](https://pandoc.org/), a universal document converter that can convert LaTeX documents to various formats like HTML, Markdown, and more.

### Set Up a Document

To set up your environment, follow these steps:

1. Install a LaTeX distribution on your computer. For example, you can use [TeX Live](https://www.tug.org/texlive/) or [MiKTeX](https://miktex.org/).

2. Clone this repository to your local machine using `git clone`, or download it as a ZIP file and extract it.

3. Open the folder in your LaTeX editor of choice, or in Visual Studio Code with the LaTeX Workshop extension installed.

### Add New Content

To add new content (such as sections, figures, tables, equations, or appendices), create new `.tex` files in the `source` folder. Then, include them in your main document using the `\input{}` command in `main.tex` or other included files.

For example:

- To add a new section, create `source/methods.tex` and add `\section{Methods}` at the top. Then, in `main.tex`, add `\input{source/methods.tex}` where you want it to appear.

- For figures, place image files in `source/figures/` and use the `figure` environment in your `.tex` files. Example:
  ```latex
  \begin{figure}[ht]
    \centering
    \includegraphics[width=0.8\linewidth]{source/figures/example.png}
    \caption{Example figure.}
    \label{fig:example}
  \end{figure}
  ```

- For tables and equations, use the standard LaTeX `table` and `equation` environments in your `.tex` files.

- To add an appendix, create `source/appendix.tex` and uncomment the corresponding line in `main.tex`.

This modular approach keeps your document organized and makes it easy to collaborate or rearrange content.

### Update and Maintain IEEE Templates

To keep your IEEE templates up to date:

- Periodically check the [IEEE's LaTeX Template Selector](https://template-selector.ieee.org/) for updates to class files or template materials.

- If updates are available, download the new files and replace the corresponding files in your `ieee` folder or outlet-specific subfolders.

- Review the release notes or documentation for any changes in usage or required packages.

- Test your document after updating to ensure compatibility and correct formatting.

### Configure the Template for a Specific Outlet

This template is designed to be flexible for various IEEE outlets. You can choose the appropriate class file and rendering mode based on your intended publication. The class files are located in the `ieee` folder, and you can select the one that matches your needs. Alternatively, you can use [`ieee/IEEEtran.cls`](./ieee/IEEEtran.cls) for a generic IEEE publication.

To find the right class file, you can use the [IEEE's LaTeX Template Selector](https://template-selector.ieee.org/) to download dependencies for your specific outlet. To do this, you should follow these steps:

1. Download the LaTeX template for your intended publication from the IEEE's template selector.

2. Create a subfolder within the `ieee` folder for your specific outlet (e.g. `tmi`).

3. Extract the downloaded template files into this subfolder.

4. Update the `\documentclass` command in [the document's frontmatter declaration](./source/_frontmatter.tex) to point to your specific class file.

   **Example:** If your class file is in `ieee/tmi/IEEEtran.cls`, update your frontmatter to:
   
   ```{latex}
   \documentclass[conference]{ieee/tmi/IEEEtran}
   ```

5. Update any paths in your outlet-specific LaTeX template to point to the correct parent folder.

### Generate a PDF of a Document

To generate a PDF of the document, you can use your LaTeX editor's build command. In Visual Studio Code with the LaTeX Workshop extension, you can use the `Build LaTeX project` command (usually bound to `Ctrl+Alt+B` or `Cmd+Alt+B` on macOS).

If you have the document compiler `pdflatex` installed, you can also build the document from the command line by calling the script [`build.bash`](./build.bash) in the root folder of the repository. This script will compile the LaTeX document and generate a PDF file in the `results` folder.

### Convert a Document using Pandoc

To convert the LaTeX document to other formats like HTML or Markdown, you can use the script [`convert.bash`](./convert.bash). This script uses Pandoc to convert the document and will generate the output files in the `results` folder.

## 🚨 Common Mistakes

Here are some common mistakes that can occur when using this template, along with their solutions:

### Incorrect Class File Path

Remember that you will need to adjust the path to the class file based on where you placed it in the `ieee` folder!

For example, `\documentclass[...]{IEEEtran}` presumes that the class file `IEEEtran.cls` is located in the same folder as the main document `main.tex`.

If you placed it in a subfolder like `ieee/tmi`, you would use `\documentclass[...]{ieee/tmi/IEEEtran}`. ***Note that the file extension `.cls` is not included in the command!***

### Missing Bibliography File

Make sure that the bibliography file `references.bib` is in the same folder as your main document `main.tex`.

If you prefer to store your bibliography elsewhere, you must update the path in `main.tex` to point to the correct location of your `references.bib` file.

## 📜 License

This template, as well as the general LaTeX for IEEE publications from the IEEE, are released under [the LaTeX Project Public License (LPPL) version 1.3](./LICENSE). Materials from the IEEE may be freely used, distributed, and modified according to . IEEE template-related files are offered as-is without any warranty either expressed or implied; without even the implied warranty of merchantability or fitness for a particular purpose. Users assume all risk.

In no event shall the IEEE or any contributor to this code be liable for any damages or losses, including, but not limited to, incidental, consequential, or any other damages, resulting from the use or misuse of any information contained here.

All comments are the opinions of their respective authors and are not necessarily endorsed by the IEEE.
