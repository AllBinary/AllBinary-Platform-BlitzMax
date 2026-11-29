' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.constraints
' juses MotionRectangleConstraints Dimension JInteger JLong BufferedImage Rectangle

Type NoMotionRectangleConstraints Extends MotionRectangleConstraints
    

    Method jinit_NoMotionRectangleConstraints:NoMotionRectangleConstraints()
        Self.jinit_MotionRectangleConstraints()
        Self.setMinDimension(New Dimension.jinit_Dimension(0, 0))
        Self.setMinArea(0)
        Self.setMaxDimension(New Dimension.jinit_Dimension(JInteger_S.jc().MAX_VALUE, JInteger_S.jc().MAX_VALUE))
        Self.setMaxMotionRectangles(JInteger_S.jc().MAX_VALUE)
        Return Self
    End Method
    

    Method isValid:Int(frame:JLong, bufferedImage_l:BufferedImage, rectangle_l:Rectangle)
        Return True
    End Method
End Type

Type NoMotionRectangleConstraints_S
    Global jinst:NoMotionRectangleConstraints_S

    Function jc:NoMotionRectangleConstraints_S()
        If jinst = Null Then
            jinst = New NoMotionRectangleConstraints_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

