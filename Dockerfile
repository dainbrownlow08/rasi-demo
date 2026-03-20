FROM python:3.11-slim

WORKDIR /project

RUN pip install --no-cache-dir \
    jupyter \
    pandas \
    numpy \
    scikit-learn \
    matplotlib \
    seaborn \
    nltk

# Download NLTK data
RUN python -c "import nltk; nltk.download('punkt'); nltk.download('stopwords')"

EXPOSE 8888

CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--NotebookApp.token=''"]
