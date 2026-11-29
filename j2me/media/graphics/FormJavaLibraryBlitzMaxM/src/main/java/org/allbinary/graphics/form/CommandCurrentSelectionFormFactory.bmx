' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses Features TouchFeatureFactory ScrollSelectionFormNoneFactory CommandCurrentSelectionForm ScrollSelectionForm ABCustomItem Rectangle FormType BasicColor Exception

Type CommandCurrentSelectionFormFactory Extends JObject

    Method jinit_CommandCurrentSelectionFormFactory:CommandCurrentSelectionFormFactory()
        Return Self
    End Method
End Type

Type CommandCurrentSelectionFormFactory_S
    Global jinst:CommandCurrentSelectionFormFactory_S

    Function jc:CommandCurrentSelectionFormFactory_S()
        If jinst = Null Then
            jinst = New CommandCurrentSelectionFormFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ScrollSelectionForm(title:String, items:ABCustomItem[], rectangle_l:Rectangle, formType_l:FormType, border:Int, moveForSmallScreen:Int, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        If Features_S.getInstance().isFeature(TouchFeatureFactory_S.getInstance().TOUCH_ENABLED) Then
            Local scrollSelectionForm_l:ScrollSelectionForm = New CommandCurrentSelectionForm.jinit_CommandCurrentSelectionForm(title, items, border, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor)
            scrollSelectionForm_l.init(rectangle_l, formType_l)
            Return scrollSelectionForm_l
        Else
            Return ScrollSelectionFormNoneFactory_S.getInstance()
        End If
        Return Null
    End Function
End Type

