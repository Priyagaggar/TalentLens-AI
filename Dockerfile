FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Bake NLTK data into the image so startup doesn't depend on a download
RUN python -m nltk.downloader -d /usr/local/share/nltk_data stopwords wordnet punkt

COPY app ./app
COPY data ./data
COPY scripts ./scripts

EXPOSE 8000

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
