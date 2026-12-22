' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses Runnable LogUtil CommonStrings DemoGameMidlet DemoGameMidletEvent DemoGameMidletStateFactory StringMaker CommonLabels MyCommandsFactory ProgressCanvasFactory DemoGameMidletEventHandler Exception

Type DemoRunnable Extends JObject Implements Runnable
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field demoGameMidlet_DemoRunnable_t:DemoGameMidlet
    Field startDemoGameMidletEvent_DemoRunnable:DemoGameMidletEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DemoRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_DemoRunnable:DemoRunnable(demoGameMidlet_l:DemoGameMidlet)
        Self.jfields_DemoRunnable()
        Self.demoGameMidlet_DemoRunnable_t = demoGameMidlet_l
        Self.startDemoGameMidletEvent_DemoRunnable = New DemoGameMidletEvent.jinit_DemoGameMidletEvent(Self.demoGameMidlet_DemoRunnable_t, DemoGameMidletStateFactory_S.getInstance().START_DEMO)
        Return Self
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().START_LABEL).append("GameCanvasRunnableInterface").toString(), Self, Self.commonStrings_t.RUN)
            Local jhaN77502:Command = MyCommandsFactory_S.getInstance().SET_DISPLAYABLE; Self.demoGameMidlet_DemoRunnable_t.commandAction(jhaN77502, ProgressCanvasFactory_S.getInstance())
            Self.demoGameMidlet_DemoRunnable_t.setGameCanvasRunnableInterface(Self.demoGameMidlet_DemoRunnable_t.createDemoGameCanvasRunnableInterface())
            Self.demoGameMidlet_DemoRunnable_t.demoSetup()
            DemoGameMidletEventHandler_S.getInstance().fireEvent(Self.startDemoGameMidletEvent_DemoRunnable)
            Self.demoGameMidlet_DemoRunnable_t.startGameCanvasRunnableInterface()
            Self.demoGameMidlet_DemoRunnable_t.postDemoSetup()
            Self.logUtil_t.putF(Self.commonStrings_t.END_RUNNABLE, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
End Type

Type DemoRunnable_S
    Global jinst:DemoRunnable_S

    Function jc:DemoRunnable_S()
        If jinst = Null Then
            jinst = New DemoRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

