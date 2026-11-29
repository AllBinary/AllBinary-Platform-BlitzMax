' Generated Code Do Not Modify
' package org.allbinary.logic.control.workflow
' juses Exception JInteger

Interface WorkFlowInterface
    Method getName:String()
    Method process:JInteger()
End Interface

Type WorkFlowInterface_S
    Global jinst:WorkFlowInterface_S

    Function jc:WorkFlowInterface_S()
        If jinst = Null Then
            jinst = New WorkFlowInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

