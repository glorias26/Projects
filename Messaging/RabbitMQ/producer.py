import pika

exchange_name = 'fanout_exchange'

credentials = pika.PlainCredentials('gloria', 'gloria@123')
connection = pika.BlockingConnection(pika.ConnectionParameters(
    'localhost',
    virtual_host='/prod',
    credentials=credentials
))
channel = connection.channel()

channel.exchange_declare(exchange=exchange_name, exchange_type='fanout')

message = 'Hello from producer'
channel.basic_publish(exchange=exchange_name, routing_key='', body=message)

print(f"Sent message: {message}")
connection.close()