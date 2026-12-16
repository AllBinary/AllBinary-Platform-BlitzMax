' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses GameRunnable LogUtil DemoCanvas GameTickTimeDelayHelperFactory GameTickTimeDelayHelper CommonStrings Exception

Type DemoGameRunnable Extends GameRunnable
    Field logUtil_t:LogUtil
    Field demoCanvas_DemoGameRunnable_t:DemoCanvas
    Field gameTickTimeDelayHelper_DemoGameRunnable_t:GameTickTimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DemoGameRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.gameTickTimeDelayHelper_DemoGameRunnable_t = GameTickTimeDelayHelperFactory_S.getInstance()
    End Method
    

    Method jinit_DemoGameRunnable:DemoGameRunnable(demoCanvas_l:DemoCanvas)
        Self.jinit_GameRunnable()
        Self.jfields_DemoGameRunnable()
        Self.demoCanvas_DemoGameRunnable_t = demoCanvas_l
        Return Self
    End Method
    

    Method run()
        Try
            Self.demoCanvas_DemoGameRunnable_t.getLoopTimeHelperP().setStartTime(Self.gameTickTimeDelayHelper_DemoGameRunnable_t.setStartTime())
            Self.demoCanvas_DemoGameRunnable_t.processGame()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
        End Try
    End Method
    

    Method processLoopSleep()
        Self.demoCanvas_DemoGameRunnable_t.processLoopSleep()
    End Method
End Type

Type DemoGameRunnable_S
    Global jinst:DemoGameRunnable_S

    Function jc:DemoGameRunnable_S()
        If jinst = Null Then
            jinst = New DemoGameRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

