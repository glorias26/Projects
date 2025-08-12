import pika

connection = pika.BlockingConnection(pika.ConnectionParameters(
    host='localhost',
    port=5672,
    virtual_host='vh-wiki',
    credentials=pika.PlainCredentials('wiki', 'wiki')
))
channel = connection.channel()
channel.exchange_declare(exchange='wikimedia', exchange_type='direct', durable=True)
print("Exchange created!")
# Keep connection open briefly
input("Press Enter to close connection...")
connection.close()