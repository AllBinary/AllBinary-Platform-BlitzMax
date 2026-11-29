' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison
' juses ImageComparatorConstraintsInterface ColorCacheFactory AutomaticCacheInterface JInteger ColorCacheable Color JMath PixelDeltaFactory ImageComparisonResult GPoint Exception StringUtil BufferedImage JLong PointFactory

Type ImageComparator Extends JObject
    Field imageComparatorConstraintsInterface_ImageComparator_t:ImageComparatorConstraintsInterface
    

    Method jinit_ImageComparator:ImageComparator(imageComparatorConstraintsInterface_l:ImageComparatorConstraintsInterface)
        Self.imageComparatorConstraintsInterface_ImageComparator_t = imageComparatorConstraintsInterface_l
        Return Self
    End Method
    

    Method process(imageComparisonInfo:ImageComparisonResult, point:GPoint)
        Local isCollsionWithAvoidRectangles:Int = Self.imageComparatorConstraintsInterface_ImageComparator_t.isCollisionWithAvoidRectangles(point)
        If (Not isCollsionWithAvoidRectangles) Then
            Local rgb1:Int = imageComparisonInfo.getBufferedImages()[0].getRGB(point.getX(), point.getY())
            Local rgb2:Int = imageComparisonInfo.getBufferedImages()[1].getRGB(point.getX(), point.getY())
            Local automaticCacheInterface_l:AutomaticCacheInterface = ColorCacheFactory_S.getInstance()
            Local colorInteger:JInteger = JInteger_S.valueOf(rgb1)
            Local colorCacheable_l:ColorCacheable = ColorCacheable(automaticCacheInterface_l.get(colorInteger))
            Local color_l:Color = colorCacheable_l.getColor()
            Local colorInteger2:JInteger = JInteger_S.valueOf(rgb2)
            Local colorCacheable2:ColorCacheable = ColorCacheable(automaticCacheInterface_l.get(colorInteger))
            Local color2:Color = colorCacheable_l.getColor()
            If Self.imageComparatorConstraintsInterface_ImageComparator_t.isColorAllowed(0, point, color_l) Or Self.imageComparatorConstraintsInterface_ImageComparator_t.isColorAllowed(1, point, color2) Then
                If JMath_S.abs(rgb1 - rgb2) <= imageComparisonInfo.getTolerance() Then
                    imageComparisonInfo.pixelsThatMatch :+ 1
                Else
                    imageComparisonInfo.add(PixelDeltaFactory_S.getInstance(point.getX(), point.getY(), rgb1, rgb2))
                End If
            End If
        Else
            imageComparisonInfo.pixelsIgnored :+ 1
        End If
    End Method
    

    Method compare:ImageComparisonResult(bufferedImage1:BufferedImage, bufferedImage2:BufferedImage, frameOne:JLong, frameTwo:JLong, tolerance:Int)
        Return Self.compare(bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance, StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method compare:ImageComparisonResult(bufferedImage1:BufferedImage, bufferedImage2:BufferedImage, frameOne:JLong, frameTwo:JLong, tolerance:Int, name:String)
        If (bufferedImage1 = Null) Or (bufferedImage2 = Null) Then
            Throw New Exception.jinit_Exception("Input images must not be null.")
        End If
        Local imageComparisonInfo:ImageComparisonResult = New ImageComparisonResult.jinit_ImageComparisonResult(name, bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance)
        If 1 Then
            Local indexY:Int = 0
            #jl1
            While indexY < imageComparisonInfo.imageHeight
            If 1 Then
                Local indexX:Int = 0
                #jl2
                While indexX < imageComparisonInfo.imageWidth
                Self.process(imageComparisonInfo, PointFactory_S.getInstance().createXY(indexX, indexY))
                If imageComparisonInfo.getNonMatchingPixelVector().size() > Self.imageComparatorConstraintsInterface_ImageComparator_t.getMaxNonMatchingPixelDeltas() Then
                    Exit jl2
                End If
                    indexX :+ 1
                Wend
            End If
                indexY :+ 1
            Wend
        End If
        Return imageComparisonInfo
    End Method
End Type

Type ImageComparator_S
    Global jinst:ImageComparator_S

    Function jc:ImageComparator_S()
        If jinst = Null Then
            jinst = New ImageComparator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

