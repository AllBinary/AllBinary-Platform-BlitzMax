' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputInterfaceProcessor SpecialGameInputInterface AllBinaryLayerManager GameKeyEvent Exception

Type SpecialFireGameInputInterfaceProcessor Extends SpecialGameInputInterfaceProcessor
    

    Method jinit_SpecialFireGameInputInterfaceProcessor:SpecialFireGameInputInterfaceProcessor(collidableDestroyableDamageableLayer:SpecialGameInputInterface)
        Self.jinit_SpecialGameInputInterfaceProcessor(collidableDestroyableDamageableLayer)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.specialGameInputInterface_t.fire(allbinaryLayerManager_l, gameKeyEvent_l)
    End Method
End Type

Type SpecialFireGameInputInterfaceProcessor_S
    Global jinst:SpecialFireGameInputInterfaceProcessor_S

    Function jc:SpecialFireGameInputInterfaceProcessor_S()
        If jinst = Null Then
            jinst = New SpecialFireGameInputInterfaceProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

