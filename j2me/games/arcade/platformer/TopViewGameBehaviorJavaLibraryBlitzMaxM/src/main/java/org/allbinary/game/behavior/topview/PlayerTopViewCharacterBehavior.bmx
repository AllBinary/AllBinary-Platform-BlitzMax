' Generated Code Do Not Modify
' package org.allbinary.game.behavior.topview
' juses TopViewCharacterBehavior LogUtil TrackingEventHandler TrackingEventCircularStaticPool AllBinaryLayer Direction BasicGeographicMap GeographicMapCellPosition Exception BasicGeographicMapUtil DisplayInfoSingleton AllBinaryTiledLayer

Type PlayerTopViewCharacterBehavior Extends TopViewCharacterBehavior
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlayerTopViewCharacterBehavior()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_PlayerTopViewCharacterBehavior:PlayerTopViewCharacterBehavior()
        Self.jinit_TopViewCharacterBehavior()
        Self.jfields_PlayerTopViewCharacterBehavior()
        Return Self
    End Method
    

    Method terrainEvent(layer:AllBinaryLayer, direction_l:Direction, x:Int, y:Int, geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellPosition_l:GeographicMapCellPosition)
        TrackingEventHandler_S.getInstance().fireEvent(TrackingEventCircularStaticPool_S.getInstance().getNextInstance(layer))
    End Method
    

    Method terrainMove(layer:AllBinaryLayer, geographicMapInterfaceArray:BasicGeographicMap[], x:Int, y:Int)
        Local basicGeographicMapUtil_l:BasicGeographicMapUtil = BasicGeographicMapUtil(BasicGeographicMapUtil_S.getInstance())
        basicGeographicMapUtil_l.setPosition(geographicMapInterfaceArray, x, y)
    End Method
    

    Method moveIfOnScreen(layer:AllBinaryLayer, ax:Int, ay:Int)
    End Method
    

    Method isTiledLayerMoveable:Int(terrainTiledLayer:AllBinaryTiledLayer, x:Int, y:Int)
        Return ((((terrainTiledLayer.getXP() + DisplayInfoSingleton_S.getInstance().getLastWidth()) < terrainTiledLayer.getWidth()) Or (x < 0)) And ((terrainTiledLayer.getXP() > 0) Or (x > 0)))
    End Method
End Type

Type PlayerTopViewCharacterBehavior_S
    Global jinst:PlayerTopViewCharacterBehavior_S

    Function jc:PlayerTopViewCharacterBehavior_S()
        If jinst = Null Then
            jinst = New PlayerTopViewCharacterBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

