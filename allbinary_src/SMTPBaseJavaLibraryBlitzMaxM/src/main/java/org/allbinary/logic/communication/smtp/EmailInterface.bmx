' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp
' juses DomNodeInterface DomDocumentMappingInterface MimeMessage Exception

Interface EmailInterface Extends DomNodeInterface, DomDocumentMappingInterface
    Method getDebugInfo:String()
    Method getMimeMessage:MimeMessage()
    Method log:String()
End Interface

Type EmailInterface_S
    Global jinst:EmailInterface_S

    Function jc:EmailInterface_S()
        If jinst = Null Then
            jinst = New EmailInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

