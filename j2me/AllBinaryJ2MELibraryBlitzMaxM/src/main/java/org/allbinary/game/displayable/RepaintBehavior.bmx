' Generated Code Do Not Modify
' package org.allbinary.game.displayable
' juses LogUtil Canvas Features OpenGLFeatureFactory Thread RepaintRunnable DisplayInfoSingleton

Type RepaintBehavior Extends JObject
    Field logUtil_t:LogUtil
    Field NAME_RepaintBehavior:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RepaintBehavior()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.NAME_RepaintBehavior = "RepaintBehavior"
    End Method

    Method jinit_RepaintBehavior:RepaintBehavior()
        Self.jfields_RepaintBehavior()
        Return Self
    End Method
    

    Method repaint(canvas_l:Canvas)
    End Method
    

    Method onChangeRepaint(canvas_l:Canvas)
        Local features_l:Features = Features_S.getInstance()
        Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory_S.getInstance()
        If features_l.isFeature(openGLFeatureFactory_l.OPENGL) Then
            DisplayInfoSingleton_S.getInstance().process()
        Else
            Local thread_l:Thread = New Thread.jinit_Thread(New RepaintRunnable.jinit_RepaintRunnable(canvas_l), Self.NAME_RepaintBehavior)
            thread_l.start()
        End If
    End Method
End Type

Type RepaintBehavior_S
    Global jinst:RepaintBehavior_S
    Field instance:RepaintBehavior

    Function jc:RepaintBehavior_S()
        If jinst = Null Then
            jinst = New RepaintBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New RepaintBehavior.jinit_RepaintBehavior()
    End Method
    

    Function getInstance:RepaintBehavior()
        Return RepaintBehavior_S.jc().instance
    End Function
End Type

