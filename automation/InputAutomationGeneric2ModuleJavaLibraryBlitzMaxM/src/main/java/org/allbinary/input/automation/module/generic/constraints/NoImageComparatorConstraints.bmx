' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.constraints
' juses ImageComparatorConstraints JInteger GPoint Color BufferedImage

Type NoImageComparatorConstraints Extends ImageComparatorConstraints
    

    Method jinit_NoImageComparatorConstraints:NoImageComparatorConstraints()
        Self.jinit_ImageComparatorConstraints(1)
        Self.setMaxNonMatchingPixelDeltas(JInteger_S.jc().MAX_VALUE)
        Return Self
    End Method
    

    Method isColorAllowed:Int(frame:Int, point:GPoint, color_l:Color)
        Return True
    End Method
    

    Method isImageValid:Int(bufferedImage_l:BufferedImage)
        Return True
    End Method
End Type

Type NoImageComparatorConstraints_S
    Global jinst:NoImageComparatorConstraints_S

    Function jc:NoImageComparatorConstraints_S()
        If jinst = Null Then
            jinst = New NoImageComparatorConstraints_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

