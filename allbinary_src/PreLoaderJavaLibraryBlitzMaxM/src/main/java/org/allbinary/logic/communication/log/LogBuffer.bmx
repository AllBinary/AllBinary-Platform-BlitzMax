' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses LogUtil BasicArrayList BasicArrayListD Log

Type LogBuffer Extends JObject
    Field logUtil_t:LogUtil
    Field logEntryVector:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogBuffer()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_LogBuffer:LogBuffer()
        Self.jfields_LogBuffer()
        Self.logEntryVector = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method add(log_l:Log)
        Self.logEntryVector.add(log_l)
    End Method
    

    Method logAll()
        Local size:Int = Self.logEntryVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local log_l:Log = Log(Self.logEntryVector.get(index))
            Self.logUtil_t.putL(log_l)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type LogBuffer_S
    Global jinst:LogBuffer_S

    Function jc:LogBuffer_S()
        If jinst = Null Then
            jinst = New LogBuffer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

