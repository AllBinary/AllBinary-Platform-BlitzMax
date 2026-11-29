' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile
' juses Node Document Exception

Interface GenericProfileDataWorkerTypeInterface
    Method getName:String()
    Method setName(name:String)
    Method toXmlNode:Node(document_l:Document)
End Interface

Type GenericProfileDataWorkerTypeInterface_S
    Global jinst:GenericProfileDataWorkerTypeInterface_S

    Function jc:GenericProfileDataWorkerTypeInterface_S()
        If jinst = Null Then
            jinst = New GenericProfileDataWorkerTypeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

