' Generated Code Do Not Modify
' package org.allbinary.thread
' juses

Type SynchObject Extends JObject

    Method jinit_SynchObject:SynchObject()
        Return Self
    End Method
End Type

Type SynchObject_S
    Global jinst:SynchObject_S

    Function jc:SynchObject_S()
        If jinst = Null Then
            jinst = New SynchObject_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

