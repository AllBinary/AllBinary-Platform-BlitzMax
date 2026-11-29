' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputInterfaceProcessor SpecialGameInputInterface AllBinaryLayerManager GameKeyEvent Exception

Type Special5GameInputInterfaceProcessor Extends SpecialGameInputInterfaceProcessor
    

    Method jinit_Special5GameInputInterfaceProcessor:Special5GameInputInterfaceProcessor(collidableDestroyableDamageableLayer:SpecialGameInputInterface)
        Self.jinit_SpecialGameInputInterfaceProcessor(collidableDestroyableDamageableLayer)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.specialGameInputInterface_t.special5(allbinaryLayerManager_l, gameKeyEvent_l)
    End Method
End Type

Type Special5GameInputInterfaceProcessor_S
    Global jinst:Special5GameInputInterfaceProcessor_S

    Function jc:Special5GameInputInterfaceProcessor_S()
        If jinst = Null Then
            jinst = New Special5GameInputInterfaceProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

