' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses Anchor Image Exception

Type ImageRotationUtil Extends JObject
    Field anchor_ImageRotationUtil:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageRotationUtil()
        Self.anchor_ImageRotationUtil = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_ImageRotationUtil:ImageRotationUtil()
        Self.jfields_ImageRotationUtil()
        Return Self
    End Method
    

    Method createRotatedImage:Image(originalImage:Image, rotationInDegrees:Int)
        Return originalImage
    End Method
End Type

Type ImageRotationUtil_S
    Global jinst:ImageRotationUtil_S
    Field instance:ImageRotationUtil

    Function jc:ImageRotationUtil_S()
        If jinst = Null Then
            jinst = New ImageRotationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageRotationUtil.jinit_ImageRotationUtil()
    End Method
    

    Function getInstance:ImageRotationUtil()
        Return ImageRotationUtil_S.jc().instance
    End Function
End Type

