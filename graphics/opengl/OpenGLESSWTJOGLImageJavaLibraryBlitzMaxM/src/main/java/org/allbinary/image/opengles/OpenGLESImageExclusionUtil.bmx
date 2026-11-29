' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses BasicArrayListD BasicArrayList Image

Type OpenGLESImageExclusionUtil Extends JObject
    Field EXCLUSION_OpenGLESImageExclusionUtil:String
    Field list:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLESImageExclusionUtil()
        Self.EXCLUSION_OpenGLESImageExclusionUtil = "font"
        Self.list = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_OpenGLESImageExclusionUtil:OpenGLESImageExclusionUtil()
        Self.jfields_OpenGLESImageExclusionUtil()
        Return Self
    End Method
    

    Method isCustomScaling:Int(image_l:Image)
        Local imageName:String = image_l.getName()
        Local isNormalScaling:Int = (Self.list.size() = 0) Or (imageName).StartsWith(Self.EXCLUSION_OpenGLESImageExclusionUtil)
        If isNormalScaling Then
            Return False
        Else
            Local size:Int = Self.list.size()
            Local name:String = ""
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                name = String(Self.list.get(index))
                If (imageName).StartsWith(name) Then
                    isNormalScaling = True
                End If
                    index :+ 1
                Wend
            End If
        End If
        If isNormalScaling Then
            Return False
        Else
            Return True
        End If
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

