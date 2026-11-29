' Generated Code Do Not Modify
' package javax.microedition.lcdui
' juses PlatformImage

Type PreLoadPlatformImage Extends PlatformImage

    Method jinit_PreLoadPlatformImage:PreLoadPlatformImage()
        Self.jinit_PlatformImage()
        Return Self
    End Method
End Type

Type PreLoadPlatformImage_S
    Global jinst:PreLoadPlatformImage_S
    Field instance:PreLoadPlatformImage

    Function jc:PreLoadPlatformImage_S()
        If jinst = Null Then
            jinst = New PreLoadPlatformImage_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PreLoadPlatformImage.jinit_PreLoadPlatformImage()
    End Method
    

    Function getInstance:PreLoadPlatformImage()
        Return PreLoadPlatformImage_S.jc().instance
    End Function
End Type

