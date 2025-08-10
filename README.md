# Prompt Manager

A desktop application for managing AI prompts with Claude Desktop integration via MCP (Model Context Protocol).

## Features

- 📝 **Create, edit, and delete prompts** with rich metadata
- 🏷️ **Categorize and tag** prompts for easy organization
- ⭐ **Favorite prompts** for quick access
- 🔍 **Search functionality** across titles, content, and tags
- 📁 **Import/Export** prompts in JSON or Markdown format
- 🤖 **Claude Desktop integration** via MCP server
- 🎨 **Dark theme** optimized for desktop use
- 💾 **SQLite database** for local storage

## Installation & Setup

### Prerequisites

- Flutter SDK (3.0 or higher)
- Node.js (for MCP server)
- macOS, Windows, or Linux

### 1. Build the Flutter App

```bash
cd prompt_manager
flutter pub get
flutter run -d macos  # or windows/linux
```

To build a release version:

```bash
flutter build macos  # or windows/linux
```

### 2. Setup MCP Server

```bash
cd prompt_manager/mcp_server
npm install
```

### 3. Configure Claude Desktop

Add the MCP server to your Claude Desktop configuration:

**macOS**: `~/Library/Application Support/Claude/claude_desktop_config.json`
**Windows**: `%APPDATA%\Claude\claude_desktop_config.json`

Add this configuration:

```json
{
  "mcpServers": {
    "prompt-manager": {
      "command": "node",
      "args": [
        "/path/to/prompt_manager/mcp_server/index.js"
      ]
    }
  }
}
```

Replace `/path/to/` with the actual path to your prompt_manager directory.

## Usage

### In Prompt Manager App

1. **Add Prompts**: Click the + button to create new prompts
2. **Organize**: Use categories and tags to organize your prompts
3. **Search**: Use the search bar to find prompts quickly
4. **Export/Import**: Use the menu to backup or share your prompts

### In Claude Desktop

Once configured, you can use these MCP tools in Claude:

- `get_prompt`: Search for prompts by title or content
- `list_prompts`: List all prompts (with optional filters)
- `get_prompt_by_category`: Get prompts from a specific category
- `search_prompts_by_tag`: Find prompts with specific tags

Example usage in Claude:
```
Use the get_prompt tool to find prompts about "code review"
```

## Database Location

The SQLite database is stored at:
- **macOS**: `~/Documents/prompts.db`
- **Windows**: `%USERPROFILE%\Documents\prompts.db`
- **Linux**: `~/Documents/prompts.db`

## Development

### Project Structure

```
prompt_manager/
├── lib/
│   ├── models/          # Data models
│   ├── database/        # SQLite database helper
│   ├── providers/       # State management
│   ├── screens/         # UI screens
│   ├── widgets/         # Reusable widgets
│   └── services/        # Import/export services
├── mcp_server/          # MCP server for Claude Desktop
└── README.md
```

### Technologies Used

- **Flutter**: Cross-platform desktop framework
- **SQLite**: Local database storage
- **Provider**: State management
- **MCP SDK**: Claude Desktop integration

## Troubleshooting

### App won't start
- Ensure Flutter is properly installed: `flutter doctor`
- Check that desktop development is enabled

### MCP server not connecting
- Verify Node.js is installed: `node --version`
- Check the path in Claude Desktop config is correct
- Restart Claude Desktop after config changes

### Database issues
- The database is created automatically on first run
- Check file permissions in the Documents folder

## License

MIT