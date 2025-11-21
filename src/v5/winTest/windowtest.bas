'$INCLUDE: 'window.bi'

' Test program for window system
DIM win1 AS INTEGER, win2 AS INTEGER, win3 AS INTEGER
DIM startTime AS SINGLE, endTime AS SINGLE
DIM i AS INTEGER
DIM keyPress AS STRING * 1

' Initialize the window system
initWindowSystem

' Create test windows
win1 = createWindow(10, 10, 100, 50, "Win 1")
win2 = createWindow(120, 10, 100, 50, "Win 2")
win3 = createWindow(60, 70, 100, 50, "Win 3")

' Show initial windows
showWindow win1
showWindow win2
showWindow win3

' Add some content
drawWindowContent win1, "Win 1"
drawWindowContent win2, "Win 2"
drawWindowContent win3, "Win 3"

' Main loop
DO
    keyPress = INKEY$
    
    ' Check for ESC key (ASCII 27)
    IF keyPress = CHR$(27) THEN
        EXIT DO
    END IF
    
    ' Add a small delay to prevent CPU hogging
    FOR i = 1 TO 100: NEXT i
LOOP

' Cleanup before exit
cleanupWindowSystem

' Return to text mode
SCREEN 0
CLS
PRINT "Program terminated by ESC key"
END 