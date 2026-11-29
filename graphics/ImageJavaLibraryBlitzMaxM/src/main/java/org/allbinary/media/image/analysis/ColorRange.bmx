' Generated Code Do Not Modify
' package org.allbinary.media.image.analysis
' juses ColorRangeInterface Color StringMaker CommonSeps

Type ColorRange Extends JObject Implements ColorRangeInterface
    Field minRed_ColorRange:Int
    Field maxRed_ColorRange:Int
    Field minGreen_ColorRange:Int
    Field maxGreen_ColorRange:Int
    Field minBlue_ColorRange:Int
    Field maxBlue_ColorRange:Int
    

    Method jinit_ColorRange:ColorRange()
        Self.minRed_ColorRange = 0
        Self.maxRed_ColorRange = 0
        Self.minGreen_ColorRange = 0
        Self.maxGreen_ColorRange = 0
        Self.minBlue_ColorRange = 0
        Self.maxBlue_ColorRange = 0
        Return Self
    End Method
    

    Method getMinRed:Int()
        Return Self.minRed_ColorRange
    End Method
    

    Method setMinRed(minRed:Int)
        Self.minRed_ColorRange = minRed
    End Method
    

    Method getMaxRed:Int()
        Return Self.maxRed_ColorRange
    End Method
    

    Method setMaxRed(maxRed:Int)
        Self.maxRed_ColorRange = maxRed
    End Method
    

    Method getMinGreen:Int()
        Return Self.minGreen_ColorRange
    End Method
    

    Method setMinGreen(minGreen:Int)
        Self.minGreen_ColorRange = minGreen
    End Method
    

    Method getMaxGreen:Int()
        Return Self.maxGreen_ColorRange
    End Method
    

    Method setMaxGreen(maxGreen:Int)
        Self.maxGreen_ColorRange = maxGreen
    End Method
    

    Method getMinBlue:Int()
        Return Self.minBlue_ColorRange
    End Method
    

    Method setMinBlue(minBlue:Int)
        Self.minBlue_ColorRange = minBlue
    End Method
    

    Method getMaxBlue:Int()
        Return Self.maxBlue_ColorRange
    End Method
    

    Method setMaxBlue(maxBlue:Int)
        Self.maxBlue_ColorRange = maxBlue
    End Method
    

    Method isInRange:Int(color_l:Color)
        If (((((color_l.getRed() >= Self.getMinRed()) And (color_l.getRed() <= Self.getMaxRed())) And (color_l.getGreen() >= Self.getMinGreen())) And (color_l.getGreen() <= Self.getMaxGreen())) And (color_l.getBlue() >= Self.getMinBlue())) And (color_l.getBlue() <= Self.getMaxBlue()) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("getMinRed(): ")
        stringBuffer.appendint(Self.getMinRed())
        stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
        stringBuffer.append("getMaxRed(): ")
        stringBuffer.appendint(Self.getMaxRed())
        stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
        stringBuffer.append("getMinGreen(): ")
        stringBuffer.appendint(Self.getMinGreen())
        stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
        stringBuffer.append("getMaxGreen(): ")
        stringBuffer.appendint(Self.getMaxGreen())
        stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
        stringBuffer.append("getMinBlue(): ")
        stringBuffer.appendint(Self.getMinGreen())
        stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
        stringBuffer.append("getMaxBlue(): ")
        stringBuffer.appendint(Self.getMaxBlue())
        Return stringBuffer.toString()
    End Method
End Type

Type ColorRange_S
    Global jinst:ColorRange_S

    Function jc:ColorRange_S()
        If jinst = Null Then
            jinst = New ColorRange_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

