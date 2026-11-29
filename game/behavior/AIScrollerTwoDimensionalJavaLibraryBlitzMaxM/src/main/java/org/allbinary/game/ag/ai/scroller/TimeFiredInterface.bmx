' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.scroller
' juses

Interface TimeFiredInterface
    Method getLastFireTime:Long()
End Interface

Type TimeFiredInterface_S
    Global jinst:TimeFiredInterface_S

    Function jc:TimeFiredInterface_S()
        If jinst = Null Then
            jinst = New TimeFiredInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

