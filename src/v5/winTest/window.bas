' Window Management System Module
' Author: Josh Hess
' Version: 1.0

'$INCLUDE: 'window.bi'
'$INCLUDE: 'font.bi'

' Global variables
DIM windows(5) AS WindowType  ' Reduced from 10 to 5
DIM activeWindow AS INTEGER
DIM windowCount AS INTEGER

' Initialize window system
SUB initWindowSystem
    SHARED windowCount AS INTEGER
    SHARED activeWindow AS INTEGER
    
    windowCount = 0
    activeWindow = -1
    ' Set up screen 13
    SCREEN 13
    
    ' Initialize font system
    initFontSystem
    
    ' Clean up and create cache directory
    IF DIR$("CACHE") <> "" THEN
        SHELL "RD /S /Q CACHE"
    END IF
    MKDIR "CACHE"
END SUB

' Create a new window
FUNCTION createWindow (x AS INTEGER, y AS INTEGER, w AS INTEGER, h AS INTEGER, title AS STRING) AS INTEGER
    SHARED windows() AS WindowType
    SHARED windowCount AS INTEGER
    DIM result AS INTEGER
    DIM tempWindow AS WindowType
    
    result = -1
    
    IF windowCount < 5 THEN  ' Changed from 10 to 5
        tempWindow.x = x
        tempWindow.y = y
        tempWindow.width = w
        tempWindow.height = h
        tempWindow.title = title
        tempWindow.isVisible = 0
        tempWindow.bgFile = "CACHE\BG" + STR$(windowCount) + ".DAT"
        
        windows(windowCount) = tempWindow
        result = windowCount
        windowCount = windowCount + 1
    END IF
    
    createWindow = result
END FUNCTION

' Save background before showing window
SUB saveBackground (winIndex AS INTEGER)
    SHARED windows() AS WindowType
    SHARED windowCount AS INTEGER
    DIM bgFile AS INTEGER
    DIM x AS INTEGER, y AS INTEGER
    DIM pixel AS INTEGER
    
    IF winIndex >= 0 AND winIndex < windowCount THEN
        bgFile = FREEFILE
        OPEN windows(winIndex).bgFile FOR BINARY AS #bgFile
        
        ' Save window dimensions first
        PUT #bgFile, , windows(winIndex).width
        PUT #bgFile, , windows(winIndex).height
        
        ' Save pixels directly to file
        FOR y = windows(winIndex).y TO windows(winIndex).y + windows(winIndex).height
            FOR x = windows(winIndex).x TO windows(winIndex).x + windows(winIndex).width
                pixel = POINT(x, y)
                PUT #bgFile, , pixel
            NEXT x
        NEXT y
        
        CLOSE #bgFile
    END IF
END SUB

' Restore background after closing window
SUB restoreBackground (winIndex AS INTEGER)
    SHARED windows() AS WindowType
    SHARED windowCount AS INTEGER
    DIM bgFile AS INTEGER
    DIM x AS INTEGER, y AS INTEGER
    DIM pixel AS INTEGER
    DIM savedWidth AS INTEGER
    DIM savedHeight AS INTEGER
    
    IF winIndex >= 0 AND winIndex < windowCount THEN
        bgFile = FREEFILE
        OPEN windows(winIndex).bgFile FOR BINARY AS #bgFile
        
        ' Read window dimensions
        GET #bgFile, , savedWidth
        GET #bgFile, , savedHeight
        
        ' Restore pixels directly from file
        FOR y = windows(winIndex).y TO windows(winIndex).y + savedHeight
            FOR x = windows(winIndex).x TO windows(winIndex).x + savedWidth
                GET #bgFile, , pixel
                PSET (x, y), pixel
            NEXT x
        NEXT y
        
        CLOSE #bgFile
        KILL windows(winIndex).bgFile
    END IF
END SUB

' Show window
SUB showWindow (winIndex AS INTEGER)
    SHARED windows() AS WindowType
    SHARED windowCount AS INTEGER
    SHARED activeWindow AS INTEGER
    IF winIndex >= 0 AND winIndex < windowCount THEN
        saveBackground winIndex
        
        ' Draw window border
        LINE (windows(winIndex).x, windows(winIndex).y)-(windows(winIndex).x + windows(winIndex).width, windows(winIndex).y + windows(winIndex).height), 7, B
        
        ' Draw title bar
        LINE (windows(winIndex).x, windows(winIndex).y)-(windows(winIndex).x + windows(winIndex).width, windows(winIndex).y + 10), 1, BF
        
        ' Draw title
        drawText windows(winIndex).x + 2, windows(winIndex).y + 1, windows(winIndex).title, 15
        
        windows(winIndex).isVisible = 1
        activeWindow = winIndex
    END IF
END SUB

' Close window
SUB closeWindow (winIndex AS INTEGER)
    SHARED windows() AS WindowType
    SHARED windowCount AS INTEGER
    SHARED activeWindow AS INTEGER
    IF winIndex >= 0 AND winIndex < windowCount THEN
        IF windows(winIndex).isVisible THEN
            restoreBackground winIndex
            windows(winIndex).isVisible = 0
            activeWindow = -1
        END IF
    END IF
END SUB

' Draw window content
SUB drawWindowContent (winIndex AS INTEGER, content AS STRING)
    SHARED windows() AS WindowType
    SHARED windowCount AS INTEGER
    IF winIndex >= 0 AND winIndex < windowCount THEN
        IF windows(winIndex).isVisible THEN
            ' Clear content area
            LINE (windows(winIndex).x + 1, windows(winIndex).y + 11)-(windows(winIndex).x + windows(winIndex).width - 1, windows(winIndex).y + windows(winIndex).height - 1), 0, BF
            
            ' Draw content
            drawText windows(winIndex).x + 2, windows(winIndex).y + 12, content, 15
        END IF
    END IF
END SUB

' Clean up window system
SUB cleanupWindowSystem
    SHARED windows() AS WindowType
    SHARED windowCount AS INTEGER
    DIM i AS INTEGER
    
    FOR i = 0 TO windowCount - 1
        IF windows(i).isVisible THEN
            closeWindow i
        END IF
    NEXT i
    
    ' Clean up cache directory
    RMDIR "CACHE"
END SUB
