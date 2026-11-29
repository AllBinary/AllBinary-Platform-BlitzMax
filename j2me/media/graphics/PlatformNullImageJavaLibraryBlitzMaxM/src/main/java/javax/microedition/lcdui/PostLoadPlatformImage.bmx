' Generated Code Do Not Modify
' package javax.microedition.lcdui
' juses PlatformImage

Type PostLoadPlatformImage Extends PlatformImage

    Method jinit_PostLoadPlatformImage:PostLoadPlatformImage()
        Self.jinit_PlatformImage()
        Return Self
    End Method
End Type

Type PostLoadPlatformImage_S
    Global jinst:PostLoadPlatformImage_S
    Field instance:PostLoadPlatformImage

    Function jc:PostLoadPlatformImage_S()
        If jinst = Null Then
            jinst = New PostLoadPlatformImage_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PostLoadPlatformImage.jinit_PostLoadPlatformImage()
    End Method
    

    Function getInstance:PostLoadPlatformImage()
        Return PostLoadPlatformImage_S.jc().instance
    End Function
End Type

