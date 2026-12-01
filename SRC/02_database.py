# %%
import pandas as pd
import sqlite3

# %%
df = pd.read_csv("../DATA/PROCESSED/airline_satisfaction_clean.csv")
# %%
df.shape

# %%
conn = sqlite3.connect("../DATABASE/airline.db")

# %%
df.to_sql(
    name='passenger_satisfaction',
    con=conn,
    if_exists='fail',
    index=False
)

# %%
pd.read_sql_query("""
    SELECT COUNT(*) AS total_registros
    FROM passenger_satisfaction;
""", conn)

# %%
pd.read_sql_query("""
    SELECT
        COUNT(*) AS total_registros,
        COUNT(DISTINCT id) AS ids_unicos,
        COUNT(*) - COUNT(arrival_delay_in_minutes) AS valores_ausentes
    FROM passenger_satisfaction;
""", conn)
# %%
# %%
conn.execute("""
    CREATE UNIQUE INDEX IF NOT EXISTS idx_passenger_id
    ON passenger_satisfaction(id);
""")

conn.commit()

# %%
conn.close()