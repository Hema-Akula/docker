# Use an official Python runtime as a parent image
FROM python:3.9-slim-buster

# Set the working directory in the container
WORKDIR /app

# Copy the requirements file into the container at /app
COPY requirements.txt .

# Install any needed packages specified in requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code into the container at /app
COPY . .

# Expose the port your application listens on (if it's a web app)
EXPOSE 5000

# Define environment variables (optional)
ENV FLASK_APP=app.py

# Run the application when the container launches
CMD ["python", "app.py"]
