' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputInterfaceProcessor SpecialGameInputInterface AllBinaryLayerManager GameKeyEvent Exception

Type SpecialStrafeLeftGameInputInterfaceProcessor Extends SpecialGameInputInterfaceProcessor
    

    Method jinit_SpecialStrafeLeftGameInputInterfaceProcessor:SpecialStrafeLeftGameInputInterfaceProcessor(collidableDestroyableDamageableLayer:SpecialGameInputInterface)
        Self.jinit_SpecialGameInputInterfaceProcessor(collidableDestroyableDamageableLayer)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.specialGameInputInterface_t.strafeLeft()
    End Method
End Type

Type SpecialStrafeLeftGameInputInterfaceProcessor_S
    Global jinst:SpecialStrafeLeftGameInputInterfaceProcessor_S

    Function jc:SpecialStrafeLeftGameInputInterfaceProcessor_S()
        If jinst = Null Then
            jinst = New SpecialStrafeLeftGameInputInterfaceProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

