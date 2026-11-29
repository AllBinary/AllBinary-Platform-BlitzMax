' Generated Code Do Not Modify
' package org.allbinary.game.rts.technology.event
' juses EventListenerInterface AllBinaryEventObject

Interface TechEventListenerInterface Extends EventListenerInterface
    Method onTechEvent(event:AllBinaryEventObject)
End Interface

Type TechEventListenerInterface_S
    Global jinst:TechEventListenerInterface_S

    Function jc:TechEventListenerInterface_S()
        If jinst = Null Then
            jinst = New TechEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

