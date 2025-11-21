' Example program demonstrating the window system
' Author: Josh Hess
' Version: 1.0

'$INCLUDE: 'window.bi'

' Main program
DIM win1 AS INTEGER
DIM win2 AS INTEGER
DIM template AS STRING

' Initialize systems
initWindowSystem
initTemplateSystem

' Create a simple window
win1 = createWindow(10, 10, 200, 150, "Test Window 1")
showWindow win1
drawWindowContent win1, "This is a test window!"

' Create a window from template
template = "<window width=300 height=200><title>Template Window</title><content>This window was created from a template!</content></window>"
win2 = createWindowFromTemplate(template, 220, 10)
showWindow win2

' Main loop
DO
    ' Check for ESC key to exit
    IF INKEY$ = CHR$(27) THEN EXIT DO
    
    ' Add your window interaction code here
    
LOOP

' Cleanup
cleanupWindowSystem
END 