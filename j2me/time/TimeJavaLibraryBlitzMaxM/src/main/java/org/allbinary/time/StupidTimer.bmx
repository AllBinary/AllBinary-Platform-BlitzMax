' Generated Code Do Not Modify
' package org.allbinary.time
' juses LogUtil CommonStrings NullUtil ThreadObjectUtil JBoolean Visitor PreLogUtil StringMaker StringUtil Exception TimeDelayHelper

Type StupidTimer Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field nullUtil_t:NullUtil
    Field threadObjectUtil_StupidTimer_t:ThreadObjectUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StupidTimer()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.nullUtil_t = NullUtil_S.getInstance()
        Self.threadObjectUtil_StupidTimer_t = ThreadObjectUtil_S.getInstance()
    End Method

    Method jinit_StupidTimer:StupidTimer()
        Self.jfields_StupidTimer()
        Return Self
    End Method
    

    Method visitBool:Int(visitorInterface:Visitor)
        Local result:JBoolean = JBoolean(visitorInterface.visit(Self.nullUtil_t.NULL_OBJECT))
        Local result2:Int = result.booleanValue()
        Return result2
    End Method
    

    Method visit(visitorInterface:Visitor, timeDelayHelper_l:TimeDelayHelper)
        Local tookTooLong:Int = False
        Local WAITING_FOR:String = "Waiting for: "
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(WAITING_FOR).append(StringUtil_S.getInstance().toString(visitorInterface)).toString(), Self, Self.commonStrings_t.VISIT)
        Local index:Int = 0
        #jl1
        While Self.visitBool(visitorInterface)
            If (index Mod 10) = 0 Then
                PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(WAITING_FOR).appendint(index).toString(), Self, Self.commonStrings_t.VISIT)
            End If
            index :+ 1
            If 1 Then
                Self.threadObjectUtil_StupidTimer_t.waitObjectFor(Self, 1800)
            End If
            If timeDelayHelper_l.isTimeTNT() Then
                tookTooLong = True
                Exit jl1
            End If
        Wend
        If tookTooLong Then
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.VISIT, New Exception.jinit_Exception(New StringMaker.jinit_StringMaker().append("Took Too Long: ").append(StringUtil_S.getInstance().toString(visitorInterface)).toString()))
        Else
            PreLogUtil_S.put(timeDelayHelper_l.toString(), Self, Self.commonStrings_t.VISIT)
        End If
    End Method
    

    Method stopWaiting()
        If 1 Then
            Self.threadObjectUtil_StupidTimer_t.notifyObject(Self)
        End If
    End Method
End Type

Type StupidTimer_S
    Global jinst:StupidTimer_S

    Function jc:StupidTimer_S()
        If jinst = Null Then
            jinst = New StupidTimer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

