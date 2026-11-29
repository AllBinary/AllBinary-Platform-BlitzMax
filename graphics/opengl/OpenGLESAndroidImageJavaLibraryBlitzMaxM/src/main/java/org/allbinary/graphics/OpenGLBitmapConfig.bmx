' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses Bitmap

Type OpenGLBitmapConfig Extends JObject
    Field bitmapConfig:Bitmap_Config
    

    Method jinit_OpenGLBitmapConfig:OpenGLBitmapConfig(bitmapConfig:Bitmap_Config)
        Self.bitmapConfig = bitmapConfig
        Return Self
    End Method
End Type

Type OpenGLBitmapConfig_S
    Global jinst:OpenGLBitmapConfig_S

    Function jc:OpenGLBitmapConfig_S()
        If jinst = Null Then
            jinst = New OpenGLBitmapConfig_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

