' Generated Code Do Not Modify
' package org.allbinary.init
' juses InitInterface CommonStrings Exception

Type Init Extends JObject Implements InitInterface
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Init()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_Init:Init()
        Self.jfields_Init()
        Return Self
    End Method
    

    Method init()
    End Method
End Type

Type Init_S
    Global jinst:Init_S

    Function jc:Init_S()
        If jinst = Null Then
            jinst = New Init_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

