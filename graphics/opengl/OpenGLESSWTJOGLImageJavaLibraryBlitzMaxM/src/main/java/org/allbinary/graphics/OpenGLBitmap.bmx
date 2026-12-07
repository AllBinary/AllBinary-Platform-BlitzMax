' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses PlatformBitmapBase Image MicroemuSwtImmutableImage MicroemuSwtMutableImage DisposalUtil

Type OpenGLBitmap Extends PlatformBitmapBase
    Field image_t:Image
    

    Method jinit_OpenGLBitmap:OpenGLBitmap(bitmap:Object)
        Self.jinit_PlatformBitmapBase()
        Self.image_t = jcast_OpenGLBitmap_image(bitmap)
        Return Self
    End Method
    

    Method getImage:Image()
        Return Self.image_t
    End Method
    

    Method getDepth:Int()
        If Self.image_t.isMutable() Then
            Local mutableImage:MicroemuSwtMutableImage = MicroemuSwtMutableImage(Self.image_t)
            Return mutableImage.getDepth()
        Else
            Local immutableImage:MicroemuSwtImmutableImage = MicroemuSwtImmutableImage(Self.image_t)
            Return immutableImage.getDepth()
        End If
        Return 0
    End Method
    

    Method getPixels(pixels:Int[], offset:Int, stride:Int, x:Int, y:Int, width:Int, height:Int)
        If Self.image_t.isMutable() Then
            Local mutableImage:MicroemuSwtMutableImage = MicroemuSwtMutableImage(Self.image_t)
            mutableImage.getRGB(pixels, offset, stride, x, y, width, height)
        Else
            Local immutableImage:MicroemuSwtImmutableImage = MicroemuSwtImmutableImage(Self.image_t)
            immutableImage.getRGB(pixels, offset, stride, x, y, width, height)
        End If
    End Method
    

    Method setPixels(pixels:Int[], offset:Int, stride:Int, x:Int, y:Int, width:Int, height:Int)
        Self.image_t.setRGB2(pixels, offset, height, x, y, width, height)
    End Method
    

    Method getWidth:Int()
        Return Self.image_t.getWidth()
    End Method
    

    Method getHeight:Int()
        Return Self.image_t.getHeight()
    End Method
    

    Method recycle()
        DisposalUtil_S.getInstance().disposeImage(Self.image_t)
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

Function jcast_OpenGLBitmap_image:Image(o:Object)
    Return Image(o)
End Function

