from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return "Project8: Build and run docker app locally."

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
