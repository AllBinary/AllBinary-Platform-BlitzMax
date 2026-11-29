' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputInterfaceProcessor SpecialGameInputInterface AllBinaryLayerManager GameKeyEvent Exception

Type SpecialStrafeRightGameInputInterfaceProcessor Extends SpecialGameInputInterfaceProcessor
    

    Method jinit_SpecialStrafeRightGameInputInterfaceProcessor:SpecialStrafeRightGameInputInterfaceProcessor(collidableDestroyableDamageableLayer:SpecialGameInputInterface)
        Self.jinit_SpecialGameInputInterfaceProcessor(collidableDestroyableDamageableLayer)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.specialGameInputInterface_t.strafeRight()
    End Method
End Type

Type SpecialStrafeRightGameInputInterfaceProcessor_S
    Global jinst:SpecialStrafeRightGameInputInterfaceProcessor_S

    Function jc:SpecialStrafeRightGameInputInterfaceProcessor_S()
        If jinst = Null Then
            jinst = New SpecialStrafeRightGameInputInterfaceProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

