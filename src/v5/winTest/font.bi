' Font System Header
' Author: Josh Hess
' Version: 1.0

' Function declarations
DECLARE FUNCTION binaryToString$ (num AS INTEGER, bits AS INTEGER)
DECLARE FUNCTION binaryToInt (binaryStr AS STRING) AS INTEGER
DECLARE SUB drawChar (x AS INTEGER, y AS INTEGER, char AS STRING, textColor AS INTEGER, fontData() AS INTEGER)
DECLARE SUB drawText (x AS INTEGER, y AS INTEGER, text AS STRING, textColor AS INTEGER, fontData() AS INTEGER)
DECLARE SUB initFontSystem (fontData() AS INTEGER)

' Font type definition
COMMON SHARED FontType
TYPE FontType
    width AS INTEGER
    height AS INTEGER
END TYPE

' Global font variable
COMMON SHARED font AS FontType
