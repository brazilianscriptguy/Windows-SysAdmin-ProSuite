from flask import Flask
from controllers.auth_controller import auth_bp
from controllers.user_controller import user_bp

app = Flask(__name__)
app.config["MAX_CONTENT_LENGTH"] = 8192
app.register_blueprint(auth_bp, url_prefix="/api/auth")
app.register_blueprint(user_bp, url_prefix="/api/user")
app.register_blueprint(user_bp, url_prefix="/api/users", name="users")

@app.after_request
def no_cache(response):
    response.headers["Cache-Control"] = "no-store"
    return response

if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000, debug=False)
