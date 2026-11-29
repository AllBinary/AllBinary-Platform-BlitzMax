' Generated Code Do Not Modify
' package org.allbinary.logic.control.workflow
' juses

Type WorkFlowData Extends JObject
    Field WORKFLOWS:String
    Field WORKFLOW:String
    Field NAME:String
    Field DATA:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WorkFlowData()
        Self.WORKFLOWS = "WORKFLOWS"
        Self.WORKFLOW = "WORKFLOW"
        Self.NAME = "WORKFLOW_NAME"
        Self.DATA = "WORKFLOW_DATA"
    End Method
    

    Method jinit_WorkFlowData:WorkFlowData()
        Self.jfields_WorkFlowData()
        Return Self
    End Method
End Type

Type WorkFlowData_S
    Global jinst:WorkFlowData_S
    Field instance:WorkFlowData

    Function jc:WorkFlowData_S()
        If jinst = Null Then
            jinst = New WorkFlowData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New WorkFlowData.jinit_WorkFlowData()
    End Method
    

    Function getInstance:WorkFlowData()
        Return WorkFlowData_S.jc().instance
    End Function
End Type

