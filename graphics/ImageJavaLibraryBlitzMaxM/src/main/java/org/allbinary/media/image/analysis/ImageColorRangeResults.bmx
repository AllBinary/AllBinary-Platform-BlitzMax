' Generated Code Do Not Modify
' package org.allbinary.media.image.analysis
' juses ColorRangeInterface ColorRange

Type ImageColorRangeResults Extends JObject
    Field colorRangeInterface_ImageColorRangeResults_t:ColorRangeInterface
    Field matchingPixelsChecked_ImageColorRangeResults:Long
    Field totalPixelsChecked_ImageColorRangeResults:Long
    

    Method jinit_ImageColorRangeResults:ImageColorRangeResults()
        Self.setColorRangeInterface(jcast_ImageColorRangeResults_colorrangeinterface(New ColorRange.jinit_ColorRange()))
        Return Self
    End Method
    

    Method getColorRangeInterface:ColorRangeInterface()
        Return Self.colorRangeInterface_ImageColorRangeResults_t
    End Method
    

    Method setColorRangeInterface(colorRangeInterface_l:ColorRangeInterface)
        Self.colorRangeInterface_ImageColorRangeResults_t = colorRangeInterface_l
    End Method
    

    Method getMatchingPixelsChecked:Long()
        Return Self.matchingPixelsChecked_ImageColorRangeResults
    End Method
    

    Method setMatchingPixelsChecked(matchingPixelsChecked:Long)
        Self.matchingPixelsChecked_ImageColorRangeResults = matchingPixelsChecked
    End Method
    

    Method addMatchingPixelsChecked()
        Self.matchingPixelsChecked_ImageColorRangeResults :+ 1
    End Method
    

    Method getTotalPixelsChecked:Long()
        Return Self.totalPixelsChecked_ImageColorRangeResults
    End Method
    

    Method addTotalPixelsChecked()
        Self.totalPixelsChecked_ImageColorRangeResults :+ 1
    End Method
    

    Method setTotalPixelsChecked(totalPixelsChecked:Long)
        Self.totalPixelsChecked_ImageColorRangeResults = totalPixelsChecked
    End Method
    

    Method getPercent:Float()
        Return (Float(Self.getMatchingPixelsChecked()) / Float(Self.getTotalPixelsChecked()))
    End Method
End Type

Type ImageColorRangeResults_S
    Global jinst:ImageColorRangeResults_S

    Function jc:ImageColorRangeResults_S()
        If jinst = Null Then
            jinst = New ImageColorRangeResults_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_ImageColorRangeResults_colorrangeinterface:ColorRangeInterface(o:Object)
    Return ColorRangeInterface(o)
End Function

