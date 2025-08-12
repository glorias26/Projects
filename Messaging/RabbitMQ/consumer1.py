import pika

exchange_name = 'fanout_exchange'
queue_name = 'weather_queue1'

credentials = pika.PlainCredentials('gloria', 'gloria@123')
connection = pika.BlockingConnection(pika.ConnectionParameters(
    'localhost',
    virtual_host='/prod',
    credentials=credentials
))
channel = connection.channel()

channel.exchange_declare(exchange=exchange_name, exchange_type='fanout')
channel.queue_declare(queue=queue_name)
channel.queue_bind(exchange=exchange_name, queue=queue_name)

def callback(ch, method, properties, body):
    print(f"[Consumer 1] Received: {body.decode()}")

channel.basic_consume(queue=queue_name, on_message_callback=callback, auto_ack=True)
print('[Consumer 1] Waiting for messages...')
channel.start_consuming()