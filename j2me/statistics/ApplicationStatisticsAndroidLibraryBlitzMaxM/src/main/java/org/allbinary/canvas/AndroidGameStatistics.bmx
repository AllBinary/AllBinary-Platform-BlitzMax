' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses BaseGameStatistics BaseViewWrapper StringUtil ViewWrapper View JLong StringMaker

Type AndroidGameStatistics Extends BaseGameStatistics
    Field view_AndroidGameStatistics:BaseViewWrapper
    Field totalOnDraws_AndroidGameStatistics:Long
    Field ANDROID_STRING_ARRAY_AndroidGameStatistics:String[]
    Field TOTAL_ONDRAWS_AndroidGameStatistics:String
    Field ONDRAWS_RATE_AndroidGameStatistics:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidGameStatistics()
        Self.view_AndroidGameStatistics = BaseViewWrapper_S.jc().NULL_VIEW_WRAPPER
        Self.ANDROID_STRING_ARRAY_AndroidGameStatistics = New String[14]
        Self.TOTAL_ONDRAWS_AndroidGameStatistics = " Total onDraws: "
        Self.ONDRAWS_RATE_AndroidGameStatistics = " onDraws(/10) Sec: "
    End Method
    

    Method jinit_AndroidGameStatistics:AndroidGameStatistics()
        Self.jinit_BaseGameStatistics()
        Self.jfields_AndroidGameStatistics()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < Self.ANDROID_STRING_ARRAY_AndroidGameStatistics.Length
            Self.ANDROID_STRING_ARRAY_AndroidGameStatistics[index] = stringUtil_l.EMPTY_STRING
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method initView(view_l:View)
        Super.init()
        Self.view_AndroidGameStatistics = New ViewWrapper.jinit_ViewWrapper(view_l)
        Self.totalOnDraws_AndroidGameStatistics = 0:Long
    End Method
    

    Method process()
        Self.view_AndroidGameStatistics.postInvalidate()
    End Method
    

    Method nextOnDraw()
        Self.totalOnDraws_AndroidGameStatistics :+ 1
    End Method
    

    Method toStringArray:String[]()
        Local stringArray:String[] = Super.toStringArray()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < stringArray.Length
            Self.ANDROID_STRING_ARRAY_AndroidGameStatistics[index] = stringArray[index]
                index :+ 1
            Wend
        End If
        Local totalTime:Long = Self.getTimeDelayHelper().getElapsed(Self.gameTickTimeDelayHelper_t.startTime)
        totalTime = (totalTime / 10000:Long)
        Self.ANDROID_STRING_ARRAY_AndroidGameStatistics[10] = Self.TOTAL_ONDRAWS_AndroidGameStatistics
        Self.ANDROID_STRING_ARRAY_AndroidGameStatistics[11] = JLong_S.toString(Self.totalOnDraws_AndroidGameStatistics)
        Self.ANDROID_STRING_ARRAY_AndroidGameStatistics[12] = Self.ONDRAWS_RATE_AndroidGameStatistics
        Self.ANDROID_STRING_ARRAY_AndroidGameStatistics[13] = JLong_S.toString(Self.totalOnDraws_AndroidGameStatistics / totalTime)
        Return Self.ANDROID_STRING_ARRAY_AndroidGameStatistics
    End Method
    

    Method toString:String()
        Local totalTime:Long = Self.getTimeDelayHelper().getElapsed(Self.gameTickTimeDelayHelper_t.startTime)
        totalTime = (totalTime / 1000:Long)
        If totalTime > 0:Long Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Super.toStringAt(totalTime))
            If Self.totalOnDraws_AndroidGameStatistics > 0:Long Then
                stringBuffer.append(Self.TOTAL_ONDRAWS_AndroidGameStatistics)
                stringBuffer.append(JLong_S.toString(Self.totalOnDraws_AndroidGameStatistics))
                stringBuffer.append(Self.ONDRAWS_RATE_AndroidGameStatistics)
                Local drawsOverTime:String = JLong_S.toString(Self.totalOnDraws_AndroidGameStatistics / totalTime)
                stringBuffer.append(drawsOverTime)
            End If
            Return stringBuffer.toString()
        Else
            Return Self.NOT_
        End If
        Return ""
    End Method
End Type

Type AndroidGameStatistics_S
    Global jinst:AndroidGameStatistics_S

    Function jc:AndroidGameStatistics_S()
        If jinst = Null Then
            jinst = New AndroidGameStatistics_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

