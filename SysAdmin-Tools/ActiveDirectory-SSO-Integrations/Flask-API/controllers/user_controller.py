from flask import Blueprint, request, jsonify
from middleware.ldap_auth_middleware import authenticate_user, valid_credentials, DirectoryUnavailable

user_bp = Blueprint("user", __name__)

@user_bp.get("/<username>")
def get_user(username):
    auth = request.authorization
    if not auth or auth.type != "basic" or not valid_credentials(auth.username, auth.password):
        return jsonify(error="Authentication required"), 401, {"WWW-Authenticate": 'Basic realm="Active Directory", charset="UTF-8"'}
    try:
        profile = authenticate_user(auth.username, auth.password)
    except DirectoryUnavailable:
        return jsonify(error="Directory unavailable"), 503
    if profile is None:
        return jsonify(error="Authentication failed"), 401
    if username.casefold() not in {auth.username.casefold(), profile["upn"].casefold()}:
        return jsonify(error="Forbidden"), 403
    return jsonify(user=profile)
