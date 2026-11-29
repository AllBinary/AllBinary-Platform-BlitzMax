' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputInterfaceProcessor SpecialGameInputInterface AllBinaryLayerManager GameKeyEvent Exception

Type SpecialLeftGameInputInterfaceProcessor Extends SpecialGameInputInterfaceProcessor
    

    Method jinit_SpecialLeftGameInputInterfaceProcessor:SpecialLeftGameInputInterfaceProcessor(collidableDestroyableDamageableLayer:SpecialGameInputInterface)
        Self.jinit_SpecialGameInputInterfaceProcessor(collidableDestroyableDamageableLayer)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.specialGameInputInterface_t.left()
    End Method
End Type

Type SpecialLeftGameInputInterfaceProcessor_S
    Global jinst:SpecialLeftGameInputInterfaceProcessor_S

    Function jc:SpecialLeftGameInputInterfaceProcessor_S()
        If jinst = Null Then
            jinst = New SpecialLeftGameInputInterfaceProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

