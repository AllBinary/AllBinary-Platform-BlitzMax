' Generated Code Do Not Modify
' package org.allbinary.logic.control.validate
' juses JBoolean Exception Node Document

Interface ValidationInterface
    Method isValid:JBoolean()
    Method toValidationInfoNode:Node(document_l:Document)
    Method toValidationInfoDoc:Document()
    Method validationInfo:String()
End Interface

Type ValidationInterface_S
    Global jinst:ValidationInterface_S

    Function jc:ValidationInterface_S()
        If jinst = Null Then
            jinst = New ValidationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

