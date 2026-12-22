---
name: feedback-tarkov-quest-vision
description: for Tarkov quest cell mapping, do the vision analysis in-chat with the Read tool on wiki map images; never call an external API
metadata:
  type: feedback
---

When mapping quest objective locations to grid cells on a Tarkov map, do the vision analysis directly:
1. Fetch wiki map image URLs using the MediaWiki API (same logic as scrape-quest-cells.py).
2. Download the images to a local path (e.g. Downloads/).
3. Use the Read tool to view each image and identify the objective marker position visually.
4. Convert the percentage position to a grid cell with the formula in scrape-quest-cells.py.

**Why:** scrape-quest-cells.py was written to call the Anthropic API, and there is no API key or credit for it ([[project-no-api-credits]]). The Read tool approach is simpler and works inside the chat.

**How to apply:** whenever quest cell mapping is needed, skip the script's external API call and do the image analysis with the Read tool. Keep the script as reference for the MediaWiki fetch logic.
