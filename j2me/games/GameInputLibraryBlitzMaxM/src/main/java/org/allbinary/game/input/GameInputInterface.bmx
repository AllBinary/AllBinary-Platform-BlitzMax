' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses NamedInterface AllBinaryLayerManager Exception

Interface GameInputInterface Extends NamedInterface
    Method processInput(layerManager:AllBinaryLayerManager)
    Method initInputProcessors()
End Interface

Type GameInputInterface_S
    Global jinst:GameInputInterface_S

    Function jc:GameInputInterface_S()
        If jinst = Null Then
            jinst = New GameInputInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

