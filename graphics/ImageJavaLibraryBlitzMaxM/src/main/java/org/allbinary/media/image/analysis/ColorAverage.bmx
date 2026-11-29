' Generated Code Do Not Modify
' package org.allbinary.media.image.analysis
' juses StringMaker CommonSeps

Type ColorAverage Extends JObject
    Field avgRed_ColorAverage:Float
    Field avgGreen_ColorAverage:Float
    Field avgBlue_ColorAverage:Float
    

    Method jinit_ColorAverage:ColorAverage()
        Self.setAvgRed(0)
        Self.setAvgGreen(0)
        Self.setAvgBlue(0)
        Return Self
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("getAvgRed(): ")
        stringBuffer.appendfloat(Self.getAvgRed())
        stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
        stringBuffer.append("getAvgRed(): ")
        stringBuffer.appendfloat(Self.getAvgRed())
        stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
        stringBuffer.append("getAvgGreen(): ")
        stringBuffer.appendfloat(Self.getAvgGreen())
        stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
        Return stringBuffer.toString()
    End Method
    

    Method getAvgRed:Float()
        Return Self.avgRed_ColorAverage
    End Method
    

    Method setAvgRed(avgRed:Float)
        Self.avgRed_ColorAverage = avgRed
    End Method
    

    Method getAvgGreen:Float()
        Return Self.avgGreen_ColorAverage
    End Method
    

    Method setAvgGreen(avgGreen:Float)
        Self.avgGreen_ColorAverage = avgGreen
    End Method
    

    Method getAvgBlue:Float()
        Return Self.avgBlue_ColorAverage
    End Method
    

    Method setAvgBlue(avgBlue:Float)
        Self.avgBlue_ColorAverage = avgBlue
    End Method
End Type

Type ColorAverage_S
    Global jinst:ColorAverage_S

    Function jc:ColorAverage_S()
        If jinst = Null Then
            jinst = New ColorAverage_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

