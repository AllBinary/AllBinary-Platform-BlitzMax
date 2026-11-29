' Generated Code Do Not Modify
' package org.allbinary.globals
' juses

Type MESSAGES Extends JObject
    

    Method jinit_MESSAGES:MESSAGES()
        Return Self
    End Method
End Type

Type MESSAGES_S
    Global jinst:MESSAGES_S
    Field CONTACTADMIN:String

    Function jc:MESSAGES_S()
        If jinst = Null Then
            jinst = New MESSAGES_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CONTACTADMIN = "Please contact the administrator."
    End Method
End Type

