' Window System Header
' Author: Josh Hess
' Version: 1.0

' Function declarations
DECLARE FUNCTION createWindow (x AS INTEGER, y AS INTEGER, w AS INTEGER, h AS INTEGER, title AS STRING) AS INTEGER
DECLARE FUNCTION createWindowFromTemplate (template AS STRING, x AS INTEGER, y AS INTEGER) AS INTEGER'DECLARE SUB initWindowSystem
' DECLARE SUB initTemplateSystem
' DECLARE SUB showWindow (winIndex AS INTEGER)
' DECLARE SUB drawWindowContent (winIndex AS INTEGER, content AS STRING)
' DECLARE SUB cleanupWindowSystem

' Window type definition
TYPE WindowType
    x AS INTEGER
    y AS INTEGER
    width AS INTEGER
    height AS INTEGER
    title AS STRING * 40
    isVisible AS INTEGER
    bgFile AS STRING * 12
    content AS STRING * 1000
END TYPE

' Template element type
TYPE TemplateElement
    tagname AS STRING * 20
    tag AS STRING * 20
    x AS INTEGER
    y AS INTEGER
    width AS INTEGER
    height AS INTEGER
    content AS STRING * 1000
    attributes AS STRING * 100
END TYPE
