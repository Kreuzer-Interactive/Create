'$INCLUDE: 'font.bi'

' Convert number to binary string
FUNCTION binaryToString$ (num AS INTEGER, bits AS INTEGER)
    DIM result AS STRING
    DIM i AS INTEGER
    DIM mask AS INTEGER
    
    result = ""
    mask = 2 ^ (bits - 1)
    
    FOR i = 1 TO bits
        IF (num AND mask) THEN
            result = result + "1"
        ELSE
            result = result + "0"
        END IF
        mask = mask \ 2
    NEXT i
    
    binaryToString$ = result
END FUNCTION

' Convert binary string to integer
FUNCTION binaryToInt (binaryStr AS STRING) AS INTEGER
    DIM result AS INTEGER
    DIM i AS INTEGER
    DIM power AS INTEGER
    
    result = 0
    power = 1  ' Start with 2^0
    
    ' Process from right to left
    FOR i = LEN(binaryStr) TO 1 STEP -1
        DIM currentChar AS STRING
        currentChar = MID$(binaryStr, i, 1)
        
        IF currentChar = "1" THEN
            result = result + power
        END IF
        power = power * 2  ' Multiply by 2 for next position
    NEXT i
    
    binaryToInt = result
END FUNCTION

' Initialize font system
SUB initFontSystem (fontData() AS INTEGER)
    SHARED font AS FontType
    DIM lineText AS STRING
    DIM charCode AS INTEGER
    DIM row AS INTEGER
    DIM dataIndex AS INTEGER
    DIM result AS INTEGER
    DIM i AS INTEGER
    
    ' Set font dimensions
    font.width = 3
    font.height = 6
    
    ' Clear the font data array first
    FOR i = 0 TO 1529
        fontData(i) = 0
    NEXT i
    
    ' Close any open files first
    CLOSE #1
    
    ' Try to open the font file
    OPEN "font.txt" FOR INPUT AS #1
    
    DO WHILE NOT EOF(1)
        ' Read character code
        LINE INPUT #1, lineText
        
        ' Skip comments and empty lines
        IF LEFT$(lineText, 1) = "#" OR LEN(lineText) = 0 THEN
            GOTO mainLoop
        END IF
        
        ' This must be a character code line
        charCode = VAL(lineText)
        dataIndex = charCode * 6
        
        ' Read 6 rows of data
        FOR row = 0 TO 5
            IF NOT EOF(1) THEN
                LINE INPUT #1, lineText
                
                ' Skip if it's a comment or empty line
                IF LEFT$(lineText, 1) = "#" OR LEN(lineText) = 0 THEN
                    row = row - 1  ' Retry this row
                    GOTO rowLoop
                END IF
                
                ' Trim any whitespace from the line
                lineText = LTRIM$(RTRIM$(lineText))
                
                ' Convert binary string to integer
                result = 0
                FOR i = 1 TO LEN(lineText)
                    IF MID$(lineText, i, 1) = "1" THEN
                        result = result + 2 ^ (LEN(lineText) - i)
                    END IF
                NEXT i
                
                fontData(dataIndex + row) = result
            ELSE
                EXIT FOR
            END IF
rowLoop:
        NEXT row
        
        ' Skip the empty line between characters
        IF NOT EOF(1) THEN
            LINE INPUT #1, lineText
        END IF
        
mainLoop:
    LOOP
    
    CLOSE #1
END SUB

' Draw a single character
SUB drawChar (x AS INTEGER, y AS INTEGER, char AS STRING, textColor AS INTEGER, fontData() AS INTEGER)
    DIM charCode AS INTEGER
    DIM dataIndex AS INTEGER
    DIM i AS INTEGER
    DIM pattern AS INTEGER
    
    ' Get ASCII code of character
    charCode = ASC(char)
    
    ' Calculate data index (6 rows per character)
    dataIndex = charCode * 6
    
    ' Draw each row
    FOR i = 0 TO 5
        pattern = fontData(dataIndex + i)
        
        ' Draw pixels based on pattern
        SELECT CASE pattern
            CASE 0  ' 000 - No pixels
                ' Do nothing
            CASE 1  ' 001 - Right pixel
                PSET (x + 2, y + i), textColor
            CASE 2  ' 010 - Middle pixel
                PSET (x + 1, y + i), textColor
            CASE 3  ' 011 - Middle and right pixels
                PSET (x + 1, y + i), textColor
                PSET (x + 2, y + i), textColor
            CASE 4  ' 100 - Left pixel
                PSET (x, y + i), textColor
            CASE 5  ' 101 - Left and right pixels
                PSET (x, y + i), textColor
                PSET (x + 2, y + i), textColor
            CASE 6  ' 110 - Left and middle pixels
                PSET (x, y + i), textColor
                PSET (x + 1, y + i), textColor
            CASE 7  ' 111 - All pixels
                PSET (x, y + i), textColor
                PSET (x + 1, y + i), textColor
                PSET (x + 2, y + i), textColor
        END SELECT
    NEXT i
END SUB

' Draw a string of text
SUB drawText (x AS INTEGER, y AS INTEGER, text AS STRING, textColor AS INTEGER, fontData() AS INTEGER)
    DIM i AS INTEGER
    DIM currentX AS INTEGER
    
    currentX = x
    FOR i = 1 TO LEN(text)
        CALL drawChar(currentX, y, MID$(text, i, 1), textColor, fontData())
        currentX = currentX + 4  ' Move 4 pixels to the right for next character
    NEXT i
END SUB 