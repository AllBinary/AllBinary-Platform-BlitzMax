' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputInterfaceProcessor SpecialGameInputInterface AllBinaryLayerManager GameKeyEvent Exception

Type Special1GameInputInterfaceProcessor Extends SpecialGameInputInterfaceProcessor
    

    Method jinit_Special1GameInputInterfaceProcessor:Special1GameInputInterfaceProcessor(collidableDestroyableDamageableLayer:SpecialGameInputInterface)
        Self.jinit_SpecialGameInputInterfaceProcessor(collidableDestroyableDamageableLayer)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.specialGameInputInterface_t.special1(allbinaryLayerManager_l, gameKeyEvent_l)
    End Method
End Type

Type Special1GameInputInterfaceProcessor_S
    Global jinst:Special1GameInputInterfaceProcessor_S

    Function jc:Special1GameInputInterfaceProcessor_S()
        If jinst = Null Then
            jinst = New Special1GameInputInterfaceProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

