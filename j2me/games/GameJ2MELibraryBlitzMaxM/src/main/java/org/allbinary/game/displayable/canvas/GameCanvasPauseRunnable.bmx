' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses GameRunnable LogUtil AllBinaryGameCanvas Features OpenGLFeatureFactory CommonStrings Exception

Type GameCanvasPauseRunnable Extends GameRunnable
    Field logUtil_t:LogUtil
    Field allBinaryGameCanvas_GameCanvasPauseRunnable_t:AllBinaryGameCanvas

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameCanvasPauseRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GameCanvasPauseRunnable:GameCanvasPauseRunnable(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        Self.jinit_GameRunnable()
        Self.jfields_GameCanvasPauseRunnable()
        Self.allBinaryGameCanvas_GameCanvasPauseRunnable_t = allBinaryGameCanvas_l
        Return Self
    End Method
    

    Method run()
    End Method
    

    Method processLoopSleep()
        Try
            Local features_l:Features = Features_S.getInstance()
            Local isOpenGL:Int = features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL)
            If isOpenGL Then
                Self.allBinaryGameCanvas_GameCanvasPauseRunnable_t.processSleep()
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
        End Try
    End Method
End Type

Type GameCanvasPauseRunnable_S
    Global jinst:GameCanvasPauseRunnable_S

    Function jc:GameCanvasPauseRunnable_S()
        If jinst = Null Then
            jinst = New GameCanvasPauseRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

