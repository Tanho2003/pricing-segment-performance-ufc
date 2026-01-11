import os
from dotenv import load_dotenv

load_dotenv()
db_string = os.environ["DATABASE_URL"]
