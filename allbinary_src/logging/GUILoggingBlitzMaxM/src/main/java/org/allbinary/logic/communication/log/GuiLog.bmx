' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses LogFormatUtil CommonStrings JDialog GridLayout JScrollPane JLabel JTextArea JSystem PreLogUtil Exception

Type GuiLog Extends JObject
    Field logFormatUtil_GuiLog_t:LogFormatUtil
    Field commonStrings_GuiLog_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GuiLog()
        Self.logFormatUtil_GuiLog_t = LogFormatUtil_S.getInstance()
        Self.commonStrings_GuiLog_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_GuiLog:GuiLog()
        Self.jfields_GuiLog()
        Return Self
    End Method
    

    Method showDialog(msg:String)
        Local error:JDialog = New JDialog.jinit_JDialog()
        Local size:Int = (msg).Length * 9
        Local x:Int = size
        If x > 550 Then
            x = 550
        End If
        error.getContentPane().setLayout(New GridLayout.jinit_GridLayout(1, 1))
        If size > 255 Then
            Local y:Int = 550
            error.setSize(x, y)
            error.getContentPane().add(New JScrollPane.jinit_JScrollPane(New JTextArea.jinit_JTextArea(msg)))
        ElseIf size > 0 Then
            Local y:Int = 50
            error.setSize(x, y)
            error.getContentPane().add(New JScrollPane.jinit_JScrollPane(New JLabel.jinit_JLabel(msg)))
        End If
        error.show()
    End Method
    

    Method put:String(specialMessage:String, anyType:Object, functionName:String)
        Return Self.put(specialMessage, anyType, functionName, Null)
    End Method
    

    Method put:String(specialMessage:String, anyType:Object, functionName:String, exception_l:Exception)
        Try
            Local data:String = Self.logFormatUtil_GuiLog_t.get(specialMessage, JR.className(anyType), functionName, exception_l)
            Self.showDialog(data)
            JR.out_println(data)
            Return data
        Catch e:Exception
            PreLogUtil_S.putOE(Self.commonStrings_GuiLog_t.EXCEPTION, Self, "put", e)
            Return "Logging Error"
        End Try
        Return ""
    End Method
    

    Method put:String(specialMessage:String, className:String, functionName:String)
        Return Self.put(specialMessage, className, functionName, Null)
    End Method
    

    Method put:String(specialMessage:String, className:String, functionName:String, exception_l:Exception)
        Try
            Local data:String = Self.logFormatUtil_GuiLog_t.get(specialMessage, className, functionName, exception_l)
            Self.showDialog(data)
            JR.out_println(data)
            Return data
        Catch e:Exception
            PreLogUtil_S.putOE(Self.commonStrings_GuiLog_t.EXCEPTION, Self, "put", e)
            Return "Logging Error"
        End Try
        Return ""
    End Method
End Type

Type GuiLog_S
    Global jinst:GuiLog_S
    Field instance:GuiLog

    Function jc:GuiLog_S()
        If jinst = Null Then
            jinst = New GuiLog_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GuiLog.jinit_GuiLog()
    End Method
    

    Function getInstance:GuiLog()
        Return GuiLog_S.jc().instance
    End Function
End Type

