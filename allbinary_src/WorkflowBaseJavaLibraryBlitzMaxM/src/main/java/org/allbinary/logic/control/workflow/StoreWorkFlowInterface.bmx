' Generated Code Do Not Modify
' package org.allbinary.logic.control.workflow
' juses WorkFlowInterface Exception

Interface StoreWorkFlowInterface Extends WorkFlowInterface
    Method getStoreName:String()
End Interface

Type StoreWorkFlowInterface_S
    Global jinst:StoreWorkFlowInterface_S

    Function jc:StoreWorkFlowInterface_S()
        If jinst = Null Then
            jinst = New StoreWorkFlowInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

