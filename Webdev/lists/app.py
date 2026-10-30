from flask import Flask
import templating

app = Flask(__name__)

@app.route('/')
def hello():
    return templating.render_template('index.html')

if __name__ == '__main__':
    app.run()
