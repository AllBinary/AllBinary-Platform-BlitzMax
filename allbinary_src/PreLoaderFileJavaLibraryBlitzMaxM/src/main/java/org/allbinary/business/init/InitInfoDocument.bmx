' Generated Code Do Not Modify
' package org.allbinary.business.init
' juses Document

Type InitInfoDocument Extends JObject
    Field initInfoDocument_InitInfoDocument:Document
    

    Method jinit_InitInfoDocument:InitInfoDocument()
        Return Self
    End Method
End Type

Type InitInfoDocument_S
    Global jinst:InitInfoDocument_S

    Function jc:InitInfoDocument_S()
        If jinst = Null Then
            jinst = New InitInfoDocument_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

