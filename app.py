
import streamlit as st
import pandas as pd
from recommendation import recommend_movies

movies=pd.read_csv('data/movies.csv')

st.title('Movie Recommendation System')
movie=st.selectbox('Select Movie',movies['title'])
if st.button('Recommend'):
    st.write(recommend_movies(movie))
