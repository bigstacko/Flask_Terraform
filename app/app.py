from flask import Flask
app = Flask(__name__)

@app.route("/")
def home():
    return "Hey Stacko, Terraform is Provisioning and your Flask app is now rrunning!"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
