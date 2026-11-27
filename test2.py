import ollama

client = ollama.Client()

model = "mistral"
prompt = "What are the benefits of using AI in healthcare?"

response = client.generate(model=model, prompt=prompt)

print("Response:")
print(response.response)