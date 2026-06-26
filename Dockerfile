# Python Image
FROM python:3.12-slim 
# Go to the app directory
WORKDIR /app
# Copy the app.py file into the container
COPY app.py .
# Create a new user named 'appuser' and switch to that user
RUN useradd -m appuser
# Switch to the new user
USER appuser
# Run the application
CMD ["python", "app.py"]