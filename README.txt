# Genre Folder Tools

A small automation toolkit for organizing media folders by genre using PowerShell scripts.

The project allows you to automatically add or remove genre prefixes in folder names based on file metadata.

The toolkit includes a simple command-line menu to manage operations.

---

## Features

• Add genre prefixes to folder names  
• Remove existing genre prefixes  
• Recursive folder scanning  
• Unicode support (Cyrillic, special characters)  
• Simple interactive menu launcher

---

## Example

Before:

Album
Collection

File inside folder:

Track01 Ω Rock.mp3

After running **Add Prefix**:

Rock ➢ Album
Rock ➢ Collection

After running **Remove Prefix**:

Album
Collection

---

## Project Structure
