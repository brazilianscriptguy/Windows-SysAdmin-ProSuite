import logging

def log_authentication_attempt(status):
    logging.getLogger(__name__).info("Directory authentication outcome: %s", status)
