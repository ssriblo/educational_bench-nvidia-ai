#!/bin/bash 


invoke_url='https://integrate.api.nvidia.com/v1/chat/completions'

# Read the API key from the .env file
API_KEY=$(grep '^API_KEY=' .env | cut -d= -f2)

payload=$(cat <<'JSON'
{
  "model": "nvidia/nemotron-3-super-120b-a12b",
  "messages": [{"role":"user","content":"Which number is larger, 9.11 or 9.8?"}],
  "temperature": 1,
  "top_p": 0.95,
  "max_tokens": 8192,
  "reasoning_budget": 8192,
  "chat_template_kwargs": {"enable_thinking":true},
  "stream": true
}
JSON
)

curl -sS -N \
  --request POST \
  --url "$invoke_url" \
  --header "Authorization: Bearer $API_KEY" \
  --header "Accept: application/json" \
  --header "Content-Type: application/json" \
  --data "$payload"