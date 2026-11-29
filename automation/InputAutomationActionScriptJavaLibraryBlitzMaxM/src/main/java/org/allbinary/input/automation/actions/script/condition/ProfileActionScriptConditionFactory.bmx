' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses ProfileActionScriptConditionInterface DomSearchHelper ColorAtActionScriptConditionData TimeIntervalActionScriptConditionData AlwaysActionScriptConditionData AlwaysActionScriptCondition TimeIntervalActionScriptCondition ColorAtActionScriptCondition Node Exception

Type ProfileActionScriptConditionFactory Extends JObject
    

    Method jinit_ProfileActionScriptConditionFactory:ProfileActionScriptConditionFactory()
        Return Self
    End Method
End Type

Type ProfileActionScriptConditionFactory_S
    Global jinst:ProfileActionScriptConditionFactory_S

    Function jc:ProfileActionScriptConditionFactory_S()
        If jinst = Null Then
            jinst = New ProfileActionScriptConditionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ProfileActionScriptConditionInterface(node_l:Node)
        Local profileActionScriptConditionInterface_l:ProfileActionScriptConditionInterface = Null
        If DomSearchHelper_S.getNodeNoThrow(ColorAtActionScriptConditionData_S.jc().NAME, node_l.getChildNodes()) <> Null Then
            profileActionScriptConditionInterface_l = New ColorAtActionScriptCondition.jinit_ColorAtActionScriptCondition(node_l)
        ElseIf DomSearchHelper_S.getNodeNoThrow(TimeIntervalActionScriptConditionData_S.jc().NAME, node_l.getChildNodes()) <> Null Then
            profileActionScriptConditionInterface_l = New TimeIntervalActionScriptCondition.jinit_TimeIntervalActionScriptCondition(node_l)
        ElseIf DomSearchHelper_S.getNodeNoThrow(AlwaysActionScriptConditionData_S.jc().NAME, node_l.getChildNodes()) <> Null Then
            profileActionScriptConditionInterface_l = New AlwaysActionScriptCondition.jinit_AlwaysActionScriptCondition(node_l)
        End If
        Return profileActionScriptConditionInterface_l
    End Function
End Type

