' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses LogUtil CommonStrings CommonLabels InputRobotInterface JInteger Thread TimeDelayHelper KeyboardActionScriptInputInterface Exception

Type KeyboardInputAutomationProcessor Extends JObject
    

    Method jinit_KeyboardInputAutomationProcessor:KeyboardInputAutomationProcessor()
        Return Self
    End Method
End Type

Type KeyboardInputAutomationProcessor_S
    Global jinst:KeyboardInputAutomationProcessor_S

    Function jc:KeyboardInputAutomationProcessor_S()
        If jinst = Null Then
            jinst = New KeyboardInputAutomationProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function process(keyActionScriptInputInterface:KeyboardActionScriptInputInterface)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        logUtil_l.putF(CommonLabels_S.getInstance().START + keyActionScriptInputInterface.toString(), "KeyInputAutomationProcessor", commonStrings_l.PROCESS)
        Local inputRobotInterface_l:InputRobotInterface = keyActionScriptInputInterface.getInputRobotInterface()
        Local integer_l:JInteger[] = keyActionScriptInputInterface.getKeyArray()
        If keyActionScriptInputInterface.getDelayBetweenKeys() = 0 Then
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < keyActionScriptInputInterface.getKeyArray().Length
                If keyActionScriptInputInterface.isPress() Then
                    inputRobotInterface_l.keyPress(integer_l[index])
                End If
                    index :+ 1
                Wend
            End If
            Thread_S.sleep(keyActionScriptInputInterface.getTime())
            If 1 Then
                Local index:Int = keyActionScriptInputInterface.getKeyArray().Length - 1
                #jl4
                While index >= 0
                If keyActionScriptInputInterface.isRelease() Then
                    inputRobotInterface_l.keyRelease(integer_l[index])
                End If
                    index :- 1
                Wend
            End If
        Else
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < keyActionScriptInputInterface.getKeyArray().Length
                If keyActionScriptInputInterface.isPress() Then
                    inputRobotInterface_l.keyPress(integer_l[index])
                End If
                Thread_S.sleep(keyActionScriptInputInterface.getTime())
                If keyActionScriptInputInterface.isRelease() Then
                    inputRobotInterface_l.keyRelease(integer_l[index])
                End If
                Local timeHelper:TimeDelayHelper = New TimeDelayHelper.jinit_TimeDelayHelper(keyActionScriptInputInterface.getDelayBetweenKeys())
                Local toLong:Int = 0
                #jl2
                While (Not timeHelper.isTimeTNT()) Or (toLong > 6000)
                    toLong :+ 1
                    Thread_S.sleep(50)
                Wend
                    index :+ 1
                Wend
            End If
        End If
    End Function
End Type

