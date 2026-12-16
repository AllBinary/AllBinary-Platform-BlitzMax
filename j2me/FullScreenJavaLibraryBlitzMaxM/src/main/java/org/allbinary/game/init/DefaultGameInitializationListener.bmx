' Generated Code Do Not Modify
' package org.allbinary.game.init
' juses GameInitializedListenerInterface LogUtil SWTJOGLProcessor GameInitializedEventHandler ForcedLogUtil EventStrings AllBinaryEventObject CommonStrings Thread FeatureResourceInitializationUtil Exception GameInitializedEvent

Type DefaultGameInitializationListener Extends JObject Implements GameInitializedListenerInterface
    Field logUtil_t:LogUtil
    Field swtJOGLProcessor_DefaultGameInitializationListener_t:SWTJOGLProcessor
    Field firstTime:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DefaultGameInitializationListener()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.swtJOGLProcessor_DefaultGameInitializationListener_t = SWTJOGLProcessor_S.getInstance()
        Self.firstTime = True
    End Method
    

    Method jinit_DefaultGameInitializationListener:DefaultGameInitializationListener()
        Self.jfields_DefaultGameInitializationListener()
        Local gameInitializedEventHandler_l:GameInitializedEventHandler = GameInitializedEventHandler(GameInitializedEventHandler_S.getInstance())
        gameInitializedEventHandler_l.removeAllListeners()
        gameInitializedEventHandler_l.addListenerInterface(GameInitializedListenerInterface(Self))
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onGameInitialized(gameInitializedEvent_l:GameInitializedEvent)
        Local ON_GAME_INITIALIZED:String = "onGameInitialized"
        Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
        Try
            Self.logUtil_t.putF(commonStrings_l.START, Self, ON_GAME_INITIALIZED)
            #jl1
            While (Not Self.swtJOGLProcessor_DefaultGameInitializationListener_t.isHolderCreated())
                Self.logUtil_t.putF(commonStrings_l.UPDATE, Self, ON_GAME_INITIALIZED)
                Thread_S.sleep(20)
            Wend
            FeatureResourceInitializationUtil_S.getInstance().init(gameInitializedEvent_l.getLevel())
            If Self.firstTime Then
                Self.firstTime = False
            Else
                Self.swtJOGLProcessor_DefaultGameInitializationListener_t.onSurfaceChanged()
            End If
        Catch e:Exception
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, ON_GAME_INITIALIZED, e)
        End Try
    End Method
End Type

Type DefaultGameInitializationListener_S
    Global jinst:DefaultGameInitializationListener_S

    Function jc:DefaultGameInitializationListener_S()
        If jinst = Null Then
            jinst = New DefaultGameInitializationListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

