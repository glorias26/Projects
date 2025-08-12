import pika
import json
import psycopg2

# Connect to PostgreSQL
conn = psycopg2.connect(
    dbname='wikimedia',
    user='myuser',
    password='mypassword',
    host='localhost',
    port='5433'
)
cursor = conn.cursor()

# Create log table if it does not exist
cursor.execute('''
CREATE TABLE IF NOT EXISTS log (
    id SERIAL PRIMARY KEY,
    event_id BIGINT,
    title TEXT,
    user_name TEXT,
    is_bot BOOLEAN,
    comment TEXT,
    timestamp BIGINT,
    wiki TEXT
)
''')
conn.commit()

# Connect to RabbitMQ using your dedicated user + vhost
connection = pika.BlockingConnection(pika.ConnectionParameters(
    host='localhost',
    port=5672,
    virtual_host='vh-wiki',
    credentials=pika.PlainCredentials('wiki', 'wiki')
))
channel = connection.channel()

# Declare queue and bind to exchange
channel.queue_declare(queue='log', durable=True)
channel.queue_bind(exchange='wikimedia', queue='log', routing_key='log')
channel.exchange_declare(exchange='wikimedia', exchange_type='direct', durable=True)



# Callback to process messages
def callback(ch, method, properties, body):
    data = json.loads(body)
    print(f"Received log event: {data}")

    cursor.execute('''
        INSERT INTO log (event_id, title, user_name, is_bot, comment, timestamp, wiki)
        VALUES (%s, %s, %s, %s, %s, %s, %s)
    ''', (
        data.get('id'),
        data.get('title'),
        data.get('user'),
        data.get('bot'),
        data.get('comment'),
        data.get('timestamp'),
        data.get('wiki')
    ))
    conn.commit()

    ch.basic_ack(delivery_tag=method.delivery_tag)

# Start consuming
channel.basic_qos(prefetch_count=1)
channel.basic_consume(queue='log', on_message_callback=callback)

print("Waiting for log messages. To exit press CTRL+C")
channel.start_consuming()
