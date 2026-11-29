' Generated Code Do Not Modify
' package org.allbinary.game.combat.destroy.event
' juses AllBinaryEventObjectFactoryInterface AllBinaryGameCanvas DestroyedEvent AllBinaryEventObject

Type DestroyEventFactory Extends JObject Implements AllBinaryEventObjectFactoryInterface
    Field combatGameCanvas_DestroyEventFactory:AllBinaryGameCanvas
    

    Method jinit_DestroyEventFactory:DestroyEventFactory(combatGameCanvas:AllBinaryGameCanvas)
        Self.combatGameCanvas_DestroyEventFactory = combatGameCanvas
        Return Self
    End Method
    

    Method getInstance:AllBinaryEventObject()
        Return New DestroyedEvent.jinit_DestroyedEvent(Self.combatGameCanvas_DestroyEventFactory)
    End Method
End Type

Type DestroyEventFactory_S
    Global jinst:DestroyEventFactory_S

    Function jc:DestroyEventFactory_S()
        If jinst = Null Then
            jinst = New DestroyEventFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

