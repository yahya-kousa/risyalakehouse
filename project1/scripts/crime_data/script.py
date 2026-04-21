import pandas as pd
from sodapy import Socrata
import time

def export_with_sodapy():
    app_token = "cvqjITc8SxrbyLDAToZx3Y7ps"
    client = Socrata("data.cityofnewyork.us", app_token, timeout=60)
    dataset_id = "qgea-i56i"
    output_csv_file = "nypd_complaints_historic.csv"
    limit = 5000
    offset = 0
    is_first_chunk = True

    print("Starting the data export using sodapy")

    while True:
        try:
            print(f"Fetching records from {offset} to {offset + limit - 1}")
            results = client.get(dataset_id, limit=limit, offset=offset)
            if not results:
                print("done")
                break
            df_chunk = pd.DataFrame.from_records(results)
            if is_first_chunk:
                df_chunk.to_csv(output_csv_file, mode='w', index=False, header=True)
                is_first_chunk = False
            else:
                df_chunk.to_csv(output_csv_file, mode='a', index=False, header=False)
            offset += limit
            time.sleep(1)
        except Exception as e:
            print(f" error occurred: {e}")
            print("Retrying in 30 seconds")
            time.sleep(30)
            continue

    print(f"data has been successfully exported to {output_csv_file}")

if __name__ == "__main__":
    export_with_sodapy()
