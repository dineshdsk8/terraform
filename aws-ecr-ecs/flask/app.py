from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return {"message":"Flask Backend Running"}

@app.route("/api")
def api():
    return {"message":"Flask Backend Running"}

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)