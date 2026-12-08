# Study Flashcards

A small English-language study app for a Prompt Engineering and Generative AI course. Upload a lecture PDF, optionally specify a topic, then review five questions one at a time. Reveal each answer to see its source page and a supporting quote.

## First-time setup on Windows

You need an internet connection for the initial downloads. After setup, the app generates cards on your computer. It uses no paid API and requires no Ollama account or API key.

### 1. Download the project

Open the public [GitHub repository](https://github.com/yagizakardere/study-flashcards). You can download the project without signing in.

Click **Code → Download ZIP**. Extract the ZIP and open the folder that contains `app.py`, `requirements.txt`, and `generative-ai-spotlight.pdf`. In File Explorer, click the address bar, type `powershell`, and press Enter. This opens PowerShell in the project folder.

### 2. Install Python and Ollama

Install [Python 3.12 for Windows](https://www.python.org/downloads/windows/) with the Python launcher, and install [Ollama for Windows](https://ollama.com/download/windows). If PowerShell was open during installation, close it and reopen it from the project folder.

Open **Ollama** from the Windows Start menu. If it asks you to sign up, choose **No thanks, I'll use Ollama locally**. Keep Ollama running in the background. In PowerShell, run this command once and wait for it to finish.

```powershell
ollama pull qwen2.5:3b
```

### 3. Install the Python packages

Run these two commands in the project folder, one at a time. The first creates a local Python environment. The second installs the packages the app needs.

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

### 4. Start the app

In the same PowerShell window, run the following command.

```powershell
.\.venv\Scripts\python.exe -m streamlit run app.py
```

Keep PowerShell open while you use the app. If the browser does not open automatically, visit [http://127.0.0.1:8501](http://127.0.0.1:8501).

## Try a deck

The sample is a scanned copy of the U.S. Government Accountability Office’s two-page [Science & Tech Spotlight: Generative AI](https://www.gao.gov/products/gao-23-106782) (June 2023). It covers how generative AI works, its applications, and its risks. The first run uses local OCR to read both pages.

1. In **Lecture PDF**, choose `generative-ai-spotlight.pdf` from the project folder.
2. Leave the optional focus field blank for the first try and click **Generate flashcards**.
3. Read the question and click **Show answer** to see the answer and its PDF source. Use **Next card** to continue.

Press **Ctrl+C** in PowerShell to stop the app. The next time you use it, open Ollama, open PowerShell in the project folder, and repeat only the command in step 4.

If `py` is unavailable, check that the Python launcher was installed. If `ollama` is unavailable, reopen PowerShell after installing Ollama. If the app cannot connect to the model, open Ollama and check that `ollama list` includes `qwen2.5:3b`.

### Use your own PDF

Choose a lecture PDF with at least five study points. The upload size limit is 15 MB. Every page is processed, with local RapidOCR text recognition for pages without alphabetic text. Scans can take longer and may contain recognition errors. For long documents, the app ranks excerpts across ten consecutive sections using topic overlap and document word frequencies before passing a selection to the model. Source numbers refer to physical pages in the uploaded PDF, starting at one.

## Prompt design and evaluation

`flashcards.py` numbers source excerpts and keeps their original PDF page numbers. It sends the excerpts and optional topic focus to Ollama. The tutor prompt asks for one concept per card, a short English answer and the ID of the supporting excerpt. The app checks the deck size, distinct questions and source IDs, then retrieves each quote and page number from the PDF. Review the meaning of each answer against its source as well.

For the course comparison, use the same pages and model with a baseline instruction such as “Create five English flashcards from these notes” and with the tutor prompt. Keep the output schema and generation settings fixed. Save both raw responses before validation so that rejected decks are included in the comparison. Count coverage against five key points selected in advance, check answer accuracy and cite a concrete example of any unsupported claim.
