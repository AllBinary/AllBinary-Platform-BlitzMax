' Generated Code Do Not Modify
' package org.allbinary.logic.math.permutations
' juses Comparable TsUtil

Type ComparableObject Extends JObject Implements Comparable

    Method jinit_ComparableObject:ComparableObject()
        Return Self
    End Method
    

    Method compareTo:Int(anyType:Object)
        If TsUtil_S.getInstance().hashCode(Self) < TsUtil_S.getInstance().hashCode(anyType) Then
            Return -1
        ElseIf TsUtil_S.getInstance().hashCode(Self) > TsUtil_S.getInstance().hashCode(anyType) Then
            Return 1
        End If
        Return 0
    End Method
End Type

Type ComparableObject_S
    Global jinst:ComparableObject_S

    Function jc:ComparableObject_S()
        If jinst = Null Then
            jinst = New ComparableObject_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

