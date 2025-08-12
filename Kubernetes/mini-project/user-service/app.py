from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/user")
def user_profile():
    return jsonify({
        "name": "Tony Stark",
        "email": "ts@env.com",
        "team": "Dev"
    })

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)