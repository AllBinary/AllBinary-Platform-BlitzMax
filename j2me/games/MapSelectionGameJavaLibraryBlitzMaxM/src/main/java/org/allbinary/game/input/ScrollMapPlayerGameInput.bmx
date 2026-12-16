' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PlayerGameInput GameInputProcessor InputFactory BasicArrayList Features InputFeatureFactory BasicGeographicMap BasicArrayListD ScrollMapEvent AllBinaryTiledLayer ScrollMapEventHandler Exception DisplayInfoSingleton Graphics Canvas ScrollMapUpGameInputProcessor ScrollMapDownGameInputProcessor ScrollMapRightGameInputProcessor ScrollMapLeftGameInputProcessor GameInputProcessorUtil AllBinaryGameLayerManager GameKeyEvent AllBinaryLayerManager

Type ScrollMapPlayerGameInput Extends PlayerGameInput
    Field inputProcessorArray:GameInputProcessor[]
    Field border_ScrollMapPlayerGameInput:Int
    Field inputList_ScrollMapPlayerGameInput:BasicArrayList
    Field isSingleKeyProcessing:Int
    Field geographicMapInterface_ScrollMapPlayerGameInput:BasicGeographicMap
    Field maxBottom_ScrollMapPlayerGameInput:Int
    Field maxRight_ScrollMapPlayerGameInput:Int
    Field scrollMapEvent_ScrollMapPlayerGameInput_t:ScrollMapEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ScrollMapPlayerGameInput()
        Self.inputProcessorArray = New GameInputProcessor[InputFactory_S.getInstance().MAX]
        Self.border_ScrollMapPlayerGameInput = 150
        Self.isSingleKeyProcessing = Features_S.getInstance().isFeature(InputFeatureFactory_S.getInstance().SINGLE_KEY_REPEAT_PRESS) Or Features_S.getInstance().isFeature(InputFeatureFactory_S.getInstance().SINGLE_KEY_PRESS)
        Self.scrollMapEvent_ScrollMapPlayerGameInput_t = New ScrollMapEvent.jinit_ScrollMapEvent(Self)
    End Method
    

    Method jinit_ScrollMapPlayerGameInput:ScrollMapPlayerGameInput(geographicMapInterface:BasicGeographicMap, list:BasicArrayList, playerInputId:Int)
        Self.jinit_PlayerGameInput(list, New BasicArrayListD.jinit_BasicArrayListD(), playerInputId)
        Self.jfields_ScrollMapPlayerGameInput()
        Self.initInputProcessors()
        Self.geographicMapInterface_ScrollMapPlayerGameInput = geographicMapInterface
        Self.inputList_ScrollMapPlayerGameInput = list
        Self.init()
        Return Self
    End Method
    

    Method move(dx:Int, dy:Int)
        Local terrainTiledLayer:AllBinaryTiledLayer = Self.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer()
        terrainTiledLayer.moveDXY(-dx, -dy)
        Self.scrollMapEvent_ScrollMapPlayerGameInput_t.setDxDy(-dx, -dy)
        ScrollMapEventHandler_S.getInstance().fireEvent(Self.scrollMapEvent_ScrollMapPlayerGameInput_t)
    End Method
    

    Method init()
        Self.maxBottom_ScrollMapPlayerGameInput = Self.getSpecialHeight()
        Self.maxRight_ScrollMapPlayerGameInput = Self.getSpecialWidth()
    End Method
    

    Method scrollMiddleX()
        Local terrainTiledLayer:AllBinaryTiledLayer = Self.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton(DisplayInfoSingleton_S.getInstance())
        Self.move(-terrainTiledLayer.getXP(), 0)
        If terrainTiledLayer.getWidth() < displayInfo.getLastWidth() Then
            Local diffX:Int = ((displayInfo.getLastWidth() - terrainTiledLayer.getWidth()) Sar 1)
            Self.move(-diffX, 0)
        Else
            Local diffX:Int = ((terrainTiledLayer.getWidth() - displayInfo.getLastWidth()) Sar 1)
            Self.move(diffX, 0)
        End If
    End Method
    

    Method scrollY(anchor:Int)
        Local terrainTiledLayer:AllBinaryTiledLayer = Self.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton(DisplayInfoSingleton_S.getInstance())
        If anchor = Graphics_S.jc().TOP Then
            Self.logUtil_t.putF("Top", Self, "scrollY")
        ElseIf anchor = Graphics_S.jc().BOTTOM Then
            Self.logUtil_t.putF("Bottom", Self, "scrollY")
            Local diffY:Int = (terrainTiledLayer.getHeight() - displayInfo.getLastHeight())
            Self.move(0, diffY)
        ElseIf anchor = Graphics_S.jc().VCENTER Then
            Self.logUtil_t.putF("Center", Self, "scrollY")
            Local diffY:Int = (terrainTiledLayer.getHeight() - displayInfo.getLastHeight()) / 2
            Self.move(0, diffY)
        Else
            Throw New Exception.jinit_Exception("No Such Anchor Supported")
        End If
    End Method
    

    Method up()
        Local y:Int = Self.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getYP() - 10
        If Self.keepOnMapMinY(y) Then
            Self.move(0, -10)
        End If
    End Method
    

    Method down()
        Local y:Int = -Self.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getYP() + 10
        If Self.keepOnMapMaxY(y) Then
            Self.move(0, 10)
        End If
    End Method
    

    Method right()
        Local x:Int = Self.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getYP() + 10
        If Self.keepOnMapMinX(x) Then
            Self.move(10, 0)
        End If
    End Method
    

    Method left()
        Local x:Int = -Self.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getYP() - 10
        If Self.keepOnMapMaxX(x) Then
            Self.move(-10, 0)
        End If
    End Method
    

    Method initInputProcessors()
        Self.inputProcessorArray[Canvas_S.jc().UP] = New ScrollMapUpGameInputProcessor.jinit_ScrollMapUpGameInputProcessor(Self)
        Self.inputProcessorArray[Canvas_S.jc().DOWN] = New ScrollMapDownGameInputProcessor.jinit_ScrollMapDownGameInputProcessor(Self)
        Self.inputProcessorArray[Canvas_S.jc().KEY_NUM9] = New ScrollMapRightGameInputProcessor.jinit_ScrollMapRightGameInputProcessor(Self)
        Self.inputProcessorArray[Canvas_S.jc().KEY_NUM7] = New ScrollMapLeftGameInputProcessor.jinit_ScrollMapLeftGameInputProcessor(Self)
        GameInputProcessorUtil_S.init(Self.inputProcessorArray)
    End Method
    

    Method processInputKey(key:Int)
        Self.inputProcessorArray[key].processEvent(AllBinaryGameLayerManager_S.getNullInstance(), GameKeyEvent_S.jc().NONE)
    End Method
    

    Method processInput(layerManager:AllBinaryLayerManager)
        Try
            Local size:Int = Self.inputList_ScrollMapPlayerGameInput.size()
            Local key:Int = 0
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local gameKeyEvent_l:GameKeyEvent = GameKeyEvent(Self.inputList_ScrollMapPlayerGameInput.get(index))
                key = gameKeyEvent_l.getKey()
                Self.processInputKey(key)
                    index :+ 1
                Wend
            End If
            If Self.isSingleKeyProcessing Then
                Self.clear()
            Else
                Self.update()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.gameInputStrings_t.PROCESS_INPUT, e)
        End Try
    End Method
    

    Method getSpecialHeight:Int()
        Local terrainTiledLayer:AllBinaryTiledLayer = Self.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton(DisplayInfoSingleton_S.getInstance())
        If terrainTiledLayer.getHeight() > displayInfo.getLastHeight() Then
            Return (terrainTiledLayer.getHeight() - displayInfo.getLastHeight())
        Else
            Return ((displayInfo.getLastHeight() - terrainTiledLayer.getHeight()) + terrainTiledLayer.getCellHeight())
        End If
        Return 0
    End Method
    

    Method getSpecialWidth:Int()
        Local terrainTiledLayer:AllBinaryTiledLayer = Self.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton(DisplayInfoSingleton_S.getInstance())
        If terrainTiledLayer.getWidth() > displayInfo.getLastWidth() Then
            Return (terrainTiledLayer.getWidth() - displayInfo.getLastWidth())
        Else
            Return ((displayInfo.getLastWidth() - terrainTiledLayer.getWidth()) + terrainTiledLayer.getCellWidth())
        End If
        Return 0
    End Method
    

    Method keepOnMapMaxY:Int(newY:Int)
        Local y:Int = Self.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getYP()
        If y > (Self.maxBottom_ScrollMapPlayerGameInput + Self.border_ScrollMapPlayerGameInput) Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method keepOnMapMinY:Int(newY:Int)
        Local y:Int = Self.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getYP()
        If y < -Self.border_ScrollMapPlayerGameInput Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method keepOnMapMaxX:Int(newX:Int)
        Local x:Int = Self.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getXP()
        If x < (-Self.maxRight_ScrollMapPlayerGameInput - Self.border_ScrollMapPlayerGameInput) Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method keepOnMapMinX:Int(newX:Int)
        Local x:Int = Self.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getXP()
        If x > Self.border_ScrollMapPlayerGameInput Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
End Type

Type ScrollMapPlayerGameInput_S
    Global jinst:ScrollMapPlayerGameInput_S

    Function jc:ScrollMapPlayerGameInput_S()
        If jinst = Null Then
            jinst = New ScrollMapPlayerGameInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

