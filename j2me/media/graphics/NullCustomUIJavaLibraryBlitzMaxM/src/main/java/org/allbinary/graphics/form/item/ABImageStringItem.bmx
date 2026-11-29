' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses

Type ABImageStringItem Extends JObject

    Method jinit_ABImageStringItem:ABImageStringItem()
        Return Self
    End Method
End Type

Type ABImageStringItem_S
    Global jinst:ABImageStringItem_S

    Function jc:ABImageStringItem_S()
        If jinst = Null Then
            jinst = New ABImageStringItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

