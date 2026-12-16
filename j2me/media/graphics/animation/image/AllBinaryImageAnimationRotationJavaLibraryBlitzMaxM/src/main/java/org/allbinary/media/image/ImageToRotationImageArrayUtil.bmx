' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses ImageRotationUtil Image Exception

Type ImageToRotationImageArrayUtil Extends JObject
    

    Method jinit_ImageToRotationImageArrayUtil:ImageToRotationImageArrayUtil()
        Return Self
    End Method
    

    Method generate:Image[](image_l:Image, angleIncrement:Int, totalAngle:Int)
        Local imageRotationUtil_l:ImageRotationUtil = ImageRotationUtil_S.getInstance()
        Local totalFrames:Int = totalAngle / JR.nzI(angleIncrement)
        Local imageArray:Image[] = New Image[totalFrames]
        imageArray[0] = image_l
        If 1 Then
            Local index:Int = 1
            #jl1
            While index < totalFrames
            imageArray[index] = imageRotationUtil_l.createRotatedImage(image_l, index * angleIncrement)
                index :+ 1
            Wend
        End If
        Return imageArray
    End Method
End Type

Type ImageToRotationImageArrayUtil_S
    Global jinst:ImageToRotationImageArrayUtil_S
    Field instance:ImageToRotationImageArrayUtil

    Function jc:ImageToRotationImageArrayUtil_S()
        If jinst = Null Then
            jinst = New ImageToRotationImageArrayUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageToRotationImageArrayUtil.jinit_ImageToRotationImageArrayUtil()
    End Method
    

    Function getInstance:ImageToRotationImageArrayUtil()
        Return ImageToRotationImageArrayUtil_S.jc().instance
    End Function
End Type

