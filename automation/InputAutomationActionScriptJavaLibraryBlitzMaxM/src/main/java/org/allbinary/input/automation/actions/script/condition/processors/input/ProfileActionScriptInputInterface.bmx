' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses ProfileActionScriptProcessorInterface InputRobotInterface

Interface ProfileActionScriptInputInterface Extends ProfileActionScriptProcessorInterface
    Method setInputRobotInterface(inputRobotInterface_l:InputRobotInterface)
    Method getInputRobotInterface:InputRobotInterface()
    Method getTime:Int()
    Method setTime(time:Int)
End Interface

Type ProfileActionScriptInputInterface_S
    Global jinst:ProfileActionScriptInputInterface_S

    Function jc:ProfileActionScriptInputInterface_S()
        If jinst = Null Then
            jinst = New ProfileActionScriptInputInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

