' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputInterfaceProcessor SpecialGameInputInterface AllBinaryLayerManager GameKeyEvent Exception

Type Special2GameInputInterfaceProcessor Extends SpecialGameInputInterfaceProcessor
    

    Method jinit_Special2GameInputInterfaceProcessor:Special2GameInputInterfaceProcessor(collidableDestroyableDamageableLayer:SpecialGameInputInterface)
        Self.jinit_SpecialGameInputInterfaceProcessor(collidableDestroyableDamageableLayer)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.specialGameInputInterface_t.special2(allbinaryLayerManager_l, gameKeyEvent_l)
    End Method
End Type

Type Special2GameInputInterfaceProcessor_S
    Global jinst:Special2GameInputInterfaceProcessor_S

    Function jc:Special2GameInputInterfaceProcessor_S()
        If jinst = Null Then
            jinst = New Special2GameInputInterfaceProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

