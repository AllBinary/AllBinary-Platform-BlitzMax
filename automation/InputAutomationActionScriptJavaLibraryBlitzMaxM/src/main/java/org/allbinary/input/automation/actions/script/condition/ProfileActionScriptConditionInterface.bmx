' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses ProfileActionScriptNodeInterface CustomTreeNodeInterface ProfileActionScriptItemInterface ProfileActionScriptProcessorInterface JLong Exception

Interface ProfileActionScriptConditionInterface Extends ProfileActionScriptNodeInterface, CustomTreeNodeInterface, ProfileActionScriptItemInterface
    Method addProcessor(profileActionProcessorInterface:ProfileActionScriptProcessorInterface)
    Method removeProcessor(profileActionProcessorInterface:ProfileActionScriptProcessorInterface)
    Method shouldProcess:Int(frame:JLong)
End Interface

Type ProfileActionScriptConditionInterface_S
    Global jinst:ProfileActionScriptConditionInterface_S

    Function jc:ProfileActionScriptConditionInterface_S()
        If jinst = Null Then
            jinst = New ProfileActionScriptConditionInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

