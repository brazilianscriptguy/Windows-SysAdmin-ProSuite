from flask import Blueprint, request, jsonify
from middleware.ldap_auth_middleware import authenticate_user, valid_credentials, DirectoryUnavailable

auth_bp = Blueprint("auth", __name__)

@auth_bp.post("/login")
def login():
    data = request.get_json(silent=True)
    if not isinstance(data, dict) or not valid_credentials(data.get("username"), data.get("password")):
        return jsonify(error="Invalid or missing credentials"), 400
    try:
        profile = authenticate_user(data["username"], data["password"])
    except DirectoryUnavailable:
        return jsonify(error="Directory unavailable"), 503
    if profile is None:
        return jsonify(error="Authentication failed"), 401
    return jsonify(message="Authentication successful", user=profile)
