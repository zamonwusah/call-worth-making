import joblib
import pandas as pd
import streamlit as st

st.title("Is this call worth making?")
st.caption("Demo trained on Portuguese bank data. Not for decisions about real people.")
up = st.file_uploader("Lead list (CSV)", type="csv")
if up:
    df = pd.read_csv(up, sep=None, engine="python")
    model = joblib.load("outputs/model.joblib")
    if "pdays" in df:
        df["contacted_before"] = (df.pdays != 999).astype(int)
    need = list(model.feature_names_in_)
    missing = [c for c in need if c not in df]
    if missing:
        st.error(f"Missing columns: {', '.join(missing)}")
    else:
        df["score"] = model.predict_proba(df[need])[:, 1]
        st.write("Call from the top down.")
        st.dataframe(df.sort_values("score", ascending=False))