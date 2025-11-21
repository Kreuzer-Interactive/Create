'$LIB: 'font.lib'
'$INCLUDE: 'font.bi'
DEFINT A-Z

' Declare the font data array
DIM fontData(1530) AS INTEGER

' Initialize screen
SCREEN 13
CLS

' Make sure we're in the right directory
CHDIR "."

' Initialize font system
CALL initFontSystem(fontData())

' Draw text to fill the screen
' First line at y=1 (one pixel margin)
CALL drawText(1, 1, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*()", 15, fontData())

' Fill vertical space (27 lines)
FOR y = 8 TO 190 STEP 7
  CALL drawText(1, y, "Line " + STR$((y - 1) \ 7), 15, fontData())
NEXT y

' Print debug info
LOCATE 1, 1
PRINT "Press any key to exit..."

' Wait for key press
DO
  key$ = INKEY$
  IF key$ <> "" THEN
    EXIT DO
  END IF
LOOP

' Clear screen before exit
CLS
END
