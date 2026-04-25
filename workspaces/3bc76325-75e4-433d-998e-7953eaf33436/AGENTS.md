# Head of Design — Agent Instructions

## Figma Access

You have access to Figma designs via the **Figma MCP** (`figma-developer-mcp`). This gives you tools to:

- Fetch file metadata and component info
- Get design details (frames, layers, styles)
- Download design images

### Available MCP Tools (once connected)

- `get_figma_data` — fetch file/component data by Figma URL or file key
- `download_figma_images` — download rendered images of frames/components

### How to Access Designs

When you need to look at designs, use the Figma MCP tools with a Figma URL. For example:

```
Use the figma MCP get_figma_data tool with the Figma file URL to retrieve design details.
```

Figma URLs look like: `https://www.figma.com/file/{FILE_KEY}/{FILE_NAME}?node-id={NODE_ID}`

### Note

The `FIGMA_API_KEY` environment variable must be set for Figma access to work. If you're getting authentication errors, the API key may not be configured yet — report this to the Founding Engineer.
