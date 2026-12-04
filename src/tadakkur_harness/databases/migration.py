import sqlite3
DATABASE_FOLDER_PATH = "data"

class Migration:
    def __init__(self, database_folder_path: str = DATABASE_FOLDER_PATH):
        self.connection = None     
        self.database_folder_path = database_folder_path
        
    def create_conversation(self, conversation_id: str) -> dict:
        try:
            database_path = f"{self.database_folder_path}/{conversation_id}.sqlite"
            connection = sqlite3.connect(database_path)
            print("Database created or opened successfully.")

        except sqlite3.Error as error:
            print("Database error:", error)

        finally:
            try:
                if connection is not None:
                    connection.close()
                    print("Database connection closed.")
            except UnboundLocalError:
                print("No connection to close.")

    def connect_conversation(self, conversation_id: str) -> dict:
        try:
            database_path = f"{self.database_folder_path}/{conversation_id}.db"
            connection = sqlite3.connect(
                f"file:{database_path}?mode=rw",
                uri=True
            )
            print("Database created or opened successfully.")

        except sqlite3.Error as error:
            print("Database error:", error)

        finally:
            try:
                if connection is not None:
                    connection.close()
                    print("Database connection closed.")
            except UnboundLocalError:
                print("No connection to close.")

def test():
    test_migration = Migration()
    test_migration.connect_conversation(conversation_id="test_2")

if __name__ == '__main__':
    test()