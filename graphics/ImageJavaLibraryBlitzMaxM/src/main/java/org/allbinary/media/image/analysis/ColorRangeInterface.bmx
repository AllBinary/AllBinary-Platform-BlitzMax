' Generated Code Do Not Modify
' package org.allbinary.media.image.analysis
' juses Color

Interface ColorRangeInterface
    Method getMinRed:Int()
    Method setMinRed(minRed:Int)
    Method getMaxRed:Int()
    Method setMaxRed(maxRed:Int)
    Method getMinGreen:Int()
    Method setMinGreen(minGreen:Int)
    Method getMaxGreen:Int()
    Method setMaxGreen(maxGreen:Int)
    Method getMinBlue:Int()
    Method setMinBlue(minBlue:Int)
    Method getMaxBlue:Int()
    Method setMaxBlue(maxBlue:Int)
    Method isInRange:Int(color_l:Color)
End Interface

Type ColorRangeInterface_S
    Global jinst:ColorRangeInterface_S

    Function jc:ColorRangeInterface_S()
        If jinst = Null Then
            jinst = New ColorRangeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

