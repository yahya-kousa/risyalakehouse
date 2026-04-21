import os
import pandas as pd
from sodapy import Socrata
import time

client = Socrata("data.cityofnewyork.us", "S3j80dbGDLHyrlZY3yg1zVtBk")

dataset_id = "7ym2-wayt"
chunk_size = 10000
offset = 0
all_results = []

print("starting fetch", dataset_id)
all_results = []
max_batches = 10000
batch_count = 0

while True:
    try:
        print(f"requesting rows offset={offset} limit={chunk_size}")
        batch = client.get(dataset_id, limit=chunk_size, offset=offset)
    except Exception as e:
        print("error getting batch:", e)
        break

    batch_list = list(batch) if not isinstance(batch, list) else batch
    if not batch_list:
        print("finishing")
        break

    all_results.extend(batch_list)
    offset += len(batch_list)
    batch_count += 1
    print(f"fetched {len(batch_list)} rows (total so far: {len(all_results)}); batches: {batch_count}")

    if batch_count >= max_batches:
        print(f"reached max batches={max_batches};")
        break

    time.sleep(0.1)

results_df = pd.DataFrame.from_records(all_results)

output_path = "traffic_volume_all.csv"
abs_output = os.path.abspath(output_path)
if results_df.empty:
    print("no rows fetched")
else:
    results_df.to_csv(output_path, index=False)
    print(f"Wrote {len(results_df)} rows to {abs_output}")
