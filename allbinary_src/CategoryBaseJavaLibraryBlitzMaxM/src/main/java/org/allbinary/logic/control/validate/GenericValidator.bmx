' Generated Code Do Not Modify
' package org.allbinary.logic.control.validate
' juses ValidatorBase Document Node

Type GenericValidator Extends ValidatorBase
    

    Method jinit_GenericValidator:GenericValidator()
        Self.jinit_ValidatorBase()
        Return Self
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
End Type

Type GenericValidator_S
    Global jinst:GenericValidator_S

    Function jc:GenericValidator_S()
        If jinst = Null Then
            jinst = New GenericValidator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

