' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses Image Exception

Type ImageJ2MEScaleUtil Extends JObject
    

    Method jinit_ImageJ2MEScaleUtil:ImageJ2MEScaleUtil()
        Return Self
    End Method
    

    Method scaleArray:Image[](images:Image[], width:Int, height:Int)
        Local scaledImages:Image[] = New Image[images.Length]
        If 1 Then
            Local index:Int = images.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            scaledImages[index] = Self.scale(images[index], width, height)
            Wend
        End If
        Return scaledImages
    End Method
    

    Method scale:Image(image_l:Image, width:Int, height:Int)
        Return image_l
    End Method
End Type

Type ImageJ2MEScaleUtil_S
    Global jinst:ImageJ2MEScaleUtil_S
    Field instance:ImageJ2MEScaleUtil

    Function jc:ImageJ2MEScaleUtil_S()
        If jinst = Null Then
            jinst = New ImageJ2MEScaleUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageJ2MEScaleUtil.jinit_ImageJ2MEScaleUtil()
    End Method
    

    Function getInstance:ImageJ2MEScaleUtil()
        Return ImageJ2MEScaleUtil_S.jc().instance
    End Function
End Type

