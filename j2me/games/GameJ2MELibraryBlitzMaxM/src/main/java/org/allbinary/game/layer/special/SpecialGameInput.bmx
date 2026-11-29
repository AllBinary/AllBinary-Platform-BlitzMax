' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses SpecialGameInputInterface Exception AllBinaryLayerManager GameKeyEvent Graphics

Type SpecialGameInput Extends JObject Implements SpecialGameInputInterface

    Method jinit_SpecialGameInput:SpecialGameInput()
        Return Self
    End Method
    

    Method up()
    End Method
    

    Method down()
    End Method
    

    Method right()
    End Method
    

    Method left()
    End Method
    

    Method strafeLeft()
    End Method
    

    Method strafeRight()
    End Method
    

    Method fire(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method special1(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method special2(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method special3(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method special4(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method special5(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
End Type

Type SpecialGameInput_S
    Global jinst:SpecialGameInput_S

    Function jc:SpecialGameInput_S()
        If jinst = Null Then
            jinst = New SpecialGameInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

