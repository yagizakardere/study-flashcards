import streamlit as st

from flashcards import extract_pages, generate_cards


def clear_deck():
    st.session_state.pop("cards", None)
    turn_to(0)


def turn_to(index):
    st.session_state.index = index
    st.session_state.revealed = False


st.set_page_config(page_title="Study Flashcards", page_icon="📇")
st.title("Study Flashcards")
st.write("Upload your lecture notes to create 5 flashcards.")

pdf = st.file_uploader("Lecture PDF", type=["pdf"], on_change=clear_deck,
                       help="Upload lecture notes or a scanned PDF. Text recognition runs locally.")
focus = st.text_area("What would you like to focus on? (optional)", max_chars=400,
                     placeholder="Focus on the differences between zero-shot and few-shot prompting.",
                     on_change=clear_deck)
if st.button("Generate flashcards", type="primary", disabled=pdf is None):
    try:
        with st.spinner("Reading your notes and generating cards locally…"):
            pages = extract_pages(pdf.getvalue())
            st.session_state.cards = generate_cards(pages, focus.strip())
            turn_to(0)
    except ValueError as exc:
        st.error(str(exc))

if cards := st.session_state.get("cards"):
    index = st.session_state.index
    card = cards[index]
    with st.container(border=True):
        st.caption(f"Card {index + 1} of {len(cards)}")
        st.text(card["question"])
        if st.session_state.revealed or st.button("Show answer"):
            st.session_state.revealed = True
            st.divider()
            st.text(card["answer"])
            st.caption(f"Source page {card['page']}")
            st.text(card["quote"])
    previous, following = st.columns(2)
    previous.button("Previous card", disabled=index == 0, on_click=turn_to, args=(index - 1,))
    following.button("Next card", disabled=index == len(cards) - 1, on_click=turn_to, args=(index + 1,))
