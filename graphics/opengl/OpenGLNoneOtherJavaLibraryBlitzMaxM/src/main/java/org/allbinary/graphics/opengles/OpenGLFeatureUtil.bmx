' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses

Type OpenGLFeatureUtil Extends JObject
    

    Method jinit_OpenGLFeatureUtil:OpenGLFeatureUtil()
        Return Self
    End Method
    

    Method isAnyThreed:Int()
        Return False
    End Method
End Type

Type OpenGLFeatureUtil_S
    Global jinst:OpenGLFeatureUtil_S
    Field instance:OpenGLFeatureUtil

    Function jc:OpenGLFeatureUtil_S()
        If jinst = Null Then
            jinst = New OpenGLFeatureUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLFeatureUtil.jinit_OpenGLFeatureUtil()
    End Method
    

    Function getInstance:OpenGLFeatureUtil()
        Return OpenGLFeatureUtil_S.jc().instance
    End Function
End Type

