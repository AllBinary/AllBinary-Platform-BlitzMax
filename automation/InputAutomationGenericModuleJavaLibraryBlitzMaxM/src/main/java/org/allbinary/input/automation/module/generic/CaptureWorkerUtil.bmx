' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic
' juses LogUtil CommonStrings ProfileActionScriptConditionInterface BasicArrayList JLong Exception

Type CaptureWorkerUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CaptureWorkerUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CaptureWorkerUtil:CaptureWorkerUtil()
        Self.jfields_CaptureWorkerUtil()
        Return Self
    End Method
End Type

Type CaptureWorkerUtil_S
    Global jinst:CaptureWorkerUtil_S

    Function jc:CaptureWorkerUtil_S()
        If jinst = Null Then
            jinst = New CaptureWorkerUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function processProfileActionConditions(vector:BasicArrayList, frame:JLong)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        logUtil_l.putF(commonStrings_l.START, "CaptureWorkerUtil", "processProfileActionConditions")
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local profileActionConditionInterface:ProfileActionScriptConditionInterface = ProfileActionScriptConditionInterface(vector.get(index))
            If profileActionConditionInterface.shouldProcess(frame) Then
                profileActionConditionInterface.process(frame)
            Else
            End If
                index :+ 1
            Wend
        End If
    End Function
End Type

