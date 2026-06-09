
import pandas as pd
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import cosine_similarity

movies=pd.read_csv('data/movies.csv')

def recommend_movies(title):
    tfidf=TfidfVectorizer()
    matrix=tfidf.fit_transform(movies['genre'])
    sim=cosine_similarity(matrix,matrix)

    idx=movies[movies['title']==title].index[0]
    scores=list(enumerate(sim[idx]))
    scores=sorted(scores,key=lambda x:x[1],reverse=True)[1:6]

    return movies.iloc[[i[0] for i in scores]][['title','genre']]
