' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses AllBinaryTiledLayer

Type TiledLayerUtil Extends JObject

    Method jinit_TiledLayerUtil:TiledLayerUtil()
        Return Self
    End Method
    

    Method keepOnBorderdMapX:Int(terrainTiledLayer:AllBinaryTiledLayer, x:Int, width:Int, mapBorderBufferWidth:Int)
        Local newX:Int = x
        Local maxRight:Int = (terrainTiledLayer.getWidth() - width) - mapBorderBufferWidth
        If (x + width) > maxRight Then
            newX = maxRight
        End If
        If x < mapBorderBufferWidth Then
            newX = mapBorderBufferWidth
        End If
        Return newX
    End Method
    

    Method keepOnBorderdMapY:Int(terrainTiledLayer:AllBinaryTiledLayer, y:Int, height:Int, mapBorderBufferHeight:Int)
        Local newY:Int = y
        Local maxBottom:Int = (terrainTiledLayer.getHeight() - height) - mapBorderBufferHeight
        If (y + height) > maxBottom Then
            newY = maxBottom
        End If
        If y < mapBorderBufferHeight Then
            newY = mapBorderBufferHeight
        End If
        Return newY
    End Method
    

    Method keepOnMapX:Int(terrainTiledLayer:AllBinaryTiledLayer, x:Int, width:Int)
        Local newX:Int = x
        Local maxRight:Int = terrainTiledLayer.getWidth() - width
        If x >= maxRight Then
            newX = maxRight
        End If
        If x < 0 Then
            newX = 0
        End If
        Return newX
    End Method
    

    Method keepOnMapY:Int(terrainTiledLayer:AllBinaryTiledLayer, y:Int, height:Int)
        Local newY:Int = y
        Local maxBottom:Int = terrainTiledLayer.getHeight() - height
        If y >= maxBottom Then
            newY = maxBottom
        End If
        If y < 0 Then
            newY = 0
        End If
        Return newY
    End Method
End Type

Type TiledLayerUtil_S
    Global jinst:TiledLayerUtil_S
    Field instance:TiledLayerUtil

    Function jc:TiledLayerUtil_S()
        If jinst = Null Then
            jinst = New TiledLayerUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TiledLayerUtil.jinit_TiledLayerUtil()
    End Method
    

    Function getInstance:TiledLayerUtil()
        Return TiledLayerUtil_S.jc().instance
    End Function
End Type

