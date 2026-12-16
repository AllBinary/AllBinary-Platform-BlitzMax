' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses ABRunnable LogUtil DemoCanvas CommonStrings Exception

Type DemoGameStartupRunnable Extends ABRunnable
    Field logUtil_t:LogUtil
    Field demoCanvas_DemoGameStartupRunnable_t:DemoCanvas

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DemoGameStartupRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_DemoGameStartupRunnable:DemoGameStartupRunnable(demoCanvas_l:DemoCanvas)
        Self.jinit_ABRunnable()
        Self.jfields_DemoGameStartupRunnable()
        Self.demoCanvas_DemoGameStartupRunnable_t = demoCanvas_l
        Return Self
    End Method
    

    Method run()
        Try
            Self.setRunning(True)
            Self.demoCanvas_DemoGameStartupRunnable_t.stopGameDemo()
            Self.demoCanvas_DemoGameStartupRunnable_t.create()
            Self.demoCanvas_DemoGameStartupRunnable_t.start()
            Self.setRunning(False)
        Catch e:Exception
            Self.setRunning(False)
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
        End Try
    End Method
    

    Method getType:Int()
        Return DemoGameStartupRunnable_S.jc().TYPE_
    End Method
End Type

Type DemoGameStartupRunnable_S
    Global jinst:DemoGameStartupRunnable_S
    Field TYPE_:Int

    Function jc:DemoGameStartupRunnable_S()
        If jinst = Null Then
            jinst = New DemoGameStartupRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.TYPE_ = 4
    End Method
End Type

