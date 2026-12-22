' Generated Code Do Not Modify
' package org.allbinary.game.init
' juses GameInitializedEvent MainFeatureFactory ChangedGameFeatureListener GameInitializationInterface Features Exception ResourceLoadingLevelFactory GameInitializedEventHandler AbeClientInformationInterface MyCanvas BasicBuildGameInitializerFactory

Type GameInitializationUtil Extends JObject
    Field EVENT:GameInitializedEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameInitializationUtil()
        Self.EVENT = New GameInitializedEvent.jinit_GameInitializedEvent(Self)
    End Method

    Method jinit_GameInitializationUtil:GameInitializationUtil()
        Self.jfields_GameInitializationUtil()
        Return Self
    End Method
    

    Method initDemo(abeClientInformation:AbeClientInformationInterface, canvas:MyCanvas, gameInitializationInterfaceFactoryInterface:BasicBuildGameInitializerFactory)
        Local mainFeatureFactory_l:MainFeatureFactory = MainFeatureFactory_S.getInstance()
        If ChangedGameFeatureListener_S.getInstance().isChangedFeature(mainFeatureFactory_l.STATIC) Then
            Local gameInitializationInterface_l:GameInitializationInterface = gameInitializationInterfaceFactoryInterface.getInstance()
            Local features_l:Features = Features_S.getInstance()
            If features_l.isFeature(mainFeatureFactory_l.LOAD_ALL) Then
                Self.initGame(abeClientInformation, canvas, gameInitializationInterfaceFactoryInterface)
            ElseIf features_l.isFeature(mainFeatureFactory_l.LOAD_ONDEMAND) Then
                Local resourceLoadingLevelFactory_l:ResourceLoadingLevelFactory = ResourceLoadingLevelFactory_S.getInstance()
                Local jhaN76323:CommandListener = canvas.getCustomCommandListener(); gameInitializationInterface_l.init(abeClientInformation, jhaN76323, resourceLoadingLevelFactory_l.LOAD_EARLY.getLevel())
                Self.EVENT.setResourceLoadingLevel(resourceLoadingLevelFactory_l.LOAD_EARLY)
            Else
                Throw New Exception.jinit_Exception("No Loading Feature Available")
            End If
            GameInitializedEventHandler_S.getInstance().fireEvent(Self.EVENT)
        End If
    End Method
    

    Method initGame(abeClientInformation:AbeClientInformationInterface, canvas:MyCanvas, gameInitializationInterfaceFactoryInterface:BasicBuildGameInitializerFactory)
        If ChangedGameFeatureListener_S.getInstance().isChangedFeature(MainFeatureFactory_S.getInstance().STATIC) Then
            Local gameInitializationInterface_l:GameInitializationInterface = gameInitializationInterfaceFactoryInterface.getInstance()
            Local resourceLoadingLevelFactory_l:ResourceLoadingLevelFactory = ResourceLoadingLevelFactory_S.getInstance()
            Local jhaN76798:CommandListener = canvas.getCustomCommandListener(); gameInitializationInterface_l.init(abeClientInformation, jhaN76798, resourceLoadingLevelFactory_l.LOAD_ALL.getLevel())
            Self.EVENT.setResourceLoadingLevel(resourceLoadingLevelFactory_l.LOAD_ALL)
            GameInitializedEventHandler_S.getInstance().fireEvent(Self.EVENT)
            ChangedGameFeatureListener_S.getInstance().remove(MainFeatureFactory_S.getInstance().STATIC)
        End If
    End Method
End Type

Type GameInitializationUtil_S
    Global jinst:GameInitializationUtil_S
    Field instance:GameInitializationUtil

    Function jc:GameInitializationUtil_S()
        If jinst = Null Then
            jinst = New GameInitializationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameInitializationUtil.jinit_GameInitializationUtil()
    End Method
    

    Function getInstance:GameInitializationUtil()
        Return GameInitializationUtil_S.jc().instance
    End Function
End Type

