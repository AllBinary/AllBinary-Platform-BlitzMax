' Generated Code Do Not Modify
' package org.allbinary.logic.math
' juses

Type PrimitiveFloatUtil Extends JObject
    

    Method jinit_PrimitiveFloatUtil:PrimitiveFloatUtil()
        Return Self
    End Method
End Type

Type PrimitiveFloatUtil_S
    Global jinst:PrimitiveFloatUtil_S

    Function jc:PrimitiveFloatUtil_S()
        If jinst = Null Then
            jinst = New PrimitiveFloatUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getArrayInstance:Float[]()
        Return New Float[0]
    End Function
End Type

