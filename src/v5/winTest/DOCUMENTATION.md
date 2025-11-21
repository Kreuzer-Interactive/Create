# winTest - QB/VBDOS Window and Font System Documentation

## Overview

This is a window management and custom font rendering system for QB/VBDOS programs running in Screen 13 graphics mode (320x200, 256 colors). The system provides:

1. **Custom Bitmap Font Rendering** - A 3x6 pixel font system with ASCII character support
2. **Window Management** - Create, display, and manage multiple windows with borders and title bars
3. **Template System** - HTML-like template parser for declarative window creation
4. **Background Preservation** - Disk-based caching to save/restore screen backgrounds

## System Architecture

### Components

#### 1. Font System (`font.bas`, `font.bi`)

**Purpose**: Renders custom bitmap fonts in graphics mode

**Key Features**:
- 3 pixels wide × 6 pixels tall characters
- Supports ASCII characters (32-127): letters, numbers, punctuation
- Font data stored in `font.txt` as binary patterns
- Memory-efficient: font data stored in integer array (1530 elements)

**Functions**:
- `initFontSystem(fontData())` - Loads font data from `font.txt` into array
- `drawChar(x, y, char, color, fontData())` - Draws single character
- `drawText(x, y, text, color, fontData())` - Draws string of text
- `binaryToString$(num, bits)` - Utility: converts integer to binary string
- `binaryToInt(binaryStr)` - Utility: converts binary string to integer

**Font File Format** (`font.txt`):
```
# Comments start with #
ASCII_CODE
BINARY_ROW_1  (3 bits: 000-111)
BINARY_ROW_2
BINARY_ROW_3
BINARY_ROW_4
BINARY_ROW_5
BINARY_ROW_6
[empty line]
```

**Usage Example**:
```qbasic
DIM fontData(1530) AS INTEGER
CALL initFontSystem(fontData())
CALL drawText(10, 10, "Hello World!", 15, fontData())
```

#### 2. Window System (`window.bas`, `window.bi`)

**Purpose**: Manages multiple windows with borders, title bars, and content areas

**Key Features**:
- Up to 5 windows simultaneously (reduced from 10 for memory efficiency)
- Window borders and title bars
- Background save/restore via disk cache (CACHE directory)
- Active window tracking

**Data Structure**:
```qbasic
TYPE WindowType
    x AS INTEGER          ' Window X position
    y AS INTEGER          ' Window Y position
    width AS INTEGER      ' Window width
    height AS INTEGER     ' Window height
    title AS STRING * 40  ' Window title
    isVisible AS INTEGER  ' Visibility flag (0/1)
    bgFile AS STRING * 12 ' Background cache filename
    content AS STRING * 1000 ' Window content
END TYPE
```

**Functions**:
- `initWindowSystem` - Initializes system, creates CACHE directory
- `createWindow(x, y, w, h, title)` - Creates new window, returns index
- `showWindow(winIndex)` - Displays window, saves background
- `closeWindow(winIndex)` - Hides window, restores background
- `drawWindowContent(winIndex, content)` - Draws text in window content area
- `saveBackground(winIndex)` - Saves window area to disk
- `restoreBackground(winIndex)` - Restores window area from disk
- `cleanupWindowSystem` - Closes all windows, removes CACHE directory

**Window Layout**:
- Border: 1 pixel, color 7 (light gray)
- Title bar: 10 pixels tall, color 1 (blue), contains title text
- Content area: Remaining space, black background (color 0)

**Usage Example**:
```qbasic
CALL initWindowSystem
win1 = createWindow(10, 10, 200, 150, "My Window")
CALL showWindow(win1)
CALL drawWindowContent(win1, "Window content here")
' ... later ...
CALL closeWindow(win1)
CALL cleanupWindowSystem
```

#### 3. Template System (`template.bas`)

**Purpose**: HTML-like template parser for declarative window creation

**Key Features**:
- Parses simple XML-like tags
- Extracts window properties from template
- Supports nested content

**Template Format**:
```qbasic
template = "<window width=300 height=200>
  <title>Window Title</title>
  <content>Window content</content>
</window>"
```

**Functions**:
- `initTemplateSystem` - Initializes template parser
- `parseTemplate(template)` - Parses template into elements
- `createWindowFromTemplate(template, x, y)` - Creates window from template

**Template Elements**:
- `<window>` - Container (attributes: width, height)
- `<title>` - Window title text
- `<content>` - Window content text

**Usage Example**:
```qbasic
CALL initTemplateSystem
template = "<window width=200 height=150><title>Test</title><content>Hello!</content></window>"
win1 = createWindowFromTemplate(template, 50, 50)
CALL showWindow(win1)
```

## Test Programs

### `fontTest.bas`
- Tests font rendering system
- Displays alphabet, numbers, and special characters
- Fills screen with multiple lines of text
- **Status**: Working

### `windowtest.bas`
- Tests window system with 3 overlapping windows
- Demonstrates window creation, display, and content drawing
- Exits on ESC key
- **Status**: Has integration issues (see Known Issues)

### `example.bas`
- Demonstrates both basic windows and template-based windows
- Shows full system integration
- **Status**: Has integration issues (see Known Issues)

### `test.bas`
- Minimal font system initialization test
- **Status**: Working

## Known Issues

### Critical Integration Problems

1. **Font System Integration in Window System**
   - **Location**: `window.bas` line 24
   - **Issue**: `initFontSystem` called without required `fontData()` parameter
   - **Fix Needed**: Window system needs to declare and initialize font data array

2. **drawText Parameter Mismatch**
   - **Location**: `window.bas` lines 133, 164
   - **Issue**: `drawText` called without required `fontData()` parameter
   - **Fix Needed**: Pass font data array to all `drawText` calls

3. **Header File Syntax Error**
   - **Location**: `window.bi` line 7
   - **Issue**: Missing newline between function declarations
   - **Fix Needed**: Add proper line break

4. **Duplicate Global Variables**
   - **Location**: `template.bas` lines 8-10
   - **Issue**: Duplicates global variables already declared in `window.bas`
   - **Fix Needed**: Remove duplicates or use SHARED properly

5. **Missing Font Data Declaration**
   - **Location**: `window.bas`
   - **Issue**: No font data array declared for window system to use
   - **Fix Needed**: Add `DIM fontData(1530) AS INTEGER` and initialize it

## File Structure

```
winTest/
├── font.bas          # Font rendering implementation
├── font.bi           # Font system header/declarations
├── font.txt          # Font data (binary patterns)
├── fontTest.bas      # Font system test program
├── window.bas        # Window management implementation
├── window.bi         # Window system header/declarations
├── windowtest.bas    # Window system test program
├── template.bas      # Template parser implementation
├── example.bas       # Full system example
├── test.bas          # Minimal font test
├── winTest.MAK       # Makefile (lists source files)
└── README.md         # Original README
```

## Dependencies

- **QB/VBDOS** - QuickBASIC or Visual Basic for DOS
- **Screen 13** - 320×200 graphics mode, 256 colors
- **File I/O** - For font data and background caching
- **Directory Operations** - For CACHE directory management

## Memory Usage

- **Font Data**: 1530 integers × 2 bytes = ~3 KB
- **Windows**: 5 windows × ~100 bytes = ~500 bytes
- **Template Elements**: 10 elements × ~100 bytes = ~1 KB
- **Total RAM**: ~5 KB (excluding screen buffer)
- **Disk Cache**: Variable (background save files in CACHE/)

## Next Steps / Recommendations

### Immediate Fixes Needed

1. **Fix Font Integration**
   - Add font data array to window system
   - Update all `drawText` calls to include font data parameter
   - Initialize font system properly in `initWindowSystem`

2. **Fix Header File**
   - Correct syntax error in `window.bi` line 7
   - Ensure all declarations are properly formatted

3. **Resolve Global Variable Conflicts**
   - Consolidate shared variables between `window.bas` and `template.bas`
   - Use proper COMMON SHARED or parameter passing

### Enhancement Opportunities

1. **Text Wrapping**
   - Add word-wrap functionality to `drawWindowContent`
   - Support multi-line text rendering

2. **Window Controls**
   - Add close button (X) to title bar
   - Implement window dragging
   - Add minimize/maximize functionality

3. **Improved Template System**
   - Support more attributes (colors, borders, etc.)
   - Nested elements support
   - Template validation

4. **Better Error Handling**
   - Check if `font.txt` exists before opening
   - Validate window indices before operations
   - Handle disk cache errors gracefully

5. **Text Input**
   - Add text input fields to windows
   - Support keyboard input for window content

6. **Window Z-Ordering**
   - Click-to-bring-to-front functionality
   - Proper window stacking

7. **Performance Optimization**
   - Reduce disk I/O for background saves
   - Consider in-memory caching for small windows
   - Optimize font rendering

8. **Documentation**
   - Add inline code comments
   - Create API reference
   - Add usage examples for each function

### Testing Recommendations

1. **Integration Tests**
   - Test font + window system together
   - Test template system with all components
   - Verify background save/restore works correctly

2. **Edge Cases**
   - Test with maximum windows (5)
   - Test overlapping windows
   - Test window at screen edges
   - Test with missing `font.txt` file

3. **Memory Tests**
   - Verify no memory leaks
   - Test with long window titles/content
   - Test with many template elements

## Usage Workflow

### Basic Window Creation
```qbasic
'$INCLUDE: 'window.bi'
'$INCLUDE: 'font.bi'

DIM fontData(1530) AS INTEGER

SCREEN 13
CALL initWindowSystem
CALL initFontSystem(fontData())

win1 = createWindow(10, 10, 200, 150, "Hello")
CALL showWindow(win1)
CALL drawWindowContent(win1, "World!")

' ... program logic ...

CALL cleanupWindowSystem
END
```

### Template-Based Window
```qbasic
'$INCLUDE: 'window.bi'

CALL initWindowSystem
CALL initTemplateSystem

template = "<window width=300 height=200><title>Template</title><content>Content</content></window>"
win1 = createWindowFromTemplate(template, 50, 50)
CALL showWindow(win1)

' ... program logic ...

CALL cleanupWindowSystem
END
```

## Conclusion

This is a solid foundation for a window management system in QB/VBDOS. The font system is complete and working, but the window system needs integration fixes to properly use the font system. Once the integration issues are resolved, this will be a functional windowing system suitable for creating GUI-like interfaces in DOS graphics mode.

