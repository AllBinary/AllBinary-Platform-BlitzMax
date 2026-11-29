' Generated Code Do Not Modify
' package org.allbinary.game.init
' juses GameInitializationInterface ResourceInitialization Exception ChangedGameFeatureListener InputFeatureFactory PlatformInputMappingFactory ProgressCanvasFactory AbeClientInformationInterface ResourceLoadingLevelFactory GameKeyEventFactory ProgressCanvas BasicTouchInputFactory CancelTouchButtonInputFactory CompleteMotionGestureInputToGameMotionGestureInput GameFeatureImageCacheFactory CommandListener FeaturedAnimationInterfaceFactoryInterfaceFactory GameConfigurationCentral MainFeatureFactory FeaturedResourceRelativeRelationshipFactory

Type BaseGameInitialization Extends JObject Implements GameInitializationInterface
    Field resourceInitializationArray:ResourceInitialization[]
    Field portion_BaseGameInitialization:Int
    Field initialized_BaseGameInitialization:Int
    Field EARLY_RESOURCES:Int
    Field GAME_RESOURCES:Int
    Field EARLY_CHANGABLE_RESOURCES:Int
    Field GAME_CHANGABLE_RESOURCES:Int
    Field gameInitialized_BaseGameInitialization:Int
    Field allLoaded_BaseGameInitialization:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BaseGameInitialization()
        Self.EARLY_RESOURCES = 0
        Self.GAME_RESOURCES = 1
        Self.EARLY_CHANGABLE_RESOURCES = 2
        Self.GAME_CHANGABLE_RESOURCES = 3
    End Method
    

    Method jinit_BaseGameInitialization:BaseGameInitialization(resourceInitializationArray:ResourceInitialization[], portion:Int)
        Self.jfields_BaseGameInitialization()
        Self.resourceInitializationArray = resourceInitializationArray
        Self.portion_BaseGameInitialization = portion
        Return Self
    End Method
    

    Method initKey(portion:Int)
    End Method
    

    Method initKeyMapping(abeClientInformation:AbeClientInformationInterface, portion:Int)
        If ChangedGameFeatureListener_S.getInstance().isChangedFeature(InputFeatureFactory_S.getInstance().INPUT_MAPPING) Then
            PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().init(abeClientInformation)
            ProgressCanvasFactory_S.getInstance().addNormalPortion(50, "Game Keys")
            ChangedGameFeatureListener_S.getInstance().remove(InputFeatureFactory_S.getInstance().INPUT_MAPPING)
        End If
    End Method
    

    Method init(abeClientInformation:AbeClientInformationInterface, commandListener_l:CommandListener, level:Int)
        Local resourceLoadingLevelFactory_l:ResourceLoadingLevelFactory = ResourceLoadingLevelFactory_S.getInstance()
        If (Not Self.isInitialized()) And ((level = resourceLoadingLevelFactory_l.LOAD_ALL.getLevel()) Or (level = resourceLoadingLevelFactory_l.LOAD_EARLY.getLevel())) Then
            Local localPortion:Int = 40
            If level = resourceLoadingLevelFactory_l.LOAD_EARLY.getLevel() Then
                localPortion = 8
            End If
            Self.setInitialized(True)
            Self.initKey(Self.getPortion())
            Self.initKeyMapping(abeClientInformation, Self.getPortion())
            GameKeyEventFactory_S.getInstance().init()
            Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
            progressCanvas_l.addNormalPortion(localPortion, "Game Key Events")
            BasicTouchInputFactory_S.getInstance().init(PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
            CancelTouchButtonInputFactory_S.getInstance()
            progressCanvas_l.addNormalPortion(localPortion, "Touch Input")
            CompleteMotionGestureInputToGameMotionGestureInput_S.getInstance().init()
            progressCanvas_l.addNormalPortion(localPortion, "Motion Input")
            GameFeatureImageCacheFactory_S.init()
            progressCanvas_l.addNormalPortion(localPortion, "Image Cache")
            Self.resourceInitializationArray[Self.EARLY_RESOURCES].init()
        End If
    End Method
    

    Method resourceInitialization(level:Int)
        Local resourceLoadingLevelFactory_l:ResourceLoadingLevelFactory = ResourceLoadingLevelFactory_S.getInstance()
        If Self.resourceAnimationChange() And (level = resourceLoadingLevelFactory_l.LOAD_EARLY.getLevel()) Then
            Self.clearResources()
            Self.resourceInitializationArray[Self.EARLY_CHANGABLE_RESOURCES].init()
        End If
        If Self.resourceAnimationChange() And (level = resourceLoadingLevelFactory_l.LOAD_ALL.getLevel()) Then
            If Self.allLoaded_BaseGameInitialization Then
                Self.clearResources()
            End If
            If FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().getList().size() = 0 Then
                Self.resourceInitializationArray[Self.EARLY_CHANGABLE_RESOURCES].init()
            End If
            Self.resourceInitializationArray[Self.GAME_CHANGABLE_RESOURCES].init()
            Self.allLoaded_BaseGameInitialization = True
        End If
    End Method
    

    Method resourceAnimationChange:Int()
        Local changedGameFeatureListener_l:ChangedGameFeatureListener = ChangedGameFeatureListener_S.getInstance()
        Local gameConfigurationCentral_l:GameConfigurationCentral = GameConfigurationCentral_S.getInstance()
        If changedGameFeatureListener_l.isChangedGameConfiguration(gameConfigurationCentral_l.SCALE) Then
            Return True
        End If
        If ChangedGameFeatureListener_S.getInstance().isChangedFeature(MainFeatureFactory_S.getInstance().STATIC) Then
            Return True
        End If
        Return False
    End Method
    

    Method clearResources()
        Self.allLoaded_BaseGameInitialization = False
        GameFeatureImageCacheFactory_S.releaseAll()
        Local featuredAnimationInterfaceFactoryInterfaceFactory_l:FeaturedAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance()
        featuredAnimationInterfaceFactoryInterfaceFactory_l.clear()
        FeaturedResourceRelativeRelationshipFactory_S.getInstance().clear()
    End Method
    

    Method setGameInitialized(gameInitialized:Int)
        Self.gameInitialized_BaseGameInitialization = gameInitialized
    End Method
    

    Method isGameInitialized:Int()
        Return Self.gameInitialized_BaseGameInitialization
    End Method
    

    Method getPortion:Int()
        Return Self.portion_BaseGameInitialization
    End Method
    

    Method setInitialized(initialized:Int)
        Self.initialized_BaseGameInitialization = initialized
    End Method
    

    Method isInitialized:Int()
        Return Self.initialized_BaseGameInitialization
    End Method
End Type

Type BaseGameInitialization_S
    Global jinst:BaseGameInitialization_S
    Field NULL_BASE_GAME_INITIALIZATION:BaseGameInitialization

    Function jc:BaseGameInitialization_S()
        If jinst = Null Then
            jinst = New BaseGameInitialization_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_BASE_GAME_INITIALIZATION = New BaseGameInitialization.jinit_BaseGameInitialization(New ResourceInitialization[0], 0)
    End Method
End Type

