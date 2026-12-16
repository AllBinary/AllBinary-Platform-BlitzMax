' Generated Code Do Not Modify
' package org.allbinary.game.displayable
' juses ARunnable Canvas DisplayInfoSingleton CommonStrings LogUtil Exception

Type RepaintRunnable Extends ARunnable
    Field canvas_RepaintRunnable_t:Canvas
    

    Method jinit_RepaintRunnable:RepaintRunnable(canvas_l:Canvas)
        Self.jinit_ARunnable()
        Self.canvas_RepaintRunnable_t = canvas_l
        Return Self
    End Method
    

    Method run()
        Try
            Self.canvas_RepaintRunnable_t.repaint()
            DisplayInfoSingleton_S.getInstance().process()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            logUtil_l.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
        End Try
    End Method
End Type

Type RepaintRunnable_S
    Global jinst:RepaintRunnable_S

    Function jc:RepaintRunnable_S()
        If jinst = Null Then
            jinst = New RepaintRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

