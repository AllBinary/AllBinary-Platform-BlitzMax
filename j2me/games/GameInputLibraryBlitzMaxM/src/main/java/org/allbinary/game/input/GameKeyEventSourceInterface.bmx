' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses

Interface GameKeyEventSourceInterface
    Method getSourceId:Int()
End Interface

Type GameKeyEventSourceInterface_S
    Global jinst:GameKeyEventSourceInterface_S

    Function jc:GameKeyEventSourceInterface_S()
        If jinst = Null Then
            jinst = New GameKeyEventSourceInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

