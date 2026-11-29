' Generated Code Do Not Modify
' package org.allbinary.input.automation.module
' juses MotionRectangleConstraintsInterface Dimension Rectangle RuntimeException JLong BufferedImage Exception

Type MotionRectangleConstraints Extends JObject Implements MotionRectangleConstraintsInterface
    Field minDimension_MotionRectangleConstraints:Dimension
    Field maxDimension_MotionRectangleConstraints:Dimension
    Field maxMotionRectangles_MotionRectangleConstraints:Int
    Field minArea_MotionRectangleConstraints:Int
    

    Method jinit_MotionRectangleConstraints:MotionRectangleConstraints()
        Return Self
    End Method
    

    Method getMinDimension:Dimension()
        Return Self.minDimension_MotionRectangleConstraints
    End Method
    

    Method getMaxDimension:Dimension()
        Return Self.maxDimension_MotionRectangleConstraints
    End Method
    

    Method isTooSmall:Int(rectangle_l:Rectangle)
        If (rectangle_l.width < Self.getMinDimension().width) Or (rectangle_l.height < Self.getMinDimension().height) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isAreaTooSmall:Int(rectangle_l:Rectangle)
        If (rectangle_l.width * rectangle_l.height) < Self.getMinArea() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isTooBig:Int(rectangle_l:Rectangle)
        If (rectangle_l.width > Self.getMaxDimension().width) Or (rectangle_l.height > Self.getMaxDimension().height) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isValid:Int(frame:JLong, bufferedImage_l:BufferedImage, rectangle_l:Rectangle)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setMinDimension(minDimension:Dimension)
        Self.minDimension_MotionRectangleConstraints = minDimension
    End Method
    

    Method setMaxDimension(maxDimension:Dimension)
        Self.maxDimension_MotionRectangleConstraints = maxDimension
    End Method
    

    Method getMaxMotionRectangles:Int()
        Return Self.maxMotionRectangles_MotionRectangleConstraints
    End Method
    

    Method setMaxMotionRectangles(maxMotionRectangles:Int)
        Self.maxMotionRectangles_MotionRectangleConstraints = maxMotionRectangles
    End Method
    

    Method getMinArea:Int()
        Return Self.minArea_MotionRectangleConstraints
    End Method
    

    Method setMinArea(minArea:Int)
        Self.minArea_MotionRectangleConstraints = minArea
    End Method
End Type

Type MotionRectangleConstraints_S
    Global jinst:MotionRectangleConstraints_S

    Function jc:MotionRectangleConstraints_S()
        If jinst = Null Then
            jinst = New MotionRectangleConstraints_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

