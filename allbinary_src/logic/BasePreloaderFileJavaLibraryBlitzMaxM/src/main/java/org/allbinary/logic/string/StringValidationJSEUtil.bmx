' Generated Code Do Not Modify
' package org.allbinary.logic.string
' juses JCharacter

Type StringValidationJSEUtil Extends JObject
    

    Method jinit_StringValidationJSEUtil:StringValidationJSEUtil()
        Return Self
    End Method
End Type

Type StringValidationJSEUtil_S
    Global jinst:StringValidationJSEUtil_S

    Function jc:StringValidationJSEUtil_S()
        If jinst = Null Then
            jinst = New StringValidationJSEUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function isBlank:Int(string__l:String)
        Local len_:Int = (string__l).Length
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < len_
            Local c:Int = (string__l)[i]
            If JCharacter_S.isWhitespace(c) = False Then
                Return False
            End If
                i :+ 1
            Wend
        End If
        Return True
    End Function
End Type

