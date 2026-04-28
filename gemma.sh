#!/bin/bash 


invoke_url='https://integrate.api.nvidia.com/v1/chat/completions'

# Read the API key from the .env file
API_KEY=$(grep '^API_KEY=' .env | cut -d= -f2)

payload=$(cat <<'JSON'
{
  "model": "google/gemma-4-31b-it",
  "messages": [{"role":"user","content":"<video src=\"data:video/mp4;asset_id,38e8eb09-6c78-42a6-a555-8f0631938991\" />Describe what you see in this video."}],
  "max_tokens": 16384,
  "temperature": 1.00,
  "top_p": 0.95,
  "stream": true,
  "chat_template_kwargs": {"enable_thinking":true},
  "api_key": "${API_KEY}"
}
JSON
)

curl https://integrate.api.nvidia.com/v1/chat/completions \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  -H "$accept_header" \
  -d @payload.json