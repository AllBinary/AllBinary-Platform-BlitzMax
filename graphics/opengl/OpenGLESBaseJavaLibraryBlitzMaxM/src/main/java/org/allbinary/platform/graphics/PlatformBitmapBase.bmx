' Generated Code Do Not Modify
' package org.allbinary.platform.graphics
' juses BasicColorFactory BasicColor NullImage Image

Type PlatformBitmapBase Extends JObject
    Field alpha:Int
    Field basicColor_t:BasicColor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlatformBitmapBase()
        Self.alpha = 255
        Self.basicColor_t = BasicColorFactory_S.getInstance().NULL_COLOR
    End Method

    Method jinit_PlatformBitmapBase:PlatformBitmapBase()
        Self.jfields_PlatformBitmapBase()
        Return Self
    End Method
    

    Method getWidth:Int()
        Return 0
    End Method
    

    Method getHeight:Int()
        Return 0
    End Method
    

    Method getImage:Image()
        Return NullImage_S.jc().NULL_IMAGE
    End Method
End Type

Type PlatformBitmapBase_S
    Global jinst:PlatformBitmapBase_S
    Field NULL_PLATFORM_BITMAP_BASE:PlatformBitmapBase

    Function jc:PlatformBitmapBase_S()
        If jinst = Null Then
            jinst = New PlatformBitmapBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_PLATFORM_BITMAP_BASE = New PlatformBitmapBase.jinit_PlatformBitmapBase()
    End Method
End Type

