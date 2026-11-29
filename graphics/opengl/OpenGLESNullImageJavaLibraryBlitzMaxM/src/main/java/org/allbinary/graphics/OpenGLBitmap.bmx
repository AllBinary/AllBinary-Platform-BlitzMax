' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses PlatformBitmapBase

Type OpenGLBitmap Extends PlatformBitmapBase
    Field bitmap:Object
    

    Method jinit_OpenGLBitmap:OpenGLBitmap(bitmap:Object)
        Self.jinit_PlatformBitmapBase()
        Self.bitmap = bitmap
        Return Self
    End Method
    

    Method getPixels(pixels:Int[], offset:Int, stride:Int, x:Int, y:Int, width:Int, height:Int)
    End Method
    

    Method setPixels(pixels:Int[], offset:Int, stride:Int, x:Int, y:Int, width:Int, height:Int)
    End Method
    

    Method recycle()
    End Method
End Type

Type OpenGLBitmap_S
    Global jinst:OpenGLBitmap_S

    Function jc:OpenGLBitmap_S()
        If jinst = Null Then
            jinst = New OpenGLBitmap_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

