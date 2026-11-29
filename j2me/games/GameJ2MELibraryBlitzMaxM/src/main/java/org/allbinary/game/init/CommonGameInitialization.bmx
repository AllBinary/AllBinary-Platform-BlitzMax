' Generated Code Do Not Modify
' package org.allbinary.game.init
' juses BaseGameInitialization CommonStrings ResourceInitialization ResourceLoadingLevelFactory ProgressCanvasFactory ProgressCanvas SmallIntegerSingletonFactory PointFactory AngleFactory AbeClientInformationInterface CommandListener Exception

Type CommonGameInitialization Extends BaseGameInitialization
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommonGameInitialization()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_CommonGameInitialization:CommonGameInitialization(resourceInitializationArray:ResourceInitialization[], portion:Int)
        Self.jinit_BaseGameInitialization(resourceInitializationArray, portion)
        Self.jfields_CommonGameInitialization()
        Return Self
    End Method
    

    Method init(abeClientInformation:AbeClientInformationInterface, commandListener_l:CommandListener, level:Int)
        Super.init(abeClientInformation, commandListener_l, level)
        Local resourceLoadingLevelFactory_l:ResourceLoadingLevelFactory = ResourceLoadingLevelFactory_S.getInstance()
        If (Not Self.isGameInitialized()) And (level = resourceLoadingLevelFactory_l.LOAD_ALL.getLevel()) Then
            Self.setGameInitialized(True)
            Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
            SmallIntegerSingletonFactory_S.getInstance().init()
            progressCanvas_l.addNormalPortion(50, "Integers")
            PointFactory_S.getInstance().init()
            progressCanvas_l.addNormalPortion(50, "Points")
            AngleFactory_S.getInstance()
            progressCanvas_l.addNormalPortion(50, "Angles")
            Self.initGame()
            Self.resourceInitializationArray[Self.GAME_RESOURCES].init()
        End If
        Super.resourceInitialization(level)
    End Method
    

    Method initGame()
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
End Type

Type CommonGameInitialization_S
    Global jinst:CommonGameInitialization_S

    Function jc:CommonGameInitialization_S()
        If jinst = Null Then
            jinst = New CommonGameInitialization_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

