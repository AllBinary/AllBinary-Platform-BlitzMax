' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses Dimension Rectangle JLong BufferedImage Exception

Interface MotionRectangleConstraintsInterface
    Method getMaxMotionRectangles:Int()
    Method getMinDimension:Dimension()
    Method getMinArea:Int()
    Method getMaxDimension:Dimension()
    Method isTooSmall:Int(rectangle_l:Rectangle)
    Method isAreaTooSmall:Int(rectangle_l:Rectangle)
    Method isTooBig:Int(rectangle_l:Rectangle)
    Method isValid:Int(frame:JLong, bufferedImage_l:BufferedImage, rectangle_l:Rectangle)
End Interface

Type MotionRectangleConstraintsInterface_S
    Global jinst:MotionRectangleConstraintsInterface_S

    Function jc:MotionRectangleConstraintsInterface_S()
        If jinst = Null Then
            jinst = New MotionRectangleConstraintsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

