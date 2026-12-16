' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses GameRunnable LogUtil GameTickDisplayInfoSingleton AllBinaryGameCanvas GameTickTimeDelayHelperFactory GameTickTimeDelayHelper CommonStrings Exception

Type GameCanvasRunnable Extends GameRunnable
    Field logUtil_t:LogUtil
    Field gameTickDisplayInfoSingleton_GameCanvasRunnable_t:GameTickDisplayInfoSingleton
    Field allBinaryGameCanvas_GameCanvasRunnable_t:AllBinaryGameCanvas
    Field gameTickTimeDelayHelper_GameCanvasRunnable_t:GameTickTimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameCanvasRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.gameTickDisplayInfoSingleton_GameCanvasRunnable_t = GameTickDisplayInfoSingleton_S.getInstance()
        Self.gameTickTimeDelayHelper_GameCanvasRunnable_t = GameTickTimeDelayHelperFactory_S.getInstance()
    End Method
    

    Method jinit_GameCanvasRunnable:GameCanvasRunnable(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        Self.jinit_GameRunnable()
        Self.jfields_GameCanvasRunnable()
        Self.allBinaryGameCanvas_GameCanvasRunnable_t = allBinaryGameCanvas_l
        Return Self
    End Method
    

    Method run()
        Try
            Self.allBinaryGameCanvas_GameCanvasRunnable_t.getLoopTimeHelperP().setStartTime(Self.gameTickTimeDelayHelper_GameCanvasRunnable_t.setStartTime())
            Self.gameTickDisplayInfoSingleton_GameCanvasRunnable_t.update()
            Self.allBinaryGameCanvas_GameCanvasRunnable_t.processGame()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
        End Try
    End Method
    

    Method processLoopSleep()
        Self.allBinaryGameCanvas_GameCanvasRunnable_t.processLoopSleep()
    End Method
End Type

Type GameCanvasRunnable_S
    Global jinst:GameCanvasRunnable_S

    Function jc:GameCanvasRunnable_S()
        If jinst = Null Then
            jinst = New GameCanvasRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

