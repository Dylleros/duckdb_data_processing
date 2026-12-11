import duckdb
from constants import DB_PATH

username = input("Användarnamn: ")  # "bob_the_builder" "alice"
password = input("Lösenord: ")  # "construction90" "supersecret1"

# ';DROP TABLE users;--
# ' OR '1'='1' --

with duckdb.connect(DB_PATH) as conn:
    # results = conn.sql("FROM users;").df()
    # print(results)

    results = conn.sql(
        """--sql
        SELECT * FROM users 
        WHERE username = ? AND password = ?
    """,
        params=(username, password),
    )

    print(results)

    if results:
        print("You have logged in")
        print("Eat all the ice creams you want!")
    else:
        print("FAILED log in")