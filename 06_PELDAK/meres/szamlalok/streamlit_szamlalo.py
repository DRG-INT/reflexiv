import streamlit as st

st.title("Számláló")
if "darab" not in st.session_state:
    st.session_state.darab = 0
if st.button("Még"):
    st.session_state.darab += 1
st.html(f'<p id="ki">{st.session_state.darab}</p>')
