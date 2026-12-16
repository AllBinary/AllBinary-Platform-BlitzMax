' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses GameRunnable LogUtil GameTickDisplayInfoSingleton AllBinaryGameCanvas GameTickTimeDelayHelperFactory GameTickTimeDelayHelper CommonStrings Exception

Type GameFrameRunnable Extends GameRunnable
    Field logUtil_t:LogUtil
    Field gameTickDisplayInfoSingleton_GameFrameRunnable_t:GameTickDisplayInfoSingleton
    Field allBinaryGameCanvas_GameFrameRunnable_t:AllBinaryGameCanvas
    Field gameTickTimeDelayHelper_GameFrameRunnable_t:GameTickTimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameFrameRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.gameTickDisplayInfoSingleton_GameFrameRunnable_t = GameTickDisplayInfoSingleton_S.getInstance()
        Self.gameTickTimeDelayHelper_GameFrameRunnable_t = GameTickTimeDelayHelperFactory_S.getInstance()
    End Method
    

    Method jinit_GameFrameRunnable:GameFrameRunnable(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        Self.jinit_GameRunnable()
        Self.jfields_GameFrameRunnable()
        Self.allBinaryGameCanvas_GameFrameRunnable_t = allBinaryGameCanvas_l
        Return Self
    End Method
    

    Method run()
        Try
            Local allBinaryGameCanvas_l:AllBinaryGameCanvas = Self.allBinaryGameCanvas_GameFrameRunnable_t
            allBinaryGameCanvas_l.getLoopTimeHelperP().setStartTime(Self.gameTickTimeDelayHelper_GameFrameRunnable_t.setStartTime())
            Self.gameTickDisplayInfoSingleton_GameFrameRunnable_t.update()
            allBinaryGameCanvas_l.processGame()
            If (Not allBinaryGameCanvas_l.isRunning()) Or allBinaryGameCanvas_l.isPaused() Then
                allBinaryGameCanvas_l.notifyDonePainting()
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
        End Try
    End Method
End Type

Type GameFrameRunnable_S
    Global jinst:GameFrameRunnable_S

    Function jc:GameFrameRunnable_S()
        If jinst = Null Then
            jinst = New GameFrameRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

