' Generated Code Do Not Modify
' package org.allbinary.logic.string
' juses StringUtil TsUtil

Type StringValidationUtil Extends JObject
    Field stringUtil_StringValidationUtil_t:StringUtil
    Field tsUtil_StringValidationUtil_t:TsUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StringValidationUtil()
        Self.stringUtil_StringValidationUtil_t = StringUtil_S.getInstance()
        Self.tsUtil_StringValidationUtil_t = TsUtil_S.getInstance()
    End Method
    

    Method jinit_StringValidationUtil:StringValidationUtil()
        Self.jfields_StringValidationUtil()
        Return Self
    End Method
    

    Method containsSpaces:Int(value:String)
        If JR.indexOf(value, Chr(Asc(" "))) >= 0 Then
            Return True
        End If
        Return False
    End Method
    

    Method isNumber:Int(value:String)
        Local numberOfDecimalPoints:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < (value).Length
            Local digit:Int = (value)[index]
            If (Not Self.isNumberFromChar(digit)) And (digit <> Asc(".")) Then
                Return False
            End If
            If digit = Asc(".") Then
                numberOfDecimalPoints :+ 1
                If numberOfDecimalPoints > 1 Then
                    Return False
                End If
            End If
                index :+ 1
            Wend
        End If
        Return True
    End Method
    

    Method isNumberFromChar:Int(digit:Int)
        If (((((((((digit <> Asc("0")) And (digit <> Asc("1"))) And (digit <> Asc("2"))) And (digit <> Asc("3"))) And (digit <> Asc("4"))) And (digit <> Asc("5"))) And (digit <> Asc("6"))) And (digit <> Asc("7"))) And (digit <> Asc("8"))) And (digit <> Asc("9")) Then
            Return False
        End If
        Return True
    End Method
    

    Method isValidRequired:Int(value:String, min:Int, max:Int)
        If ((value).Length < min) Or ((value).Length > max) Then
            Return False
        End If
        Return True
    End Method
    

    Method isValidRequiredNumber:Int(value:String, min:Int, max:Int)
        If (Self.isEmpty(value) Or ((value).Length < min)) Or ((value).Length > max) Then
            Return False
        End If
        If (Not Self.isNumber(value)) Then
            Return False
        End If
        Return True
    End Method
    

    Method isValidNotRequired:Int(value:String, min:Int, max:Int)
        If (value).Length > 0 Then
            If ((value).Length < min) Or ((value).Length > max) Then
                Return False
            End If
        End If
        Return True
    End Method
    

    Method isValidNotRequiredNumber:Int(value:String, min:Int, max:Int)
        If (value).Length > 0 Then
            If ((Self.tsUtil_StringValidationUtil_t.compareTo(value, Self.stringUtil_StringValidationUtil_t.NULL_STRING) = 0) Or ((value).Length < min)) Or ((value).Length > max) Then
                Return False
            End If
            If (Not Self.isNumber(value)) Then
                Return False
            End If
        End If
        Return True
    End Method
    

    Method isEmpty:Int(string__l:String)
        If (Self.tsUtil_StringValidationUtil_t.compareTo(string__l, Self.stringUtil_StringValidationUtil_t.NULL_STRING) <> 0) And (Self.tsUtil_StringValidationUtil_t.compareTo(string__l, Self.stringUtil_StringValidationUtil_t.EMPTY_STRING) <> 0) Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
End Type

Type StringValidationUtil_S
    Global jinst:StringValidationUtil_S
    Field instance:StringValidationUtil

    Function jc:StringValidationUtil_S()
        If jinst = Null Then
            jinst = New StringValidationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StringValidationUtil.jinit_StringValidationUtil()
    End Method
    

    Function getInstance:StringValidationUtil()
        Return StringValidationUtil_S.jc().instance
    End Function
End Type

