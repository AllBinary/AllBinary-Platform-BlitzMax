' Generated Code Do Not Modify
' package org.platform.opengl
' juses RuntimeException ByteBuffer OpenGLBitmap GL10 OpenGLESImage

Type OpenGLGLUUtils Extends JObject

    Method jinit_OpenGLGLUUtils:OpenGLGLUUtils()
        Return Self
    End Method
    

    Method makeByteBuffer:ByteBuffer(bmp:OpenGLBitmap, flip:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method texImage2D(gl:GL10, glVersion:String, target:Int, level:Int, generateMipMap:Int, openGLESImage_l:OpenGLESImage, border:Int, flip:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method texImage2D(gl:GL10, glVersion:String, target:Int, level:Int, generateMipMap:Int, bitmap:OpenGLBitmap, border:Int, flip:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type OpenGLGLUUtils_S
    Global jinst:OpenGLGLUUtils_S
    Field instance:OpenGLGLUUtils

    Function jc:OpenGLGLUUtils_S()
        If jinst = Null Then
            jinst = New OpenGLGLUUtils_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLGLUUtils.jinit_OpenGLGLUUtils()
    End Method
    

    Function getInstance:OpenGLGLUUtils()
        Return OpenGLGLUUtils_S.jc().instance
    End Function
End Type

