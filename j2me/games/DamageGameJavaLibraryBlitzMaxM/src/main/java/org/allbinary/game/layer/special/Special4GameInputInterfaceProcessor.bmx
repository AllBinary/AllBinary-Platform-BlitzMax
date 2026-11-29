' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputInterfaceProcessor SpecialGameInputInterface AllBinaryLayerManager GameKeyEvent Exception

Type Special4GameInputInterfaceProcessor Extends SpecialGameInputInterfaceProcessor
    

    Method jinit_Special4GameInputInterfaceProcessor:Special4GameInputInterfaceProcessor(collidableDestroyableDamageableLayer:SpecialGameInputInterface)
        Self.jinit_SpecialGameInputInterfaceProcessor(collidableDestroyableDamageableLayer)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.specialGameInputInterface_t.special4(allbinaryLayerManager_l, gameKeyEvent_l)
    End Method
End Type

Type Special4GameInputInterfaceProcessor_S
    Global jinst:Special4GameInputInterfaceProcessor_S

    Function jc:Special4GameInputInterfaceProcessor_S()
        If jinst = Null Then
            jinst = New Special4GameInputInterfaceProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

