' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses LogUtil CommonStrings StringMaker InputRobotInterface Thread MouseActionScriptInputInterface Exception

Type MouseInputAutomationProcessor Extends JObject
    

    Method jinit_MouseInputAutomationProcessor:MouseInputAutomationProcessor()
        Return Self
    End Method
End Type

Type MouseInputAutomationProcessor_S
    Global jinst:MouseInputAutomationProcessor_S

    Function jc:MouseInputAutomationProcessor_S()
        If jinst = Null Then
            jinst = New MouseInputAutomationProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function process(mouseActionScriptInputInterface_l:MouseActionScriptInputInterface)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        logUtil_l.putF(New StringMaker.jinit_StringMaker().append("Start - Processing Mouse Input at: ").append(mouseActionScriptInputInterface_l.getPoint().toString()).append(" clicks: ").appendint(mouseActionScriptInputInterface_l.getButtonClicks()).toString(), "MouseInputAutomationProcessor", commonStrings_l.PROCESS)
        Local inputRobotInterface_l:InputRobotInterface = mouseActionScriptInputInterface_l.getInputRobotInterface()
        If (mouseActionScriptInputInterface_l.getPoint().x <> -1) And (mouseActionScriptInputInterface_l.getPoint().y <> -1) Then
            inputRobotInterface_l.mouseMove(mouseActionScriptInputInterface_l.getPoint())
        End If
        Thread_S.sleep(mouseActionScriptInputInterface_l.getTime())
        If mouseActionScriptInputInterface_l.getButtonClicks() <> 0 Then
            inputRobotInterface_l.mousePress(mouseActionScriptInputInterface_l.getButtonClicks())
            Thread_S.sleep(mouseActionScriptInputInterface_l.getTime())
            inputRobotInterface_l.mouseRelease(mouseActionScriptInputInterface_l.getButtonClicks())
        End If
        Thread_S.sleep(mouseActionScriptInputInterface_l.getTime())
    End Function
End Type

