' Generated Code Do Not Modify
' package org.allbinary.game.tick
' juses NamedInterface AllBinaryLayerManager Exception

Interface TickableInterface Extends NamedInterface
    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
End Interface

Type TickableInterface_S
    Global jinst:TickableInterface_S

    Function jc:TickableInterface_S()
        If jinst = Null Then
            jinst = New TickableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

