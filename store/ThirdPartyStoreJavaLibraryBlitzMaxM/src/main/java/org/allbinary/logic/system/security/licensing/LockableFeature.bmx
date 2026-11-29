' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses

Type LockableFeature Extends JObject
    Field name_LockableFeature:String
    

    Method jinit_LockableFeature:LockableFeature(name:String)
        Self.name_LockableFeature = name
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_LockableFeature
    End Method
End Type

Type LockableFeature_S
    Global jinst:LockableFeature_S

    Function jc:LockableFeature_S()
        If jinst = Null Then
            jinst = New LockableFeature_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

