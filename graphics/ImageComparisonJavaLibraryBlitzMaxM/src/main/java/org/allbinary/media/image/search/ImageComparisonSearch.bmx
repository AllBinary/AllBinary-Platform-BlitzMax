' Generated Code Do Not Modify
' package org.allbinary.media.image.search
' juses LogUtil CommonStrings BasicArrayList BufferedImage BasicArrayListD ImageUtil PixelDelta

Type ImageComparisonSearch Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field isSameHeight:Int
    Field isSameWidth:Int
    Field pixelsThatMatch:Int
    Field pixelsIgnored:Int
    Field imageHeight:Int
    Field imageWidth:Int
    Field tolerance_ImageComparisonSearch:Int
    Field nonMatchingPixelVector_ImageComparisonSearch:BasicArrayList
    Field bufferedImages_ImageComparisonSearch:BufferedImage[]
    Field matchingPercent_ImageComparisonSearch:Float

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageComparisonSearch()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.matchingPercent_ImageComparisonSearch = Float(-1)
    End Method
    

    Method jinit_ImageComparisonSearch:ImageComparisonSearch(bufferedImage_l:BufferedImage, bufferedImage2:BufferedImage, tolerance:Int)
        Self.jfields_ImageComparisonSearch()
        Self.nonMatchingPixelVector_ImageComparisonSearch = New BasicArrayListD.jinit_BasicArrayListD()
        Self.setBufferedImages(New BufferedImage[2])
        Self.getBufferedImages()[0] = bufferedImage_l
        Self.getBufferedImages()[1] = bufferedImage2
        Self.imageHeight = bufferedImage_l.getHeight()
        Self.imageWidth = bufferedImage_l.getWidth()
        If bufferedImage_l.getHeight() <> bufferedImage2.getHeight() Then
            Self.isSameHeight = False
            If Self.imageHeight > bufferedImage2.getHeight() Then
                Self.imageHeight = bufferedImage2.getHeight()
            End If
        Else
            Self.isSameHeight = True
        End If
        If bufferedImage_l.getWidth() <> bufferedImage2.getWidth() Then
            Self.isSameWidth = False
            If Self.imageWidth > bufferedImage2.getWidth() Then
                Self.imageWidth = bufferedImage2.getWidth()
            End If
        Else
            Self.isSameWidth = True
        End If
        If (Not Self.isSameWidth) Or (Not Self.isSameHeight) Then
            Local imageUtil_l:ImageUtil = ImageUtil_S.getInstance()
            Self.logUtil_t.putF("Images were not the same size? Most likely a resolution change.", Self, Self.commonStrings_t.CONSTRUCTOR)
            Self.logUtil_t.putF("1: " + imageUtil_l.toString(bufferedImage_l), Self, Self.commonStrings_t.CONSTRUCTOR)
            Self.logUtil_t.putF("2: " + imageUtil_l.toString(bufferedImage2), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method getMatchingPercent:Float()
        If Self.matchingPercent_ImageComparisonSearch = Float(-1) Then
            Self.matchingPercent_ImageComparisonSearch = Float(Self.pixelsThatMatch) / Float((Self.imageWidth * Self.imageHeight))
        End If
        Return Self.matchingPercent_ImageComparisonSearch
    End Method
    

    Method add(pixel:PixelDelta)
        Self.nonMatchingPixelVector_ImageComparisonSearch.add(pixel)
    End Method
    

    Method getNonMatchingPixelVector:BasicArrayList()
        Return Self.nonMatchingPixelVector_ImageComparisonSearch
    End Method
    

    Method toString:String()
        Return (((((((("ImageComparisonInfo: " + " Number Of Matching Pixels: ") + String(Self.pixelsThatMatch)) + "~nNumber Of Non-Matching Pixels: ") + String(Self.getNonMatchingPixelVector().size())) + "~nNumber Of Pixels Ignored: ") + String(Self.pixelsIgnored)) + "~nMatching Percentage: ") + JR.fstr(Self.getMatchingPercent()))
    End Method
    

    Method getBufferedImages:BufferedImage[]()
        Return Self.bufferedImages_ImageComparisonSearch
    End Method
    

    Method setBufferedImages(bufferedImages:BufferedImage[])
        Self.bufferedImages_ImageComparisonSearch = bufferedImages
    End Method
    

    Method getTolerance:Int()
        Return Self.tolerance_ImageComparisonSearch
    End Method
    

    Method setTolerance(tolerance:Int)
        Self.tolerance_ImageComparisonSearch = tolerance
    End Method
End Type

Type ImageComparisonSearch_S
    Global jinst:ImageComparisonSearch_S

    Function jc:ImageComparisonSearch_S()
        If jinst = Null Then
            jinst = New ImageComparisonSearch_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

