import sqlite3
import pandas as pd

def run_sql_script(cursor, script_file):
    with open(script_file, 'r') as f:
        sql_script = f.read()
    cursor.executescript(sql_script)

def execute_queries(cursor, queries_file):
    with open(queries_file, 'r') as f:
        queries_content = f.read()

    # Split queries by semicolon, but handle comments
    # A simple split might be enough if the format is consistent
    queries = queries_content.split(';')

    for i, query in enumerate(queries):
        if query.strip():
            print(f"--- Query Execution ---")
            print(f"SQL:\n{query.strip()}\n")
            try:
                df = pd.read_sql_query(query, conn)
                print("Result:")
                print(df)
                print("\n" + "="*50 + "\n")
            except Exception as e:
                # If it's just a comment or empty line
                pass

# Create an in-memory database
conn = sqlite3.connect(':memory:')
cursor = conn.cursor()

print("Creating tables...")
run_sql_script(cursor, 'final_project/code/create_tables.sql')

print("Inserting data...")
run_sql_script(cursor, 'final_project/code/insert_data.sql')

print("Running queries...")
execute_queries(cursor, 'final_project/code/queries.sql')

conn.close()
