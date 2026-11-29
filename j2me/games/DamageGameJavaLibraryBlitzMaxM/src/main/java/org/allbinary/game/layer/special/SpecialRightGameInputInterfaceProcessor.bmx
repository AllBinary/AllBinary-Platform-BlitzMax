' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputInterfaceProcessor SpecialGameInputInterface AllBinaryLayerManager GameKeyEvent Exception

Type SpecialRightGameInputInterfaceProcessor Extends SpecialGameInputInterfaceProcessor
    

    Method jinit_SpecialRightGameInputInterfaceProcessor:SpecialRightGameInputInterfaceProcessor(collidableDestroyableDamageableLayer:SpecialGameInputInterface)
        Self.jinit_SpecialGameInputInterfaceProcessor(collidableDestroyableDamageableLayer)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.specialGameInputInterface_t.right()
    End Method
End Type

Type SpecialRightGameInputInterfaceProcessor_S
    Global jinst:SpecialRightGameInputInterfaceProcessor_S

    Function jc:SpecialRightGameInputInterfaceProcessor_S()
        If jinst = Null Then
            jinst = New SpecialRightGameInputInterfaceProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

