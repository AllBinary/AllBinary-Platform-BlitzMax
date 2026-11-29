' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil CommonStrings JInteger BufferedImage ImageJ2SERotationUtil ImageProcessorInput ImageProcessedVisitor IOException

Type ImageArrayRotationUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_ImageArrayRotationUtil_t:CommonStrings
    Field TOTAL_ANGLE_ImageArrayRotationUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageArrayRotationUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ImageArrayRotationUtil_t = CommonStrings_S.getInstance()
        Self.TOTAL_ANGLE_ImageArrayRotationUtil = "totalAngle: "
    End Method

    Method jinit_ImageArrayRotationUtil:ImageArrayRotationUtil()
        Self.jfields_ImageArrayRotationUtil()
        Return Self
    End Method
    

    Method process(imageProcessorInput_l:ImageProcessorInput, input:String, visitor:ImageProcessedVisitor)
        Local totalAngle:JInteger
        If input = Self.commonStrings_ImageArrayRotationUtil_t.UP Then
            totalAngle = JInteger_S.valueOf(-90)
        ElseIf input = Self.commonStrings_ImageArrayRotationUtil_t.DOWN Then
            totalAngle = JInteger_S.valueOf(90)
        Else
            totalAngle = JInteger_S.valueOf(input)
        End If
        Local generatedBufferedImage:BufferedImage
        Local bufferedImageArray:BufferedImage[] = imageProcessorInput_l.getBufferedImageArray()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < bufferedImageArray.Length
            Self.logUtil_t.putF(Self.TOTAL_ANGLE_ImageArrayRotationUtil + JR.str(totalAngle), Self, Self.commonStrings_ImageArrayRotationUtil_t.RUN)
            generatedBufferedImage = ImageJ2SERotationUtil_S.getInstance().getRotatedImage(bufferedImageArray[index], totalAngle.intValue())
            visitor.visit(generatedBufferedImage, input, index)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type ImageArrayRotationUtil_S
    Global jinst:ImageArrayRotationUtil_S
    Field instance:ImageArrayRotationUtil

    Function jc:ImageArrayRotationUtil_S()
        If jinst = Null Then
            jinst = New ImageArrayRotationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageArrayRotationUtil.jinit_ImageArrayRotationUtil()
    End Method
    

    Function getInstance:ImageArrayRotationUtil()
        Return ImageArrayRotationUtil_S.jc().instance
    End Function
End Type

