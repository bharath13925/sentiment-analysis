# 1️⃣ Base Image
FROM python:3.10-slim

# 2️⃣ Set working directory
WORKDIR /app

# 3️⃣ Install system dependencies (recommended for transformers)
RUN apt-get update && apt-get install -y \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# 4️⃣ Copy requirements first
COPY requirements.txt .

# 5️⃣ Upgrade pip
RUN pip install --upgrade pip

# 6️⃣ Install CPU-only torch (smaller + stable)
RUN pip install --no-cache-dir torch --index-url https://download.pytorch.org/whl/cpu

# 7️⃣ Install remaining dependencies
RUN pip install --no-cache-dir --default-timeout=1000 -r requirements.txt

# 8️⃣ Copy project files
COPY . .

# 9️⃣ Expose port
EXPOSE 8000

# 🔟 Run FastAPI
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
# run the commands as 1. docker build -t sentiment-api .
# 2. docker run -p 5000:8000 sentiment-api