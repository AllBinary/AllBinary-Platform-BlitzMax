' Generated Code Do Not Modify
' package org.allbinary.logic.control.validate
' juses ValidationInterface CommonStrings RuntimeException JBoolean Exception Node Document

Type Validation Extends JObject Implements ValidationInterface
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Validation()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_Validation:Validation()
        Self.jfields_Validation()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method toValidationInfoDoc:Document()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method validationInfo:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type Validation_S
    Global jinst:Validation_S

    Function jc:Validation_S()
        If jinst = Null Then
            jinst = New Validation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

