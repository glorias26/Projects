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

# Create edit table if it does not exist
cursor.execute('''
CREATE TABLE IF NOT EXISTS edit (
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

# Connect to RabbitMQ 
connection = pika.BlockingConnection(pika.ConnectionParameters(
    host='localhost',
    port=5672,
    virtual_host='vh-wiki',
    credentials=pika.PlainCredentials('wiki', 'wiki')
))
channel = connection.channel()


channel.queue_declare(queue='edit', durable=True)
channel.queue_bind(exchange='wikimedia', queue='edit', routing_key='edit')
channel.queue_declare(queue='edit', durable=True, auto_delete=False)
channel.exchange_declare(exchange='wikimedia', exchange_type='direct', durable=True)



def callback(ch, method, properties, body):
    data = json.loads(body)
    print(f"Received edit event: {data}")

    cursor.execute('''
        INSERT INTO edit (event_id, title, user_name, is_bot, comment, timestamp, wiki)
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


channel.basic_qos(prefetch_count=1)
channel.basic_consume(queue='edit', on_message_callback=callback)

print("Waiting for edit messages. To exit press CTRL+C")
channel.start_consuming()