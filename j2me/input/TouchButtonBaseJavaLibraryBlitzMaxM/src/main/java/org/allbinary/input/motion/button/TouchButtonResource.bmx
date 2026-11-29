' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses

Type TouchButtonResource Extends JObject
    Field RESOURCE:String
    Field HINT:String
    

    Method jinit_TouchButtonResource:TouchButtonResource(resource:String, hint:String)
        Self.RESOURCE = resource
        Self.HINT = hint
        Return Self
    End Method
End Type

Type TouchButtonResource_S
    Global jinst:TouchButtonResource_S

    Function jc:TouchButtonResource_S()
        If jinst = Null Then
            jinst = New TouchButtonResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

