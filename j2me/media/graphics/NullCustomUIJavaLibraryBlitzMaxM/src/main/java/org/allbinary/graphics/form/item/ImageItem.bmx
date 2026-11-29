' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses

Type ABImageItem Extends JObject

    Method jinit_ABImageItem:ABImageItem()
        Return Self
    End Method
End Type

Type ABImageItem_S
    Global jinst:ABImageItem_S

    Function jc:ABImageItem_S()
        If jinst = Null Then
            jinst = New ABImageItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

