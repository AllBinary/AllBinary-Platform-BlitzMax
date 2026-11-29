' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputInterfaceProcessor SpecialGameInputInterface AllBinaryLayerManager GameKeyEvent Exception

Type SpecialUpGameInputInterfaceProcessor Extends SpecialGameInputInterfaceProcessor
    

    Method jinit_SpecialUpGameInputInterfaceProcessor:SpecialUpGameInputInterfaceProcessor(collidableDestroyableDamageableLayer:SpecialGameInputInterface)
        Self.jinit_SpecialGameInputInterfaceProcessor(collidableDestroyableDamageableLayer)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.specialGameInputInterface_t.up()
    End Method
End Type

Type SpecialUpGameInputInterfaceProcessor_S
    Global jinst:SpecialUpGameInputInterfaceProcessor_S

    Function jc:SpecialUpGameInputInterfaceProcessor_S()
        If jinst = Null Then
            jinst = New SpecialUpGameInputInterfaceProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

