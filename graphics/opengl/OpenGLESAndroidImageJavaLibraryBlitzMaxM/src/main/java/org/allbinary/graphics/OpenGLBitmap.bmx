' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses PlatformBitmapBase Bitmap

Type OpenGLBitmap Extends PlatformBitmapBase
    Field bitmap_t:Bitmap
    

    Method jinit_OpenGLBitmap:OpenGLBitmap(bitmap_l:Object)
        Self.jinit_PlatformBitmapBase()
        Self.bitmap_t = jcast_OpenGLBitmap_bitmap(bitmap_l)
        Return Self
    End Method
    

    Method getPixels(pixels:Int[], offset:Int, stride:Int, x:Int, y:Int, width:Int, height:Int)
        Self.bitmap_t.getPixels(pixels, offset, stride, x, y, width, height)
    End Method
    

    Method setPixels(pixels:Int[], offset:Int, stride:Int, x:Int, y:Int, width:Int, height:Int)
        Self.bitmap_t.setPixels(pixels, offset, stride, x, y, width, height)
    End Method
    

    Method getWidth:Int()
        Return Self.bitmap_t.getWidth()
    End Method
    

    Method getHeight:Int()
        Return Self.bitmap_t.getHeight()
    End Method
    

    Method recycle()
        Self.bitmap_t.recycle()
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

Function jcast_OpenGLBitmap_bitmap:Bitmap(o:Object)
    Return Bitmap(o)
End Function

