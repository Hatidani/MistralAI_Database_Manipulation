import requests
import json

url = "http://127.0.0.1:11434/api/chat"

payload = {
    "model": "mistral",
    "messages": [{"role": "user", "content": "Hello, how are you?"}]
}

response = requests.post(url, json=payload, stream=True)

if response.status_code == 200:
    print("Response:")
    for line in response.iter_lines(decode_unicode=True):
        if line:
            try:
                data = json.loads(line)
                if "message" in data and "content" in data["message"]:
                    print(data["message"]["content"], end='')
            except json.JSONDecodeError:
                print("Failed to decode JSON:", line)
    print()  # Print a newline after the response
else:
    print(f"Request failed with status code: {response.status_code}")
    print("Response content:", response.text)