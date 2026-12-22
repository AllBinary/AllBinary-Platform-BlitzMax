' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses AllBinaryGameLayer PlayerGameInputCompositeInterface PlayerGameInput StringUtil Rectangle PointFactory StaticViewPosition BasicArrayListD CanvasStrings Exception AllBinaryLayerManager Graphics

Type PlayerGameInputGameLayer Extends AllBinaryGameLayer Implements PlayerGameInputCompositeInterface
    Field playerGameInput_PlayerGameInputGameLayer_t:PlayerGameInput
    

    Method jinit_PlayerGameInputGameLayer:PlayerGameInputGameLayer(playerInputId:Int)
        Self.jinit_AllBinaryGameLayer(StringUtil_S.getInstance().EMPTY_STRING, New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().ZERO_ZERO, 0, 0), New StaticViewPosition.jinit_StaticViewPosition(0, 0, 0))
        Local jhaN72037:BasicArrayList = Self.getGameKeyEventList(); Self.playerGameInput_PlayerGameInputGameLayer_t = New PlayerGameInput.jinit_PlayerGameInput(jhaN72037, New BasicArrayListD.jinit_BasicArrayListD(), playerInputId)
        Local canvasStrings_l:CanvasStrings = CanvasStrings_S.getInstance()
        Self.logUtil_t.putF("Danger Danger Danger: Should Not Be Called Except For Testing Input", Self, canvasStrings_l.PAINT)
        Return Self
    End Method
    

    Method getPlayerGameInput:PlayerGameInput()
        Return Self.playerGameInput_PlayerGameInputGameLayer_t
    End Method
    

    Method initInputProcessors()
    End Method
    

    Method processInput(myManager:AllBinaryLayerManager)
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
End Type

Type PlayerGameInputGameLayer_S
    Global jinst:PlayerGameInputGameLayer_S

    Function jc:PlayerGameInputGameLayer_S()
        If jinst = Null Then
            jinst = New PlayerGameInputGameLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

