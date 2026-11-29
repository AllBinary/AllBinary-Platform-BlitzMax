' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses

Type MultipassState Extends JObject
    Field step_:Int
    Field iteration:Int
    Field iteration2:Int

    Method jinit_MultipassState:MultipassState()
        Return Self
    End Method
End Type

Type MultipassState_S
    Global jinst:MultipassState_S

    Function jc:MultipassState_S()
        If jinst = Null Then
            jinst = New MultipassState_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

