' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison
' juses LogUtil CommonStrings BufferedImage BasicArrayList JLong BasicArrayListD ImageUtil PixelDelta StringMaker

Type ImageComparisonResult Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field bufferedImages_ImageComparisonResult:BufferedImage[]
    Field name:String
    Field isSameHeight:Int
    Field isSameWidth:Int
    Field imageHeight:Int
    Field imageWidth:Int
    Field nonMatchingPixelVector_ImageComparisonResult:BasicArrayList
    Field frameOne_ImageComparisonResult:JLong
    Field frameTwo_ImageComparisonResult:JLong
    Field pixelsThatMatch:Int
    Field pixelsIgnored:Int
    Field tolerance_ImageComparisonResult:Int
    Field matchingPercent_ImageComparisonResult:Float

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageComparisonResult()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.bufferedImages_ImageComparisonResult = New BufferedImage[2]
        Self.matchingPercent_ImageComparisonResult = Float(-1)
    End Method
    

    Method jinit_ImageComparisonResult:ImageComparisonResult(name:String, bufferedImage_l:BufferedImage, bufferedImage2:BufferedImage, frameOne:JLong, frameTwo:JLong, tolerance:Int)
        Self.jfields_ImageComparisonResult()
        Self.name = name
        Self.nonMatchingPixelVector_ImageComparisonResult = New BasicArrayListD.jinit_BasicArrayListD()
        Self.bufferedImages_ImageComparisonResult[0] = bufferedImage_l
        Self.bufferedImages_ImageComparisonResult[1] = bufferedImage2
        Self.frameOne_ImageComparisonResult = frameOne
        Self.frameTwo_ImageComparisonResult = frameTwo
        Self.setTolerance(0)
        Local imageHeight:Int = bufferedImage_l.getHeight()
        Local imageWidth:Int = bufferedImage_l.getWidth()
        If bufferedImage_l.getHeight() <> bufferedImage2.getHeight() Then
            Self.isSameHeight = False
            If imageHeight > bufferedImage2.getHeight() Then
                imageHeight = bufferedImage2.getHeight()
            End If
        Else
            Self.isSameHeight = True
        End If
        If bufferedImage_l.getWidth() <> bufferedImage2.getWidth() Then
            Self.isSameWidth = False
            If imageWidth > bufferedImage2.getWidth() Then
                imageWidth = bufferedImage2.getWidth()
            End If
        Else
            Self.isSameWidth = True
        End If
        Self.imageWidth = imageWidth
        Self.imageHeight = imageHeight
        If (Not Self.isSameWidth) Or (Not Self.isSameHeight) Then
            Local imageUtil_l:ImageUtil = ImageUtil_S.getInstance()
            Self.logUtil_t.putF("Images were not the same size? Most likely a resolution change.", Self, Self.commonStrings_t.CONSTRUCTOR)
            Self.logUtil_t.putF("1: " + imageUtil_l.toString(bufferedImage_l), Self, Self.commonStrings_t.CONSTRUCTOR)
            Self.logUtil_t.putF("2: " + imageUtil_l.toString(bufferedImage2), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method getMatchingPercent:Float()
        If Self.matchingPercent_ImageComparisonResult = Float(-1) Then
            Self.matchingPercent_ImageComparisonResult = Float(Self.pixelsThatMatch) / Float((Self.imageWidth * Self.imageHeight))
        End If
        Return Self.matchingPercent_ImageComparisonResult
    End Method
    

    Method add(pixel:PixelDelta)
        Self.nonMatchingPixelVector_ImageComparisonResult.add(pixel)
    End Method
    

    Method getNonMatchingPixelVector:BasicArrayList()
        Return Self.nonMatchingPixelVector_ImageComparisonResult
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append("ImageComparisonInfo: ").append(Self.name).append(" Number Of Matching Pixels: ").appendint(Self.pixelsThatMatch).append("~nNumber Of Non-Matching Pixels: ").appendint(Self.getNonMatchingPixelVector().size()).append("~nNumber Of Pixels Ignored: ").appendint(Self.pixelsIgnored).append("~nMatching Percentage: ").appendfloat(Self.getMatchingPercent()).toString()
    End Method
    

    Method getBufferedImages:BufferedImage[]()
        Return Self.bufferedImages_ImageComparisonResult
    End Method
    

    Method getTolerance:Int()
        Return Self.tolerance_ImageComparisonResult
    End Method
    

    Method setTolerance(tolerance:Int)
        Self.tolerance_ImageComparisonResult = tolerance
    End Method
    

    Method getFrameOne:JLong()
        Return Self.frameOne_ImageComparisonResult
    End Method
    

    Method getFrameTwo:JLong()
        Return Self.frameTwo_ImageComparisonResult
    End Method
End Type

Type ImageComparisonResult_S
    Global jinst:ImageComparisonResult_S

    Function jc:ImageComparisonResult_S()
        If jinst = Null Then
            jinst = New ImageComparisonResult_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

