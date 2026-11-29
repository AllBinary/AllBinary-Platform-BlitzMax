' Generated Code Do Not Modify
' package org.allbinary.util
' juses BasicArrayList NullUtil IllegalArgumentException StringMaker

Type BasicArrayListS Extends BasicArrayList
    

    Method jinit_BasicArrayListS:BasicArrayListS(size:Int)
        Self.jinit_BasicArrayList(NullUtil_S.getInstance().NULL_OBJECT_ARRAY)
        If size < 0 Then
            Throw New IllegalArgumentException.jinit_IllegalArgumentException(New StringMaker.jinit_StringMaker().append("Init Size Exception: ").appendint(size).toString())
        End If
        Self.objectArray = New Object[size]
        Return Self
    End Method
End Type

Type BasicArrayListS_S
    Global jinst:BasicArrayListS_S

    Function jc:BasicArrayListS_S()
        If jinst = Null Then
            jinst = New BasicArrayListS_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

