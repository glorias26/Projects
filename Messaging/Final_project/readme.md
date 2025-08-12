**Wikimedia Data Pipeline Project**
_____________________________________________
This project implements a simple data pipeline using messaging concepts.The pipeline processes real-time events from the Wikimedia Recent Changes API and routes them through a RabbitMQ message broker to dedicated consumers, which store the data in a PostgreSQL database.

**Architecture Summary**
_____________________________________________

![alt text](image.png)

**Set-up**
_____________________________________________

- At least Python3 
- Docker composure
- Install requirements.txt
- Create virtual enviroment
- Run docker compose file
- Run producer script to fetch data from WikiMedia API
- Run consumer script for processing log events
- Run consumer script for processing edit events

**RabbitMQ**

________________________________________________

- Deployed via Docker Compose
- Management UI: http://localhost:15672 
- Default credentials: admin/admin
- Virtual host used: vh-wiki
- Dedicated user: wiki / wiki - Permissions only on vh-wiki

<details>
<summary> Management User </summary>

- Dedicated user

 ![alt text](image-1.png)
 </details>

<details>
<summary> Troubleshooting UI </summary>

- Issue: Wikimedia Exchange Not Visible in RabbitMQ Management UI

Despite the wikimedia exchange being successfully created and actively processing messages (confirmed via API with 24,549+ messages processed), it does not appear in the RabbitMQ Management UI's Exchanges tab. The vh-wiki virtual host and wiki user have proper permissions, and API calls confirm the exchange exists and is operational with a current publishing rate of 22 messages/second. This appears to be a UI display/refresh issue rather than a functional problem, as the underlying messaging system is working correctly. 

-  Check exchange stats

curl -u wiki:wiki http://localhost:15672/api/exchanges/vh-wiki/wikimedia

![alt text](image-3.png)

-  Check queue stats

curl -u wiki:wiki http://localhost:15672/api/queues/vh-wiki/edit
curl -u wiki:wiki http://localhost:15672/api/queues/vh-wiki/log

![alt text](image-4.png)
![alt text](image-5.png)

-  Created a test.py file and the exchange did not apper in RabbitMQ Man. UI

![alt text](image-6.png)

</details>
<br> 



**PostgreSQL + pgAdmin**

_______________________________________________

PostgreSQL:

- PostgreSQL running in Docker Compose
- Exposed on host port: 5433
- DB name: wikimedia
- User: myuser / mypassword

pgAdmin:

- http://localhost:5050
- Login: admin@example.com / admin
- Used to verify stored data in edit and log tables.
- DB name: wikimedia
- hostname: postgres
- port: 5432
- Credentials: myuser / mypassword

<details>
<summary> Database tables </summary>

- Log table

![alt text](image-2.png)

- Edit table



</details>
<br> 

**Note**
______________________________________

-I had to change the PostgreSQL default port to 5433 because a local PostgreSQL instance was already using port 5432.
```yaml
ports:
  - "5433:5432"