' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses TimeDelayHelper JInteger GameTickTimeDelayHelperFactory GameTickTimeDelayHelper ScaleFactorFactory StringUtil PrimitiveLongSingleton JLong StringMaker CommonSeps

Type BaseGameStatistics Extends JObject
    Field timeDelayHelper_BaseGameStatistics_t:TimeDelayHelper
    Field updateDelayHelper_BaseGameStatistics:TimeDelayHelper
    Field totalRefreshes_BaseGameStatistics:Long
    Field totalFrames_BaseGameStatistics:Long
    Field gameTickTimeDelayHelper_t:GameTickTimeDelayHelper
    Field DEFAULT_SCALE_FACTOR_BaseGameStatistics:Int
    Field NOT_:String
    Field EMPTY_STRING_BaseGameStatistics:String
    Field STRING_ARRAY_BaseGameStatistics:String[]
    Field SPACE_CHAR_BaseGameStatistics:Int
    Field PLUS_CHAR_BaseGameStatistics:Int
    Field X_CHAR_BaseGameStatistics:Int
    Field CHAR_ARRAY_BaseGameStatistics:Int[][]
    Field primitiveLongSingleton_BaseGameStatistics_t:PrimitiveLongSingleton

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BaseGameStatistics()
        Self.timeDelayHelper_BaseGameStatistics_t = New TimeDelayHelper.jinit_TimeDelayHelper(JInteger_S.jc().MAX_VALUE)
        Self.updateDelayHelper_BaseGameStatistics = New TimeDelayHelper.jinit_TimeDelayHelper(2000)
        Self.gameTickTimeDelayHelper_t = GameTickTimeDelayHelperFactory_S.getInstance()
        Self.DEFAULT_SCALE_FACTOR_BaseGameStatistics = ScaleFactorFactory_S.getInstance().DEFAULT_SCALE_FACTOR
        Self.NOT_ = "Not enough Time to Calculate"
        Self.EMPTY_STRING_BaseGameStatistics = StringUtil_S.getInstance().EMPTY_STRING
        Self.STRING_ARRAY_BaseGameStatistics = [String(" Total Time: "), String(Self.EMPTY_STRING_BaseGameStatistics), String(" Total Frames: "), String(Self.EMPTY_STRING_BaseGameStatistics), String(" Frames/10 Sec: "), String(Self.EMPTY_STRING_BaseGameStatistics), String(" Total Paints: "), String(Self.EMPTY_STRING_BaseGameStatistics), String(" Paints/10 Sec: "), String(Self.EMPTY_STRING_BaseGameStatistics)]
        Self.SPACE_CHAR_BaseGameStatistics = Asc(" ")
        Self.PLUS_CHAR_BaseGameStatistics = Asc("+")
        Self.X_CHAR_BaseGameStatistics = Asc("X")
        Self.CHAR_ARRAY_BaseGameStatistics = [[Int(Asc("F")), Int(Asc("r")), Int(Asc("a")), Int(Asc("m")), Int(Asc("e")), Int(Asc("s")), Int(Asc("/")), Int(Asc("1")), Int(Asc("0")), Int(Asc(" ")), Int(Asc("S")), Int(Asc("e")), Int(Asc("c")), Int(Asc(":"))], [Int(Asc("X")), Int(Asc("X"))], [Int(Asc("P")), Int(Asc("a")), Int(Asc("i")), Int(Asc("n")), Int(Asc("t")), Int(Asc("s")), Int(Asc("/")), Int(Asc("1")), Int(Asc("0")), Int(Asc(" ")), Int(Asc("S")), Int(Asc("e")), Int(Asc("c")), Int(Asc(":"))], [Int(Asc("X")), Int(Asc("X"))]]
        Self.primitiveLongSingleton_BaseGameStatistics_t = PrimitiveLongSingleton_S.getInstance()
    End Method
    

    Method jinit_BaseGameStatistics:BaseGameStatistics()
        Self.jfields_BaseGameStatistics()
        Return Self
    End Method
    

    Method init()
        Self.timeDelayHelper_BaseGameStatistics_t.setStartTimeTNT()
        Self.totalRefreshes_BaseGameStatistics = 0:Long
        Self.totalFrames_BaseGameStatistics = 0:Long
    End Method
    

    Method add(string__l:String)
    End Method
    

    Method process()
    End Method
    

    Method nextFrame()
        Self.totalFrames_BaseGameStatistics :+ 1
    End Method
    

    Method nextRefresh()
        Self.totalRefreshes_BaseGameStatistics :+ 1
    End Method
    

    Method getRefreshRate:Int()
        Local elapsed:Long = Self.timeDelayHelper_BaseGameStatistics_t.getElapsed(Self.gameTickTimeDelayHelper_t.startTime)
        If elapsed > 1:Long Then
            Local time:Int = JR.toShort(Int((Self.totalRefreshes_BaseGameStatistics / JR.nzL((elapsed Sar Self.DEFAULT_SCALE_FACTOR_BaseGameStatistics)))))
            Return time
        Else
            Return 0
        End If
        Return 0
    End Method
    

    Method getTimeDelayHelper:TimeDelayHelper()
        Return Self.timeDelayHelper_BaseGameStatistics_t
    End Method
    

    Method to2DCharArray:Int[][]()
        Local totalTime:Long = Self.timeDelayHelper_BaseGameStatistics_t.getElapsed(Self.gameTickTimeDelayHelper_t.startTime)
        totalTime = (totalTime Sar Self.DEFAULT_SCALE_FACTOR_BaseGameStatistics)
        If (totalTime > 0:Long) And Self.updateDelayHelper_BaseGameStatistics.isTime(Self.gameTickTimeDelayHelper_t.startTime) Then
            Local framesPerSec:Int = Int((Self.totalFrames_BaseGameStatistics / JR.nzL(totalTime)))
            If framesPerSec < 10 Then
                Self.CHAR_ARRAY_BaseGameStatistics[1][0] = Self.SPACE_CHAR_BaseGameStatistics
                Self.CHAR_ARRAY_BaseGameStatistics[1][1] = Self.primitiveLongSingleton_BaseGameStatistics_t.NUMBER_CHAR_ARRAY[framesPerSec]
            ElseIf framesPerSec < 100 Then
                Local tens:Int = framesPerSec / 10
                Local removeTens:Int = tens * 10
                Self.CHAR_ARRAY_BaseGameStatistics[1][0] = Self.primitiveLongSingleton_BaseGameStatistics_t.NUMBER_CHAR_ARRAY[tens]
                Self.CHAR_ARRAY_BaseGameStatistics[1][1] = Self.primitiveLongSingleton_BaseGameStatistics_t.NUMBER_CHAR_ARRAY[framesPerSec - removeTens]
            Else
                Self.CHAR_ARRAY_BaseGameStatistics[1][0] = Self.PLUS_CHAR_BaseGameStatistics
                Self.CHAR_ARRAY_BaseGameStatistics[1][1] = Self.PLUS_CHAR_BaseGameStatistics
            End If
            Local refreshesPerSec:Int = Int((Self.totalRefreshes_BaseGameStatistics / JR.nzL(totalTime)))
            If refreshesPerSec < 10 Then
                Self.CHAR_ARRAY_BaseGameStatistics[3][0] = Self.X_CHAR_BaseGameStatistics
                Self.CHAR_ARRAY_BaseGameStatistics[3][1] = Self.primitiveLongSingleton_BaseGameStatistics_t.NUMBER_CHAR_ARRAY[refreshesPerSec]
            ElseIf refreshesPerSec < 100 Then
                Local tens:Int = refreshesPerSec / 10
                Local removeTens:Int = tens * 10
                Self.CHAR_ARRAY_BaseGameStatistics[3][0] = Self.primitiveLongSingleton_BaseGameStatistics_t.NUMBER_CHAR_ARRAY[refreshesPerSec / 10]
                Self.CHAR_ARRAY_BaseGameStatistics[3][1] = Self.primitiveLongSingleton_BaseGameStatistics_t.NUMBER_CHAR_ARRAY[refreshesPerSec - removeTens]
            Else
                Self.CHAR_ARRAY_BaseGameStatistics[3][0] = Self.PLUS_CHAR_BaseGameStatistics
                Self.CHAR_ARRAY_BaseGameStatistics[3][1] = Self.PLUS_CHAR_BaseGameStatistics
            End If
        End If
        Return Self.CHAR_ARRAY_BaseGameStatistics
    End Method
    

    Method toStringArray:String[]()
        Local totalTime:Long = Self.timeDelayHelper_BaseGameStatistics_t.getElapsed(Self.gameTickTimeDelayHelper_t.startTime)
        totalTime = (totalTime / 10000:Long)
        If totalTime > 0:Long Then
            Self.STRING_ARRAY_BaseGameStatistics[1] = JLong_S.toString(totalTime)
            Self.STRING_ARRAY_BaseGameStatistics[3] = JLong_S.toString(Self.totalFrames_BaseGameStatistics)
            Self.STRING_ARRAY_BaseGameStatistics[5] = JLong_S.toString(Self.totalFrames_BaseGameStatistics / JR.nzL(totalTime))
            Self.STRING_ARRAY_BaseGameStatistics[7] = JLong_S.toString(Self.totalRefreshes_BaseGameStatistics)
            Self.STRING_ARRAY_BaseGameStatistics[9] = JLong_S.toString(Self.totalRefreshes_BaseGameStatistics / JR.nzL(totalTime))
        Else
            Local string__l:String = Self.EMPTY_STRING_BaseGameStatistics
            Self.STRING_ARRAY_BaseGameStatistics[1] = string__l
            Self.STRING_ARRAY_BaseGameStatistics[3] = string__l
            Self.STRING_ARRAY_BaseGameStatistics[5] = string__l
            Self.STRING_ARRAY_BaseGameStatistics[7] = string__l
            Self.STRING_ARRAY_BaseGameStatistics[9] = string__l
        End If
        Return Self.STRING_ARRAY_BaseGameStatistics
    End Method
    

    Method toStringAt:String(totalTime:Long)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.STRING_ARRAY_BaseGameStatistics[0])
        stringBuffer.appendlong(totalTime)
        stringBuffer.append(Self.STRING_ARRAY_BaseGameStatistics[2])
        stringBuffer.appendlong(Self.totalFrames_BaseGameStatistics)
        stringBuffer.append(Self.STRING_ARRAY_BaseGameStatistics[4])
        stringBuffer.appendlong(Self.totalFrames_BaseGameStatistics / JR.nzL(totalTime))
        If Self.totalRefreshes_BaseGameStatistics > 0:Long Then
            stringBuffer.append(Self.STRING_ARRAY_BaseGameStatistics[6])
            stringBuffer.appendlong(Self.totalRefreshes_BaseGameStatistics)
            stringBuffer.append(Self.STRING_ARRAY_BaseGameStatistics[8])
            stringBuffer.appendlong(Self.totalRefreshes_BaseGameStatistics / JR.nzL(totalTime))
            stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
        End If
        Return stringBuffer.toString()
    End Method
    

    Method toString:String()
        Local totalTime:Long = Self.timeDelayHelper_BaseGameStatistics_t.getElapsed(Self.gameTickTimeDelayHelper_t.startTime)
        totalTime = (totalTime / 1000:Long)
        If totalTime > 0:Long Then
            Return Self.toStringAt(totalTime)
        Else
            Return Self.NOT_
        End If
        Return ""
    End Method
End Type

Type BaseGameStatistics_S
    Global jinst:BaseGameStatistics_S

    Function jc:BaseGameStatistics_S()
        If jinst = Null Then
            jinst = New BaseGameStatistics_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

