' Generated Code Do Not Modify
' package org.allbinary.time
' juses TimeDelayHelper

Type NoTimeDelayHelper Extends TimeDelayHelper
    

    Method jinit_NoTimeDelayHelper:NoTimeDelayHelper()
        Self.jinit_TimeDelayHelper(0)
        Return Self
    End Method
    

    Method isTimeTNT:Int()
        Return True
    End Method
    

    Method isTimeSinceTNT:Int(delay:Int)
        Return True
    End Method
    

    Method isTime:Int(currentTime:Long)
        Return True
    End Method
    

    Method isTimeSince:Int(delay:Int, currentTime:Long)
        Return True
    End Method
End Type

Type NoTimeDelayHelper_S
    Global jinst:NoTimeDelayHelper_S
    Field SINGLETON:NoTimeDelayHelper

    Function jc:NoTimeDelayHelper_S()
        If jinst = Null Then
            jinst = New NoTimeDelayHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New NoTimeDelayHelper.jinit_NoTimeDelayHelper()
    End Method
End Type

