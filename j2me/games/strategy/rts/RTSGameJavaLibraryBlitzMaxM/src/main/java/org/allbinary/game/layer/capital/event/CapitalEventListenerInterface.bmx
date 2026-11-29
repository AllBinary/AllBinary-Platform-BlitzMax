' Generated Code Do Not Modify
' package org.allbinary.game.layer.capital.event
' juses EventListenerInterface CapitalEvent Exception

Interface CapitalEventListenerInterface Extends EventListenerInterface
    Method onCapitalChangeEvent(event:CapitalEvent)
End Interface

Type CapitalEventListenerInterface_S
    Global jinst:CapitalEventListenerInterface_S

    Function jc:CapitalEventListenerInterface_S()
        If jinst = Null Then
            jinst = New CapitalEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

