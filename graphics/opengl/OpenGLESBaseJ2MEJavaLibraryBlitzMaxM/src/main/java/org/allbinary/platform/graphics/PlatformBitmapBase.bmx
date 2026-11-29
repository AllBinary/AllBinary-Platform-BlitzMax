' Generated Code Do Not Modify
' package org.allbinary.platform.graphics
' juses NullImage Image

Type PlatformBitmapBase Extends JObject

    Method jinit_PlatformBitmapBase:PlatformBitmapBase()
        Return Self
    End Method
    

    Method getImage:Image()
        Return NullImage_S.jc().NULL_IMAGE
    End Method
End Type

Type PlatformBitmapBase_S
    Global jinst:PlatformBitmapBase_S

    Function jc:PlatformBitmapBase_S()
        If jinst = Null Then
            jinst = New PlatformBitmapBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

