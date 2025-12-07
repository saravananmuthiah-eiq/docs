# How to View the Documentation

This folder contains the complete RPA Assistant documentation in multiple formats.

## ?? Option 1: Interactive Web Interface (Recommended)

### **Windows:**
1. Double-click `start-server.bat`
2. Open your browser to http://localhost:8000/index.html
3. Press Ctrl+C in the terminal to stop the server

### **Linux/Mac:**
1. Open terminal in this directory
2. Run: `chmod +x start-server.sh` (first time only)
3. Run: `./start-server.sh`
4. Open your browser to http://localhost:8000/index.html
5. Press Ctrl+C to stop the server

### **Manual Server Start:**
```bash
# Using Python 3
python -m http.server 8000

# Or Python 2
python -m SimpleHTTPServer 8000
```

Then navigate to: http://localhost:8000/index.html

---

## ?? Option 2: Open HTML Directly

**Note:** Some browsers block local file loading for security reasons.

### **Best Browsers for file:// protocol:**
? **Firefox** - Works best with local files  
? **Edge** - Usually works  
?? **Chrome** - May require launch flag: `--allow-file-access-from-files`

Simply open `index.html` in your browser.

---

## ?? Option 3: Read Markdown Files Directly

All documentation is available as markdown files:

- **[Quick Start Guide](RPA_Assistant_Quick_Start_Guide.md)** - 5-minute getting started
- **[User Guide](RPA_Assistant_User_Guide.md)** - Complete user manual
- **[Feature Reference](RPA_Assistant_Feature_Reference.md)** - Technical reference
- **[Administrator Guide](RPA_Assistant_Administrator_Guide.md)** - Deployment & management
- **[README](README.md)** - Documentation index

Open these files in:
- Visual Studio Code
- Notepad++
- Any markdown viewer
- GitHub (auto-renders markdown)

---

## ?? Troubleshooting

### "Unable to load markdown file" Error

**Cause:** Browser security restrictions when using `file://` protocol

**Solutions:**
1. ? **Use the HTTP server** (start-server.bat/sh) - **Recommended**
2. ? Use Firefox browser (handles file:// better)
3. ? Read markdown files directly in a text editor
4. ? Host files on your organization's web server

### Python Not Found

**Windows:**
1. Download Python from https://www.python.org/downloads/
2. During installation, check "Add Python to PATH"
3. Restart command prompt

**Linux/Mac:**
```bash
# Ubuntu/Debian
sudo apt install python3

# macOS
brew install python3
```

### Port 8000 Already in Use

Change the port number in the server command:
```bash
python -m http.server 8080  # Use port 8080 instead
```

---

## ?? File Structure

```
docs/
??? index.html           # Main documentation hub
??? start-server.bat  # Windows server launcher
??? start-server.sh           # Linux/Mac server launcher
??? HOW_TO_VIEW.md        # This file
??? README.md          # Documentation index
??? RPA_Assistant_Quick_Start_Guide.md     # Quick start guide
??? RPA_Assistant_User_Guide.md            # Complete user guide
??? RPA_Assistant_Feature_Reference.md     # Technical reference
??? RPA_Assistant_Administrator_Guide.md# Admin guide
```

---

## ?? Hosting on Web Server

To make documentation available to your team:

### **IIS (Windows Server):**
1. Copy `docs/` folder to `C:\inetpub\wwwroot\rpa-docs\`
2. Open IIS Manager
3. Create new website or virtual directory
4. Point to the docs folder
5. Access via http://your-server/rpa-docs/

### **Apache/Nginx:**
1. Copy docs folder to web root
2. Configure virtual host
3. Restart web server
4. Access via your server URL

### **SharePoint/Internal Wiki:**
1. Upload all files to document library
2. Set index.html as default page
3. Share link with team

---

## ?? Tips

- **Bookmark** http://localhost:8000/index.html for quick access
- **Share** the docs folder with your team
- **Update** documentation by editing markdown files
- **Convert** to PDF using browser "Print to PDF" feature
- **Search** using Ctrl+F in browser or markdown viewer

---

## ?? Support

For issues or questions:
- Check the [Troubleshooting section](RPA_Assistant_User_Guide.md#troubleshooting) in the User Guide
- Contact your RPA administrator
- Email your IT helpdesk

---

**Enjoy the documentation! ??**
