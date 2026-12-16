' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses BasicArrayListD BasicArrayList Image

Type OpenGLESImageExclusionUtil Extends JObject
    Field list_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLESImageExclusionUtil()
        Self.list_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_OpenGLESImageExclusionUtil:OpenGLESImageExclusionUtil()
        Self.jfields_OpenGLESImageExclusionUtil()
        Return Self
    End Method
    

    Method isCustomScaling:Int(image_l:Image)
        Return False
    End Method
End Type

Type OpenGLESImageExclusionUtil_S
    Global jinst:OpenGLESImageExclusionUtil_S
    Field instance:OpenGLESImageExclusionUtil

    Function jc:OpenGLESImageExclusionUtil_S()
        If jinst = Null Then
            jinst = New OpenGLESImageExclusionUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLESImageExclusionUtil.jinit_OpenGLESImageExclusionUtil()
    End Method
    

    Function getInstance:OpenGLESImageExclusionUtil()
        Return OpenGLESImageExclusionUtil_S.jc().instance
    End Function
End Type

