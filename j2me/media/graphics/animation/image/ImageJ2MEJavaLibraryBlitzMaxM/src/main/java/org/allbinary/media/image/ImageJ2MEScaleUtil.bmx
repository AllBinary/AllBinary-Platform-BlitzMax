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
        Local sourceWidth:Int = image_l.getWidth()
        Local sourceHeight:Int = image_l.getHeight()
        Local originalData:Int[] = New Int[image_l.getWidth() * image_l.getHeight()]
        Local jhaN70887:Int = image_l.getWidth(); Local jhaN70911:Int = image_l.getWidth(); image_l.getRGB(originalData, 0, jhaN70887, 0, 0, jhaN70911, image_l.getHeight())
        Local scaledData:Int[] = New Int[width * height]
        Local heightRatioFactor:Int = (8 * sourceHeight) / JR.nzI(height)
        Local widthRatioFactor:Int = (8 * sourceWidth) / JR.nzI(width)
        Local scaledIndex:Int = scaledData.Length - 1
        Local dx:Int = 0
        Local dy:Int = 0
        If 1 Then
            Local index:Int = height
            #jl2
            While JR.preAddI(index, -1) >= 0
            dy = (index * heightRatioFactor) Sar 3
            If 1 Then
                Local index2:Int = width
                #jl3
                While JR.preAddI(index2, -1) >= 0
                dx = (index2 * widthRatioFactor) Sar 3
                JR.ptrI(scaledData, JR.postAddI(scaledIndex, -1))[0] = originalData[(sourceWidth * dy) + dx]
                Wend
            End If
            Wend
        End If
        Local scaledImage:Image = Image_S.createRGBImage(scaledData, width, height, True)
        Return scaledImage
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

