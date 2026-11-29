' Generated Code Do Not Modify
' package org.allbinary.game.combat.canvas
' juses AllBinaryGameCanvas BasicLayerProcessor CommandListener AllBinaryGameLayerManager HighScoresFactoryInterface BasicBuildGameInitializerFactory Exception DestroyEventCircularStaticPool ProgressCanvasFactory AbeClientInformationInterface DestroyedLayerProcessor Features GameFeatureFactory DropLayerProcessor GroupLayerManagerListener DestroyedEventHandler

Type CombatGameCanvas Extends AllBinaryGameCanvas
    

    Method jinit_CombatGameCanvas:CombatGameCanvas(cmdListener:CommandListener, gameLayerManager:AllBinaryGameLayerManager, highScoresFactoryInterface_l:HighScoresFactoryInterface, gameInitializationInterfaceFactoryInterface:BasicBuildGameInitializerFactory, buffered:Int)
        Self.jinit_AllBinaryGameCanvas(cmdListener, gameLayerManager, highScoresFactoryInterface_l, gameInitializationInterfaceFactoryInterface, buffered)
        Return Self
    End Method
    

    Method CombatGameCanvas_init()
        DestroyEventCircularStaticPool_S.getInstance().init(Self)
        ProgressCanvasFactory_S.getInstance().addNormalPortion(50, "Destroy Events")
    End Method
    

    Method initApp(abeClientInformation:AbeClientInformationInterface)
        Self.CombatGameCanvas_init()
        Super.initApp(abeClientInformation)
    End Method
    

    Method initConfigurablePortion(portion:Int)
        DestroyedLayerProcessor_S.init()
        ProgressCanvasFactory_S.getInstance().addNormalPortion(portion, "Basic Processors")
        Local features_l:Features = Features_S.getInstance()
        Local gameFeatureFactory_l:GameFeatureFactory = GameFeatureFactory_S.getInstance()
        If features_l.isFeature(gameFeatureFactory_l.DROPPED_ITEMS) And features_l.isFeature(gameFeatureFactory_l.DROPPED_ITEMS_FROM_DEATH) Then
            CombatGameCanvas_S.jc().basicLayerProcessor = New BasicLayerProcessor[2]
            CombatGameCanvas_S.jc().basicLayerProcessor[0] = DestroyedLayerProcessor_S.getInstance()
            CombatGameCanvas_S.jc().basicLayerProcessor[1] = DropLayerProcessor_S.getInstance()
        Else
            CombatGameCanvas_S.jc().basicLayerProcessor = New BasicLayerProcessor[1]
            CombatGameCanvas_S.jc().basicLayerProcessor[0] = DestroyedLayerProcessor_S.getInstance()
        End If
    End Method
    

    Method processPlayingGame()
        Super.processPlayingGame()
        If 1 Then
            Local index:Int = CombatGameCanvas_S.jc().basicLayerProcessor.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            CombatGameCanvas_S.jc().basicLayerProcessor[index].process(Self.gameLayerManager)
            Wend
        End If
    End Method
    

    Method cleanupGame()
        Super.cleanupGame()
        If 1 Then
            Local index:Int = CombatGameCanvas_S.jc().basicLayerProcessor.Length
            #jl2
            While JR.preAddI(index, -1) >= 0
            CombatGameCanvas_S.jc().basicLayerProcessor[index].getList().clear()
            Wend
        End If
        GroupLayerManagerListener_S.getInstance().clear()
        GroupLayerManagerListener_S.getInstance().log()
        DestroyedEventHandler_S.getInstance().removeAllListeners()
        Self.cleanupManager()
    End Method
    

    Method cleanupManager()
        Self.gameLayerManager.cleanup()
    End Method
End Type

Type CombatGameCanvas_S
    Global jinst:CombatGameCanvas_S
    Field basicLayerProcessor:BasicLayerProcessor[]

    Function jc:CombatGameCanvas_S()
        If jinst = Null Then
            jinst = New CombatGameCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.basicLayerProcessor = New BasicLayerProcessor[0]
    End Method
End Type

