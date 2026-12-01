# Study Flashcards

A small English-language study app for a Prompt Engineering and Generative AI course. Upload a lecture PDF, optionally specify a topic, then review five questions one at a time. Reveal each answer to see its source page and a supporting quote.

## Run locally on Windows

Install Python 3.12 and [Ollama for Windows](https://ollama.com/download/windows). Start Ollama and download the model once:

```powershell
ollama pull qwen2.5:3b
```

From the project directory, set up the Python environment once:

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

Launch the app and open the local address printed in the terminal:

```powershell
.\.venv\Scripts\python.exe -m streamlit run app.py
```

Keep Ollama running during generation. Once the packages and model are installed, generation runs locally without an API key. Stop Streamlit with Ctrl+C.

## Try a deck

Choose a lecture PDF with at least five study points. The upload size limit is 15 MB. Every page is processed, with local RapidOCR text recognition for pages without alphabetic text. Scans can take longer and may contain recognition errors. For long documents, the app ranks excerpts across ten consecutive sections using topic overlap and document word frequencies before passing a selection to the model. Source numbers refer to physical pages in the uploaded PDF, starting at one.

## Prompt design and evaluation

`flashcards.py` numbers source excerpts and keeps their original PDF page numbers. It sends the excerpts and optional topic focus to Ollama. The tutor prompt asks for one concept per card, a short English answer and the ID of the supporting excerpt. The app checks the deck size, distinct questions and source IDs, then retrieves each quote and page number from the PDF. Review the meaning of each answer against its source as well.

For the course comparison, use the same pages and model with a baseline instruction such as “Create five English flashcards from these notes” and with the tutor prompt. Keep the output schema and generation settings fixed. Save both raw responses before validation so that rejected decks are included in the comparison. Count coverage against five key points selected in advance, check answer accuracy and cite a concrete example of any unsupported claim.
