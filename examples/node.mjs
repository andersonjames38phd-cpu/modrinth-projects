// Modrinth Scraper - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// Exact projects
const run = await client.actor('Turboextract/modrinth-projects').call({
    "projectSlugs": [
        "sodium",
        "iris",
        "fabric-api"
    ]
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.title, item.downloads, item.loaders);
}
