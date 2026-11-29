' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses Feature

Type OpenGLFeature Extends Feature
    

    Method jinit_OpenGLFeature:OpenGLFeature(name:String)
        Self.jinit_Feature(name)
        Return Self
    End Method
End Type

Type OpenGLFeature_S
    Global jinst:OpenGLFeature_S

    Function jc:OpenGLFeature_S()
        If jinst = Null Then
            jinst = New OpenGLFeature_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

