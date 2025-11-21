# winTest Code Summary

## What This Code Does

This is a **window management and custom font system** for QB/VBDOS programs. It provides:

1. **Custom Font Rendering** - 3×6 pixel bitmap fonts loaded from `font.txt`
2. **Window System** - Create/manage multiple windows with borders, title bars, and content
3. **Template Parser** - HTML-like syntax for declarative window creation
4. **Background Preservation** - Saves/restores screen backgrounds via disk cache

## Current Status

### ✅ Working Components
- **Font System** (`font.bas`) - Fully functional
  - Loads font data from `font.txt`
  - Renders characters and text strings
  - Tested in `fontTest.bas`

### ⚠️ Integration Issues
- **Window System** (`window.bas`) - Partially broken
  - Missing font data array initialization
  - `drawText` calls missing required `fontData()` parameter
  - Cannot render text in windows currently

### 🔧 Code Quality Issues
- Syntax error in `window.bi` line 7 (missing newline)
- Duplicate global variables in `template.bas`
- Missing function declarations in `window.bi` (commented out)

## Critical Fixes Needed

### 1. Fix Font Integration in Window System
**Problem**: `window.bas` calls font functions without required parameters

**Files to fix**: `window.bas`
- Line 24: `initFontSystem` needs `fontData()` parameter
- Lines 133, 164: `drawText` needs `fontData()` parameter
- Need to add: `DIM fontData(1530) AS INTEGER` and initialize it

### 2. Fix Header File Syntax
**Problem**: `window.bi` line 7 has syntax error

**Fix**: Add newline between declarations:
```qbasic
DECLARE FUNCTION createWindowFromTemplate (...) AS INTEGER
DECLARE SUB initWindowSystem
```

### 3. Uncomment Missing Declarations
**Problem**: Several SUB declarations are commented out in `window.bi`

**Fix**: Uncomment lines 8-11 or add proper declarations

## Where to Go Next

### Immediate Priority (Fix Integration)
1. **Fix `window.bas`** to properly use font system
   - Add font data array
   - Pass font data to all font function calls
   - Test with `windowtest.bas`

2. **Fix `window.bi`** syntax errors
   - Correct line 7 formatting
   - Uncomment or properly declare all functions

3. **Test Integration**
   - Run `windowtest.bas` and verify windows display text correctly
   - Run `example.bas` to test full system

### Short-term Enhancements
1. **Text Wrapping** - Add word-wrap to `drawWindowContent`
2. **Error Handling** - Check file existence, validate parameters
3. **Window Controls** - Add close button, dragging capability
4. **Better Documentation** - Inline code comments

### Long-term Features
1. **Text Input Fields** - Allow user input in windows
2. **Window Z-Ordering** - Click to bring windows to front
3. **Enhanced Templates** - More attributes, nested elements
4. **Performance** - Optimize background save/restore

## File Quick Reference

| File | Purpose | Status |
|------|---------|--------|
| `font.bas` | Font rendering implementation | ✅ Working |
| `font.bi` | Font declarations | ✅ Working |
| `font.txt` | Font data (binary patterns) | ✅ Working |
| `fontTest.bas` | Font system test | ✅ Working |
| `window.bas` | Window management | ⚠️ Needs fixes |
| `window.bi` | Window declarations | ⚠️ Syntax error |
| `windowtest.bas` | Window system test | ⚠️ Won't work until fixed |
| `template.bas` | Template parser | ⚠️ Has duplicate globals |
| `example.bas` | Full system demo | ⚠️ Won't work until fixed |
| `test.bas` | Minimal font test | ✅ Working |

## Testing Checklist

Once fixes are applied:
- [ ] `fontTest.bas` runs successfully
- [ ] `windowtest.bas` displays windows with text
- [ ] `example.bas` demonstrates both window types
- [ ] Multiple overlapping windows work correctly
- [ ] Background save/restore works
- [ ] Template system creates windows properly
- [ ] No memory leaks or crashes

## Key Code Patterns

### Font System Usage
```qbasic
DIM fontData(1530) AS INTEGER
CALL initFontSystem(fontData())
CALL drawText(x, y, "Text", color, fontData())
```

### Window System Usage
```qbasic
CALL initWindowSystem
win1 = createWindow(x, y, w, h, "Title")
CALL showWindow(win1)
CALL drawWindowContent(win1, "Content")
CALL cleanupWindowSystem
```

## Architecture Notes

- **Memory Efficient**: Uses disk cache for backgrounds instead of RAM
- **Limited Windows**: Max 5 windows (reduced from 10 for memory)
- **Screen 13**: Designed for 320×200, 256 color mode
- **Modular**: Font and window systems are separate but integrated

