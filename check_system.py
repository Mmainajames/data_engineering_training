import sys
import importlib.metadata as md 

print("Python", sys.version.split()[0])
for pkg in ["pandas","polars","pyarrow","psycopg","duckdb","pyspark","dbt-core","dbt-duckdb","confluent-kafka","pytest"]:
    print(f"{pkg:16} {md.version(pkg)}")