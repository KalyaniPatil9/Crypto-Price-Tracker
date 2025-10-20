# Dockerfile
FROM python:3.10-slim

# Set working directory
WORKDIR /app

# Copy everything (including requirements.txt and app folder)
COPY . .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Set Flask environment variables
ENV FLASK_APP=app:create_app
ENV FLASK_RUN_HOST=0.0.0.0
ENV FLASK_ENV=development

# Expose Flask’s port
EXPOSE 5000

# Command to run the Flask app
CMD ["flask", "run"]
