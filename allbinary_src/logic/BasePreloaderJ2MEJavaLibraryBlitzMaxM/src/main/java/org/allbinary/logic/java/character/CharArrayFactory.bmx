' Generated Code Do Not Modify
' package org.allbinary.logic.java.character
' juses

Type CharArrayFactory Extends JObject
    Field zeroCharArray_CharArrayFactory:Int[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CharArrayFactory()
        Self.zeroCharArray_CharArrayFactory = New Int[0]
    End Method

    Method jinit_CharArrayFactory:CharArrayFactory()
        Self.jfields_CharArrayFactory()
        Return Self
    End Method
    

    Method getZeroCharArray:Int[]()
        Return Self.zeroCharArray_CharArrayFactory
    End Method
End Type

Type CharArrayFactory_S
    Global jinst:CharArrayFactory_S
    Field instance:CharArrayFactory

    Function jc:CharArrayFactory_S()
        If jinst = Null Then
            jinst = New CharArrayFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CharArrayFactory.jinit_CharArrayFactory()
    End Method
    

    Function getInstance:CharArrayFactory()
        Return CharArrayFactory_S.jc().instance
    End Function
End Type

