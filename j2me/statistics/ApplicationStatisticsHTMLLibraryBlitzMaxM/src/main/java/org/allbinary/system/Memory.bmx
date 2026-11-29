' Generated Code Do Not Modify
' package org.allbinary.system
' juses StringUtil

Type Memory Extends JObject

    Method jinit_Memory:Memory()
        Return Self
    End Method
End Type

Type Memory_S
    Global jinst:Memory_S

    Function jc:Memory_S()
        If jinst = Null Then
            jinst = New Memory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInfo:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Function
End Type

