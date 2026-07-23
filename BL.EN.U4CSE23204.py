from nltk.tokenize import sent_tokenize, word_tokenize
import nltk
from nltk.stem import PorterStemmer,LancasterStemmer, SnowballStemmer
TEXT = "I am craving for pizza right now."
print(sent_tokenize(TEXT))
print("\n\n")
print(word_tokenize(TEXT))
tokens=word_tokenize(TEXT)
stemmer = PorterStemmer()
lancaster=LancasterStemmer()
snowball=SnowballStemmer("english")

stemmed_tokens=[stemmer.stem(token) for token in tokens]
lancaster_stems=[lancaster.stem(token) for token in tokens]
snowball_tokens=[snowball.stem(token) for token in tokens]


print(stemmed_tokens)
print(lancaster_stems)
print(snowball_tokens)
