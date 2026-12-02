"""Modrinth Scraper - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Most downloaded Fabric modpacks
run = client.actor("Turboextract/modrinth-projects").call(run_input={
    "projectTypes": [
        "modpack"
    ],
    "loaders": [
        "fabric"
    ],
    "maxResults": 100
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("title"), item.get("downloads"), item.get("loaders"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
