' Generated Code Do Not Modify
' package org.allbinary.media.image.analysis
' juses ColorRange ColorAverage

Type ImageColorResults Extends JObject
    Field colorRange_ImageColorResults_t:ColorRange
    Field colorAverage_ImageColorResults_t:ColorAverage
    

    Method jinit_ImageColorResults:ImageColorResults()
        Self.setColorRange(New ColorRange.jinit_ColorRange())
        Self.getColorRange().setMaxRed(-1)
        Self.getColorRange().setMaxGreen(-1)
        Self.getColorRange().setMaxBlue(-1)
        Self.getColorRange().setMinRed(256)
        Self.getColorRange().setMinGreen(256)
        Self.getColorRange().setMinBlue(256)
        Self.setColorAverage(New ColorAverage.jinit_ColorAverage())
        Return Self
    End Method
    

    Method getColorRange:ColorRange()
        Return Self.colorRange_ImageColorResults_t
    End Method
    

    Method setColorRange(colorRange_l:ColorRange)
        Self.colorRange_ImageColorResults_t = colorRange_l
    End Method
    

    Method getColorAverage:ColorAverage()
        Return Self.colorAverage_ImageColorResults_t
    End Method
    

    Method setColorAverage(colorAverage_l:ColorAverage)
        Self.colorAverage_ImageColorResults_t = colorAverage_l
    End Method
End Type

Type ImageColorResults_S
    Global jinst:ImageColorResults_S

    Function jc:ImageColorResults_S()
        If jinst = Null Then
            jinst = New ImageColorResults_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

