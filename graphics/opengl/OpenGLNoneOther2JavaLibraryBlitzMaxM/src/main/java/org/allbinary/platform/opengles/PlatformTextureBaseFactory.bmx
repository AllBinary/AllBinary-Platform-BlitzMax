' Generated Code Do Not Modify
' package org.allbinary.platform.opengles
' juses CommonStrings GL10 Image

Type PlatformTextureBaseFactory Extends JObject
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlatformTextureBaseFactory()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_PlatformTextureBaseFactory:PlatformTextureBaseFactory()
        Self.jfields_PlatformTextureBaseFactory()
        Return Self
    End Method
    

    Method load(gl:GL10, target:Int, level:Int, image_l:Image, border:Int, flip:Int)
    End Method
End Type

Type PlatformTextureBaseFactory_S
    Global jinst:PlatformTextureBaseFactory_S
    Field NULL_PLATFORM_TEXTURE_BASE_FACTORY:PlatformTextureBaseFactory

    Function jc:PlatformTextureBaseFactory_S()
        If jinst = Null Then
            jinst = New PlatformTextureBaseFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_PLATFORM_TEXTURE_BASE_FACTORY = New PlatformTextureBaseFactory.jinit_PlatformTextureBaseFactory()
    End Method
End Type

