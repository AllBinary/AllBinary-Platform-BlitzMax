' Generated Code Do Not Modify
' package org.allbinary.game.displayable
' juses RepaintBehavior Features OpenGLFeatureFactory Thread RepaintRunnable DisplayInfoSingleton Canvas

Type AlwaysRepaintBehavior Extends RepaintBehavior
    Field NAME_AlwaysRepaintBehavior:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AlwaysRepaintBehavior()
        Self.NAME_AlwaysRepaintBehavior = "AlwaysRepaintBehavior"
    End Method

    Method jinit_AlwaysRepaintBehavior:AlwaysRepaintBehavior()
        Self.jinit_RepaintBehavior()
        Self.jfields_AlwaysRepaintBehavior()
        Return Self
    End Method
    

    Method repaint(canvas_l:Canvas)
        Local features_l:Features = Features_S.getInstance()
        Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory_S.getInstance()
        If features_l.isFeature(openGLFeatureFactory_l.OPENGL) Then
            DisplayInfoSingleton_S.getInstance().process()
        Else
            Local thread_l:Thread = New Thread.jinit_Thread(New RepaintRunnable.jinit_RepaintRunnable(canvas_l), Self.NAME_AlwaysRepaintBehavior)
            thread_l.start()
        End If
    End Method
    

    Method onChangeRepaint(canvas_l:Canvas)
    End Method
End Type

Type AlwaysRepaintBehavior_S
    Global jinst:AlwaysRepaintBehavior_S
    Field instanceC:AlwaysRepaintBehavior

    Function jc:AlwaysRepaintBehavior_S()
        If jinst = Null Then
            jinst = New AlwaysRepaintBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New AlwaysRepaintBehavior.jinit_AlwaysRepaintBehavior()
    End Method
    

    Function getInstance:AlwaysRepaintBehavior()
        Return AlwaysRepaintBehavior_S.jc().instanceC
    End Function
End Type

