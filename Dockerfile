FROM python:3.11-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install uv for faster package management
RUN pip install --no-cache-dir uv

# Copy project files
COPY pyproject.toml ./
COPY graphiti_mcp_server.py ./

# Install dependencies
RUN uv pip install --system -r pyproject.toml || \
    pip install --no-cache-dir mcp neo4j openai python-dotenv

# Expose port for SSE transport
EXPOSE 8000

# Run the server
CMD ["python", "graphiti_mcp_server.py", "--transport", "sse", "--host", "0.0.0.0", "--port", "8000"]

