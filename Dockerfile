# Start with a Python base image
FROM python:3.9-slim

# Set the working directory inside the container
WORKDIR /app

# Copy the requirements file and install Flask
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy our app script into the container
COPY app.py .

# Open port 5000 (Flask's default) to the outside world
EXPOSE 5000

# Run the application
CMD ["python", "app.py"]
