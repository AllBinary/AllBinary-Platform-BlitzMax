' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses AllBinaryLayerManager NullUtil BasicColorFactory GameInfo SmallIntegerSingletonFactory JInteger BasicColor NullPlayerGameInputComposite PlayerGameInputCompositeInterface ItemColorFactory LayerProcessor BasicArrayList

Type AllBinaryGameLayerManager Extends AllBinaryLayerManager
    Field backgroundBasicColor_AllBinaryGameLayerManager:BasicColor
    Field foregroundBasicColor_AllBinaryGameLayerManager:BasicColor
    Field gameInfo_AllBinaryGameLayerManager_t:GameInfo
    Field playerGameInputCompositeInterface_AllBinaryGameLayerManager_t:PlayerGameInputCompositeInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryGameLayerManager()
        Self.playerGameInputCompositeInterface_AllBinaryGameLayerManager_t = NullPlayerGameInputComposite_S.jc().NULL_PLAYER_GAME_INPUT_COMPOSITE
    End Method
    

    Method jinit_AllBinaryGameLayerManager:AllBinaryGameLayerManager(backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor, gameInfo_l:GameInfo)
        Self.jinit_AllBinaryLayerManager()
        Self.jfields_AllBinaryGameLayerManager()
        Self.backgroundBasicColor_AllBinaryGameLayerManager = backgroundBasicColor
        Self.foregroundBasicColor_AllBinaryGameLayerManager = foregroundBasicColor
        Local itemColorFactory_l:ItemColorFactory = ItemColorFactory_S.getInstance()
        itemColorFactory_l.INVERT_PAINT = Self.backgroundBasicColor_AllBinaryGameLayerManager.intValue()
        itemColorFactory_l.PAINT = Self.foregroundBasicColor_AllBinaryGameLayerManager.intValue()
        Self.gameInfo_AllBinaryGameLayerManager_t = gameInfo_l
        Return Self
    End Method
    

    Method getLayerManager:AllBinaryLayerManager()
        Return Self
    End Method
    

    Method init()
    End Method
    

    Method getBackgroundBasicColor:BasicColor()
        Return Self.backgroundBasicColor_AllBinaryGameLayerManager
    End Method
    

    Method setBackgroundBasicColor(backgroundBasicColor:BasicColor)
        Self.backgroundBasicColor_AllBinaryGameLayerManager = backgroundBasicColor
        ItemColorFactory_S.getInstance().INVERT_PAINT = Self.backgroundBasicColor_AllBinaryGameLayerManager.intValue()
    End Method
    

    Method getForegroundBasicColor:BasicColor()
        Return Self.foregroundBasicColor_AllBinaryGameLayerManager
    End Method
    

    Method setForegroundBasicColor(foregroundBasicColor:BasicColor)
        Self.foregroundBasicColor_AllBinaryGameLayerManager = foregroundBasicColor
        ItemColorFactory_S.getInstance().PAINT = Self.foregroundBasicColor_AllBinaryGameLayerManager.intValue()
    End Method
    

    Method getGameInfo:GameInfo()
        Return Self.gameInfo_AllBinaryGameLayerManager_t
    End Method
    

    Method setGameInfo(gameInfo_l:GameInfo)
        Self.gameInfo_AllBinaryGameLayerManager_t = gameInfo_l
    End Method
    

    Method setLayerProcessorList(list:BasicArrayList)
        Local layerProcessorInterfaceArray:LayerProcessor[] = New LayerProcessor[list.size()]
        Local size:Int = layerProcessorInterfaceArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            layerProcessorInterfaceArray[index] = LayerProcessor(list.objectArray[index])
                index :+ 1
            Wend
        End If
        Self.setLayerProcessorArray(layerProcessorInterfaceArray)
    End Method
    

    Method setPlayerGameInputCompositeInterface(playerGameInputCompositeInterface_l:PlayerGameInputCompositeInterface)
        Self.playerGameInputCompositeInterface_AllBinaryGameLayerManager_t = playerGameInputCompositeInterface_l
    End Method
    

    Method getPlayerGameInputCompositeInterface:PlayerGameInputCompositeInterface()
        Return Self.playerGameInputCompositeInterface_AllBinaryGameLayerManager_t
    End Method
End Type

Type AllBinaryGameLayerManager_S
    Global jinst:AllBinaryGameLayerManager_S
    Field NULL_ALLBINARY_LAYER_MANAGER:Object
    Field ID:JInteger

    Function jc:AllBinaryGameLayerManager_S()
        If jinst = Null Then
            jinst = New AllBinaryGameLayerManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_ALLBINARY_LAYER_MANAGER = NullUtil_S.getInstance().NULL_OBJECT
        Self.ID = SmallIntegerSingletonFactory_S.getInstance().getAt(22)
    End Method
    

    Function getNullInstance:AllBinaryGameLayerManager()
        If AllBinaryGameLayerManager_S.jc().NULL_ALLBINARY_LAYER_MANAGER = NullUtil_S.getInstance().NULL_OBJECT Then
            Local jhaN70027:BasicColor = BasicColorFactory_S.getInstance().BLACK; AllBinaryGameLayerManager_S.jc().NULL_ALLBINARY_LAYER_MANAGER = New AllBinaryGameLayerManager.jinit_AllBinaryGameLayerManager(jhaN70027, BasicColorFactory_S.getInstance().WHITE, GameInfo_S.jc().NONE)
        End If
        Return AllBinaryGameLayerManager(AllBinaryGameLayerManager_S.jc().NULL_ALLBINARY_LAYER_MANAGER)
    End Function
End Type

