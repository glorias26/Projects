from flask import Flask
import requests

app = Flask(__name__)

@app.route("/")
def index():
    try:
        response = requests.get("http://user-service:5000/user")
        user_data = response.json()
        return f"""
            <!DOCTYPE html>
            <html lang="en">
                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>User Profile</title>
                    <style>
                        body {{
                            font-family: Arial, sans-serif;
                            background-color: #f0f2f5;
                            padding: 40px;
                        }}
                        .container {{
                            background-color: #ffffff;
                            padding: 20px 30px;
                            max-width: 400px;
                            margin: auto;
                            border-radius: 12px;
                            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                        }}
                        h1 {{
                            text-align: center;
                            color: #333;
                            margin-bottom: 24px;
                        }}
                        .info {{
                            font-size: 16px;
                            margin: 12px 0;
                            color: #555;
                        }}
                        .info span {{
                            font-weight: bold;
                            color: #000;
                        }}
                    </style>
                </head>
                <body>
                    <div class="container">
                        <h1>User Profile</h1>
                        <div class="info"><span>Name:</span> {user_data['name']}</div>
                        <div class="info"><span>Email:</span> {user_data['email']}</div>
                        <div class="info"><span>Team:</span> {user_data['team']}</div>
                    </div>
                </body>
            </html>
        """
    except Exception as e:
        return f"<p>Error contacting user service: {str(e)}</p>"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)