' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses PaintableInterface Exception AllBinaryLayerManager GameKeyEvent

Interface SpecialGameInputInterface Extends PaintableInterface
    Method up()
    Method down()
    Method right()
    Method left()
    Method strafeLeft()
    Method strafeRight()
    Method fire(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    Method special1(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    Method special2(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    Method special3(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    Method special4(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    Method special5(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
End Interface

Type SpecialGameInputInterface_S
    Global jinst:SpecialGameInputInterface_S

    Function jc:SpecialGameInputInterface_S()
        If jinst = Null Then
            jinst = New SpecialGameInputInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

