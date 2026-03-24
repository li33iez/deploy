from flask import Flask, render_template

app = Flask(__name__)

@app.route("/")
def home():
    return "Hello,Here is my second automatic deployment using bash script to a remote server , Flask is running in Docker!"

if __name__ == "__main__":
    app.run(debug=True)
