# Study Flashcards

A small English-language study app for a Prompt Engineering and Generative AI course. Upload a lecture PDF, optionally specify a topic, then review five questions one at a time. Reveal each answer to see its source page and a supporting quote.

## First-time setup on Windows

You need an internet connection for the initial downloads. After setup, the app generates cards on your computer. It uses no paid API and requires no Ollama account or API key.

### 1. Download the project

Open the public [GitHub repository](https://github.com/yagizakardere/study-flashcards). You can download the project without signing in.

Click **Code → Download ZIP**. Extract the entire ZIP, then open the folder containing `Start Study Flashcards.bat` and `sample.pdf`.

### 2. Install Python and Ollama

If you already have Ollama, skip to the Python instructions below. Otherwise, open **PowerShell** from the Windows Start menu, paste this command, and press **Enter**.

```powershell
winget install --id Ollama.Ollama --exact --source winget
```

Wait for the installation to finish. If Windows says it cannot find `winget`, use the [Ollama for Windows installer](https://ollama.com/download/windows). If Ollama asks you to sign up, choose **No thanks, I'll use Ollama locally**.

**Python 3.12** — On Windows with WinGet, the launcher in step 3 offers to install Python if needed. Press **Y** to accept. If WinGet is unavailable, install Python 3.12 with the Python launcher before continuing. [Python for Windows](https://www.python.org/downloads/windows/)

### 3. Double-click the launcher

Double-click **Start Study Flashcards.bat**. On the first run, the launcher creates the Python environment, installs the packages, and downloads the local model if needed. Wait for the browser to open. If it stays closed, open the URL shown in the launcher window.

Keep the launcher window open while using the app. Wait for a URL to appear in that window. The number at the end is the port and can change between launches. If the window says “Press any key to CLOSE”, read the error above it, complete the missing setup step, and run the launcher again.

## Try a deck

You can try the app with the included [sample.pdf](sample.pdf), a two-page scan about how generative AI works, its applications, and its risks. The app uses local OCR to read both pages. [Source document from the U.S. Government Accountability Office](https://www.gao.gov/products/gao-23-106782)

1. In **Lecture PDF**, choose `sample.pdf` from the project folder.
2. Leave the optional focus field blank for the first try and click **Generate flashcards**.
3. Read the question and click **Show answer** to see the answer and its PDF source. Use **Next card** to continue.

Close the launcher window to stop the app. The next time you use it, double-click the same file. If the launcher reports that Ollama could not start, open Ollama from the Windows Start menu and try again.

### Use your own PDF

Choose a lecture PDF with at least five study points. The upload size limit is 15 MB. Every page is processed, with local RapidOCR text recognition for pages without alphabetic text. Scans can take longer and may contain recognition errors. For long documents, the app ranks excerpts across ten consecutive sections using topic overlap and document word frequencies before passing a selection to the model. Source numbers refer to physical pages in the uploaded PDF, starting at one.

## Prompt design and evaluation

`flashcards.py` numbers source excerpts and keeps their original PDF page numbers. It sends the excerpts and optional topic focus to Ollama. The tutor prompt asks for one concept per card, a short English answer and the ID of the supporting excerpt. The app checks the deck size, distinct questions and source IDs, then retrieves each quote and page number from the PDF. Review the meaning of each answer against its source as well.

For the course comparison, use the same pages and model with a baseline instruction such as “Create five English flashcards from these notes” and with the tutor prompt. Keep the output schema and generation settings fixed. Save both raw responses before validation so that rejected decks are included in the comparison. Count coverage against five key points selected in advance, check answer accuracy and cite a concrete example of any unsupported claim.
