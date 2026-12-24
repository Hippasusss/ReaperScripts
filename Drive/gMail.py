import base64
import html
import os
import re
import webbrowser
from email.mime.text import MIMEText
from urllib.parse import quote

from googleapiclient.discovery import build

EMAIL = os.environ.get("GMAIL_SENDER", "danny@postelectricstudio.com")
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
TEMPLATE_FILE = os.path.join(BASE_DIR, "email.html")


def buildService(credentials):
    return build("gmail", "v1", credentials=credentials, cache_discovery=False)


def createMessage(name, link, to=""):
    with open(TEMPLATE_FILE, "r", encoding="utf-8") as template_file:
        template = template_file.read()

    replacements = {
        "NAME": html.escape(name),
        "LINK": html.escape(link, quote=True),
    }
    # Single-pass replacement prevents a client name containing "LINK" from being replaced again.
    messageString = re.sub(r"NAME|LINK", lambda match: replacements[match.group(0)], template)

    message = MIMEText(messageString, "html", "utf-8")
    if to and to.strip():
        message["to"] = to.strip()
    message["from"] = EMAIL
    message["subject"] = "File Link"
    rawMessage = base64.urlsafe_b64encode(message.as_bytes()).decode("utf-8")
    return {"raw": rawMessage}


def createDraftEmail(service, name, link, to=""):
    message = {"message": createMessage(name, link, to=to)}
    draft = service.users().drafts().create(userId="me", body=message).execute()
    print("Draft id: {}".format(draft.get("id")))
    webbrowser.open("https://mail.google.com/mail/?authuser={}#drafts".format(quote(EMAIL)))
    return draft
