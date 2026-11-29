' Generated Code Do Not Modify
' package org.allbinary.platform.graphics
' juses PlatformBitmapBase Image

Type PlatformBitmapBaseFactory Extends JObject

    Method jinit_PlatformBitmapBaseFactory:PlatformBitmapBaseFactory()
        Return Self
    End Method
    

    Method createBitmap:PlatformBitmapBase(image_l:Image)
        Return PlatformBitmapBase_S.jc().NULL_PLATFORM_BITMAP_BASE
    End Method
End Type

Type PlatformBitmapBaseFactory_S
    Global jinst:PlatformBitmapBaseFactory_S
    Field NULL_PLATFORM_BITMAP_BASE_FACTORY:PlatformBitmapBaseFactory

    Function jc:PlatformBitmapBaseFactory_S()
        If jinst = Null Then
            jinst = New PlatformBitmapBaseFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_PLATFORM_BITMAP_BASE_FACTORY = New PlatformBitmapBaseFactory.jinit_PlatformBitmapBaseFactory()
    End Method
End Type

