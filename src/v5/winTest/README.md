# QB/VBDOS Window Management System

A window management system for QB/VBDOS programs that provides window creation, management, and template-based layouts.

## Features

- Screen 13 graphics mode support
- Window creation and management
- Background saving and restoration
- Disk-based caching for low memory usage
- HTML-like template system for window layouts
- Easy integration with existing QB programs

## Files

- `window.bas` - Core window management functionality
- `template.bas` - Template system for window layouts
- `example.bas` - Example program demonstrating usage

## Usage

1. Include the window system in your program:
```qbasic
'$INCLUDE: 'window.bas'
'$INCLUDE: 'template.bas'
```

2. Initialize the systems:
```qbasic
initWindowSystem
initTemplateSystem
```

3. Create and show windows:
```qbasic
' Create a basic window
winIndex = createWindow(x, y, width, height, "Window Title")
showWindow winIndex
drawWindowContent winIndex, "Window content"

' Or create a window from template
template = "<window width=300 height=200><title>Template Window</title><content>Content</content></window>"
winIndex = createWindowFromTemplate(template, x, y)
showWindow winIndex
```

4. Clean up when done:
```qbasic
cleanupWindowSystem
```

## Template System

The template system uses HTML-like syntax to define window layouts:

```qbasic
template = "<window width=300 height=200>
  <title>Window Title</title>
  <content>Window content goes here</content>
</window>"
```

## Memory Management

The system uses disk-based caching to minimize memory usage:
- Window backgrounds are saved to disk when windows are shown
- Backgrounds are restored from disk when windows are closed
- Cache files are automatically cleaned up

## Integration

To integrate with other QB programs:
1. Copy the window.bas and template.bas files to your project
2. Include them in your program
3. Initialize the systems before creating windows
4. Clean up when your program exits

## Example

See example.bas for a complete demonstration of the window system's features. 