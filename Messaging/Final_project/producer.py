import requests
import sseclient
import pika
import json

# Connect to RabbitMQ 
connection = pika.BlockingConnection(pika.ConnectionParameters(
    host='localhost',
    port=5672,
    virtual_host='vh-wiki',
    credentials=pika.PlainCredentials('wiki', 'wiki')
))
channel = connection.channel()

# Declare exchange
channel.exchange_declare(exchange='wikimedia', exchange_type='direct', durable=True)

# Wikimedia stream URL
url = 'https://stream.wikimedia.org/v2/stream/recentchange'

# Fetch the stream
response = requests.get(url, stream=True)

client = sseclient.SSEClient(response.raw)

# Process events
for event in client.events():
    if event.event == 'message':
        try:
            data = json.loads(event.data)
            event_type = data.get('type', '')
            print(f"Event Type: {event_type}")

            if event_type in ['edit', 'log']:
                channel.basic_publish(
                    exchange='wikimedia',
                    routing_key=event_type,
                    body=json.dumps(data),
                    properties=pika.BasicProperties(
                        delivery_mode=2  # make message persistent
                    )
                )
                print(f"Published event to '{event_type}' queue")

        except Exception as e:
            print(f"Error processing event: {e}")

connection.close()