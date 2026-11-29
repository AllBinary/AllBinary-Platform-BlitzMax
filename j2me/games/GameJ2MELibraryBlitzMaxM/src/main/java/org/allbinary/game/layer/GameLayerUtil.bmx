' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses DisplayInfoSingleton ViewPositionBase AllBinaryLayer

Type GameLayerUtil Extends JObject
    

    Method jinit_GameLayerUtil:GameLayerUtil()
        Return Self
    End Method
End Type

Type GameLayerUtil_S
    Global jinst:GameLayerUtil_S

    Function jc:GameLayerUtil_S()
        If jinst = Null Then
            jinst = New GameLayerUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function isOnScreen:Int(layer:AllBinaryLayer)
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Local viewPosition:ViewPositionBase = layer.getViewPosition()
        Return GameLayerUtil_S.isInside(viewPosition.getX(), viewPosition.getY(), viewPosition.getX2(), viewPosition.getY2(), 0, 0, displayInfo.getLastWidth(), displayInfo.getLastHeight())
    End Function
    

    Function isInside:Int(rectX1:Int, rectY1:Int, rectX2:Int, rectY2:Int, rect2X1:Int, rect2Y1:Int, rect2X2:Int, rect2Y2:Int)
        If (((rectX1 > rect2X1) And (rectX2 < rect2X2)) And (rectY1 > rect2Y1)) And (rectY2 < rect2Y2) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Function
End Type

