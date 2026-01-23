# to specify runtime environment(s) (e.g., python)
FROM python:3.11-slim

# to specify the custom name as working area within the container (e.g., /app)
WORKDIR /app

# to copy from local to image (e.g., requirements.txt from current folder to image)
COPY requirements.txt .

# to run a command the first time the image is built (e.g., it installs dependencies from requirements.txt)
RUN pip install --no-cache-dir -r requirements.txt

# to copy from local to image (e.g., all remaining python files from current folder to image)
COPY . .

# to declare the port the image should use (e.g., 8000)
EXPOSE 8000

# to run a command ANY time the container is started (e.g., to start the server)
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]