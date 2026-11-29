' Generated Code Do Not Modify
' package org.allbinary.device
' juses GL10 Exception

Type LoadTextures Extends JObject

    Method jinit_LoadTextures:LoadTextures()
        Return Self
    End Method
    

    Method load(gl:GL10)
    End Method
End Type

Type LoadTextures_S
    Global jinst:LoadTextures_S

    Function jc:LoadTextures_S()
        If jinst = Null Then
            jinst = New LoadTextures_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

