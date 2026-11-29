' Generated Code Do Not Modify
' package org.allbinary.logic.java.bool
' juses TsUtil StringValidationUtil BooleanFactory Exception StringMaker

Type BooleanUtil Extends JObject
    Field tsUtil_BooleanUtil_t:TsUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BooleanUtil()
        Self.tsUtil_BooleanUtil_t = TsUtil_S.getInstance()
    End Method
    

    Method jinit_BooleanUtil:BooleanUtil()
        Self.jfields_BooleanUtil()
        Return Self
    End Method
    

    Method getFromString:Int(booleanString:String)
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        Local booleanFactory_l:BooleanFactory = BooleanFactory_S.getInstance()
        If stringValidationUtil_l.isEmpty(booleanString) Then
            Return False
        End If
        Local booleanStringLowerCase:String = (booleanString).ToLower()
        If Self.tsUtil_BooleanUtil_t.compareTo(booleanStringLowerCase, booleanFactory_l.TRUE_STRING) = 0 Then
            Return True
        ElseIf Self.tsUtil_BooleanUtil_t.compareTo(booleanStringLowerCase, booleanFactory_l.FALSE_STRING) = 0 Then
            Return False
        Else
            Throw New Exception.jinit_Exception("Invalid booleanString - Must be true or false")
        End If
        Return False
    End Method
    

    Method isStringBoolean:Int(booleanString:String)
        Local booleanFactory_l:BooleanFactory = BooleanFactory_S.getInstance()
        Local booleanStringLowerCase:String = (booleanString).ToLower()
        If ((booleanStringLowerCase).Compare(booleanFactory_l.TRUE_STRING) = 0) Or ((booleanStringLowerCase).Compare(booleanFactory_l.FALSE_STRING) = 0) Then
            Return True
        End If
        Return False
    End Method
    

    Method toStringFromBooleanArray:String(booleanArray:Int[])
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Local size:Int = booleanArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            stringMaker_l.appendboolean(booleanArray[index])
                index :+ 1
            Wend
        End If
        Return stringMaker_l.toString()
    End Method
End Type

Type BooleanUtil_S
    Global jinst:BooleanUtil_S
    Field instance:BooleanUtil

    Function jc:BooleanUtil_S()
        If jinst = Null Then
            jinst = New BooleanUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BooleanUtil.jinit_BooleanUtil()
    End Method
    

    Function getInstance:BooleanUtil()
        Return BooleanUtil_S.jc().instance
    End Function
End Type

