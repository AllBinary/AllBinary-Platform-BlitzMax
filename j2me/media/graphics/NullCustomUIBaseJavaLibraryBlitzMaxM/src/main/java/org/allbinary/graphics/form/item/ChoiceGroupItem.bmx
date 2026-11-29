' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses

Type ChoiceGroupItem Extends JObject

    Method jinit_ChoiceGroupItem:ChoiceGroupItem()
        Return Self
    End Method
End Type

Type ChoiceGroupItem_S
    Global jinst:ChoiceGroupItem_S

    Function jc:ChoiceGroupItem_S()
        If jinst = Null Then
            jinst = New ChoiceGroupItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

