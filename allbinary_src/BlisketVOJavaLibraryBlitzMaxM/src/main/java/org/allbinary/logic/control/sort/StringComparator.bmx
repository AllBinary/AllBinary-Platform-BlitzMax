' Generated Code Do Not Modify
' package org.allbinary.logic.control.sort
' juses Comparator

Type StringComparator Extends JObject Implements Comparator
    

    Method jinit_StringComparator:StringComparator()
        Return Self
    End Method
    

    Method compare:Int(anyType:Object, object2:Object)
        Local string__l:String = String(anyType)
        Local string2:String = String(object2)
        Return (string__l).Compare(string2)
    End Method
End Type

Type StringComparator_S
    Global jinst:StringComparator_S

    Function jc:StringComparator_S()
        If jinst = Null Then
            jinst = New StringComparator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

