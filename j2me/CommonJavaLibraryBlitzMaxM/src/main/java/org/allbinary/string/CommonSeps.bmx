' Generated Code Do Not Modify
' package org.allbinary.string
' juses StringMaker

Type CommonSeps Extends JObject
    Field NEW_LINE:String
    Field SEMICOLON:String
    Field EQUALS:String
    Field SPACE:String
    Field COMMA:String
    Field COLON:String
    Field PERIOD:String
    Field UNDERSCORE:String
    Field COLON_SEP:String
    Field COMMA_SEP:String
    Field PARENTHESIS_OPEN:String
    Field PARENTHESIS_CLOSE:String
    Field BRACE_OPEN:String
    Field BRACE_CLOSE:String
    Field BRACKET_OPEN:String
    Field BRACKET_CLOSE:String
    Field DASH:String
    Field PERCENT:String
    Field AMPERSAND:String
    Field FORWARD_SLASH:String
    Field BACK_SLASH:String
    Field QUESTION:String
    Field QUOTE:String
    Field QUOTE_END:String
    Field COMMENT:String
    Field INDENT:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommonSeps()
        Self.NEW_LINE = "~n"
        Self.SEMICOLON = ";"
        Self.EQUALS = "="
        Self.SPACE = " "
        Self.COMMA = ","
        Self.COLON = ":"
        Self.PERIOD = "."
        Self.UNDERSCORE = "_"
        Self.COLON_SEP = New StringMaker.jinit_StringMaker().append(Self.COLON).append(Self.SPACE).toString()
        Self.COMMA_SEP = New StringMaker.jinit_StringMaker().append(Self.COMMA).append(Self.SPACE).toString()
        Self.PARENTHESIS_OPEN = "("
        Self.PARENTHESIS_CLOSE = ")"
        Self.BRACE_OPEN = "{"
        Self.BRACE_CLOSE = "}"
        Self.BRACKET_OPEN = "["
        Self.BRACKET_CLOSE = "]"
        Self.DASH = "-"
        Self.PERCENT = "%"
        Self.AMPERSAND = "&"
        Self.FORWARD_SLASH = "/"
        Self.BACK_SLASH = "\"
        Self.QUESTION = "?"
        Self.QUOTE = "~q"
        Self.QUOTE_END = "~q,"
        Self.COMMENT = "//"
        Self.INDENT = "    "
    End Method

    Method jinit_CommonSeps:CommonSeps()
        Self.jfields_CommonSeps()
        Return Self
    End Method
End Type

Type CommonSeps_S
    Global jinst:CommonSeps_S
    Field instance:CommonSeps

    Function jc:CommonSeps_S()
        If jinst = Null Then
            jinst = New CommonSeps_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CommonSeps.jinit_CommonSeps()
    End Method
    

    Function getInstance:CommonSeps()
        Return CommonSeps_S.jc().instance
    End Function
End Type

