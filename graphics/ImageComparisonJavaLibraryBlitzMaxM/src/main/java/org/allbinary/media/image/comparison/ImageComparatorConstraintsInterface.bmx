' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison
' juses Rectangle GPoint Color BufferedImage Exception

Interface ImageComparatorConstraintsInterface
    Method getMaxNonMatchingPixelDeltas:Int()
    Method isCollisionWithAvoidRectangles:Int(rectangle_l:Rectangle)
    Method isCollisionWithAvoidRectangles:Int(point:GPoint)
    Method isColorAllowed:Int(frame:Int, point:GPoint, color_l:Color)
    Method isImageValid:Int(bufferedImage_l:BufferedImage)
    Method isFrameAllowed:Int(frame:Int)
End Interface

Type ImageComparatorConstraintsInterface_S
    Global jinst:ImageComparatorConstraintsInterface_S

    Function jc:ImageComparatorConstraintsInterface_S()
        If jinst = Null Then
            jinst = New ImageComparatorConstraintsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

