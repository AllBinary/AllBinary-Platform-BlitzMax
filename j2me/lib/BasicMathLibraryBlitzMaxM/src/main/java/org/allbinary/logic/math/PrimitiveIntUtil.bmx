' Generated Code Do Not Modify
' package org.allbinary.logic.math
' juses NullUtil

Type PrimitiveIntUtil Extends JObject
    

    Method jinit_PrimitiveIntUtil:PrimitiveIntUtil()
        Return Self
    End Method
End Type

Type PrimitiveIntUtil_S
    Global jinst:PrimitiveIntUtil_S

    Function jc:PrimitiveIntUtil_S()
        If jinst = Null Then
            jinst = New PrimitiveIntUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getArrayInstance:Int[]()
        Return NullUtil_S.getInstance().NULL_INT_ARRAY
    End Function
    

    Function getTwoDimensionalArrayInstance:Int[][]()
        Return NullUtil_S.getInstance().NULL_INT_ARRAY_ARRAY
    End Function
End Type

