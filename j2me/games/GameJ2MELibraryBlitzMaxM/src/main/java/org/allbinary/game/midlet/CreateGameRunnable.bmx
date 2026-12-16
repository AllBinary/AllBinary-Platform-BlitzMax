' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses Runnable LogUtil CommonStrings DemoGameMidlet ABHashtable DemoGameMidletEvent DemoGameMidletStateFactory ProgressCanvasFactory ProgressCanvas MyCommandsFactory DemoGameMidletEventHandler Exception

Type CreateGameRunnable Extends JObject Implements Runnable
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field demoGameMidlet_CreateGameRunnable_t:DemoGameMidlet
    Field hashtable_CreateGameRunnable_t:ABHashtable
    Field startGameMidletEvent_CreateGameRunnable:DemoGameMidletEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CreateGameRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_CreateGameRunnable:CreateGameRunnable(demoGameMidlet_l:DemoGameMidlet, hashtable:ABHashtable)
        Self.jfields_CreateGameRunnable()
        Self.demoGameMidlet_CreateGameRunnable_t = demoGameMidlet_l
        Self.hashtable_CreateGameRunnable_t = hashtable
        Self.startGameMidletEvent_CreateGameRunnable = New DemoGameMidletEvent.jinit_DemoGameMidletEvent(Self, DemoGameMidletStateFactory_S.getInstance().START_GAME)
        Return Self
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START_RUNNABLE, Self, Self.commonStrings_t.RUN)
            Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
            Self.demoGameMidlet_CreateGameRunnable_t.commandAction(MyCommandsFactory_S.getInstance().SET_DISPLAYABLE, progressCanvas_l)
            Self.demoGameMidlet_CreateGameRunnable_t.stopGameCanvasRunnableInterface()
            Self.demoGameMidlet_CreateGameRunnable_t.setGameCanvasRunnableInterface(Self.demoGameMidlet_CreateGameRunnable_t.createGameCanvasRunnableInterface())
            Self.demoGameMidlet_CreateGameRunnable_t.getGameCanvasRunnableInterface().setLoadStateHashtable(Self.hashtable_CreateGameRunnable_t)
            Self.demoGameMidlet_CreateGameRunnable_t.startGameCanvasRunnableInterface()
            DemoGameMidletEventHandler_S.getInstance().fireEvent(Self.startGameMidletEvent_CreateGameRunnable)
            Self.logUtil_t.putF(Self.commonStrings_t.END_RUNNABLE, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
End Type

Type CreateGameRunnable_S
    Global jinst:CreateGameRunnable_S

    Function jc:CreateGameRunnable_S()
        If jinst = Null Then
            jinst = New CreateGameRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

