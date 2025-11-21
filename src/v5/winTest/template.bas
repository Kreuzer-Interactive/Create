' Template System Module
' Author: Josh Hess
' Version: 1.0

'$INCLUDE: 'window.bi'

' Global variables
DIM windows(5) AS WindowType  ' Reduced from 10 to 5
DIM activeWindow AS INTEGER
DIM windowCount AS INTEGER
DIM templateElements(10) AS TemplateElement  ' Reduced from 50 to 10
DIM elementCount AS INTEGER

' Initialize template system
SUB initTemplateSystem
    SHARED elementCount AS INTEGER
    elementCount = 0
END SUB

' Parse template string
SUB parseTemplate (template AS STRING)
    SHARED templateElements() AS TemplateElement
    SHARED elementCount AS INTEGER
    DIM currentPos AS INTEGER
    DIM startPos AS INTEGER
    DIM endPos AS INTEGER
    DIM tagName AS STRING
    DIM content AS STRING
    
    currentPos = 1
    elementCount = 0
    
    DO WHILE currentPos <= LEN(template)
        ' Find start of tag
        startPos = INSTR(currentPos, template, "<")
        IF startPos = 0 THEN EXIT DO
        
        ' Find end of tag
        endPos = INSTR(startPos, template, ">")
        IF endPos = 0 THEN EXIT DO
        
        ' Extract tag name
        tagName = MID$(template, startPos + 1, endPos - startPos - 1)
        
        ' Find next tag or end of string
        currentPos = INSTR(endPos + 1, template, "<")
        IF currentPos = 0 THEN currentPos = LEN(template) + 1
        
        ' Extract content
        content = MID$(template, endPos + 1, currentPos - endPos - 1)
        
        ' Store element
        IF elementCount < 10 THEN
            templateElements(elementCount).tagName = tagName
            templateElements(elementCount).content = content
            elementCount = elementCount + 1
        END IF
    LOOP
END SUB

' Create window from template
FUNCTION createWindowFromTemplate (template AS STRING, x AS INTEGER, y AS INTEGER) AS INTEGER
    SHARED templateElements() AS TemplateElement
    SHARED elementCount AS INTEGER
    DIM result AS INTEGER
    DIM i AS INTEGER
    DIM title AS STRING
    DIM winWidth AS INTEGER
    DIM winHeight AS INTEGER
    
    result = -1
    
    ' Parse template
    parseTemplate template
    
    ' Find title and dimensions
    title = ""
    winWidth = 0
    winHeight = 0
    
    FOR i = 0 TO elementCount - 1
        SELECT CASE UCASE$(templateElements(i).tagName)
            CASE "TITLE"
                title = templateElements(i).content
            CASE "WIDTH"
                winWidth = VAL(templateElements(i).content)
            CASE "HEIGHT"
                winHeight = VAL(templateElements(i).content)
        END SELECT
    NEXT i
    
    ' Create window if we have all required elements
    IF title <> "" AND winWidth > 0 AND winHeight > 0 THEN
        result = createWindow(x, y, winWidth, winHeight, title)
    END IF
    
    createWindowFromTemplate = result
END FUNCTION

' Example template usage:
' <window width=200 height=150>
'   <title>My Window</title>
'   <content>Hello World!</content>
' </window>
